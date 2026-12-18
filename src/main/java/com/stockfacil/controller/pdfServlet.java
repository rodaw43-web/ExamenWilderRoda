package com.stockfacil.controller;

import com.lowagie.text.Document;
import com.lowagie.text.Element;
import com.lowagie.text.Font;
import com.lowagie.text.Image;
import com.lowagie.text.PageSize;
import com.lowagie.text.Paragraph;
import com.lowagie.text.Phrase;
import com.lowagie.text.pdf.PdfPCell;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;
import com.stockfacil.dao.ProductoDAO;
import com.stockfacil.model.Producto;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.awt.Color;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/pdf")
public class pdfServlet extends HttpServlet {

    private final ProductoDAO productoDAO = new ProductoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        LocalDate hoy = LocalDate.now();
        String nombreArchivo = "stock_bajo_" + hoy + ".pdf";

        resp.setContentType("application/pdf");
        resp.setHeader("Content-Disposition", "attachment; filename=\"" + nombreArchivo + "\"");

        try {
            List<Producto> lista = productoDAO.listarStockBajo();

            Document documento = new Document(PageSize.LETTER, 36, 36, 36, 36);
            PdfWriter.getInstance(documento, resp.getOutputStream());
            documento.open();

            // Colores de identidad: Azul (#1E3A8A) y Rojo (#DC2626)
            Color colorAzul = new Color(30, 58, 138);
            Color colorGrisClaro = new Color(241, 245, 249);

            Font fontNegocio = new Font(Font.HELVETICA, 16, Font.BOLD, colorAzul);
            Font fontTitulo = new Font(Font.HELVETICA, 13, Font.BOLD, Color.DARK_GRAY);
            Font fontFecha = new Font(Font.HELVETICA, 10, Font.NORMAL, Color.GRAY);
            Font fontTh = new Font(Font.HELVETICA, 10, Font.BOLD, Color.WHITE);
            Font fontTd = new Font(Font.HELVETICA, 10, Font.NORMAL, Color.BLACK);

            // 1. Encabezado con Logo y Nombre del Negocio
            PdfPTable tablaEncabezado = new PdfPTable(2);
            tablaEncabezado.setWidthPercentage(100);
            tablaEncabezado.setWidths(new float[]{1.2f, 4.8f});
            tablaEncabezado.setSpacingAfter(15);

            PdfPCell celdaLogo = new PdfPCell();
            celdaLogo.setBorder(PdfPCell.NO_BORDER);
            celdaLogo.setVerticalAlignment(Element.ALIGN_MIDDLE);
            String rutaLogo = getServletContext().getRealPath("/img/logo.png");
            if (rutaLogo != null) {
                try {
                    Image logo = Image.getInstance(rutaLogo);
                    logo.scaleToFit(65, 65);
                    celdaLogo.addElement(logo);
                } catch (Exception ignored) {
                }
            }
            tablaEncabezado.addCell(celdaLogo);

            PdfPCell celdaInfo = new PdfPCell();
            celdaInfo.setBorder(PdfPCell.NO_BORDER);
            celdaInfo.setVerticalAlignment(Element.ALIGN_MIDDLE);
            celdaInfo.addElement(new Paragraph("Comercial Roca Azul", fontNegocio));
            celdaInfo.addElement(new Paragraph("Reporte de Productos con Stock Bajo", fontTitulo));
            celdaInfo.addElement(new Paragraph("Fecha de generación: " + hoy, fontFecha));
            tablaEncabezado.addCell(celdaInfo);

            documento.add(tablaEncabezado);

            // 2. Tabla de datos con las mismas 5 columnas de la pantalla
            PdfPTable tabla = new PdfPTable(5);
            tabla.setWidthPercentage(100);
            tabla.setWidths(new float[]{1.5f, 3.2f, 2.5f, 1.2f, 1.2f});

            String[] columnas = {"Código", "Producto", "Categoría", "Stock", "Mínimo"};
            for (int i = 0; i < columnas.length; i++) {
                PdfPCell th = new PdfPCell(new Phrase(columnas[i], fontTh));
                th.setBackgroundColor(colorAzul);
                th.setPadding(7);
                th.setHorizontalAlignment(i >= 3 ? Element.ALIGN_RIGHT : Element.ALIGN_LEFT);
                tabla.addCell(th);
            }

            if (lista.isEmpty()) {
                PdfPCell vacio = new PdfPCell(new Phrase("Ningún producto en stock bajo.", fontTd));
                vacio.setColspan(5);
                vacio.setPadding(8);
                vacio.setHorizontalAlignment(Element.ALIGN_CENTER);
                tabla.addCell(vacio);
            } else {
                boolean alternar = false;
                for (Producto p : lista) {
                    Color fondoFila = alternar ? colorGrisClaro : Color.WHITE;
                    alternar = !alternar;

                    agregarCelda(tabla, p.getCodigo(), fontTd, fondoFila, Element.ALIGN_LEFT);
                    agregarCelda(tabla, p.getNombre(), fontTd, fondoFila, Element.ALIGN_LEFT);
                    agregarCelda(tabla, p.getNombreCategoria(), fontTd, fondoFila, Element.ALIGN_LEFT);
                    agregarCelda(tabla, String.valueOf(p.getStock()), fontTd, fondoFila, Element.ALIGN_RIGHT);
                    agregarCelda(tabla, String.valueOf(p.getStockMinimo()), fontTd, fondoFila, Element.ALIGN_RIGHT);
                }
            }

            documento.add(tabla);
            documento.close();

        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void agregarCelda(PdfPTable tabla, String texto, Font fuente, Color fondo, int alineacion) {
        PdfPCell celda = new PdfPCell(new Phrase(texto != null ? texto : "", fuente));
        celda.setBackgroundColor(fondo);
        celda.setPadding(6);
        celda.setHorizontalAlignment(alineacion);
        tabla.addCell(celda);
    }
}
