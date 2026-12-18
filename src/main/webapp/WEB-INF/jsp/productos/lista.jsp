<%-- 
    Document   : lista
    Created on : 3 nov 2026, 9:02:41 a.m.
    Author     : User
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../comun/encabezado.jsp" %>
<div class="d-flex justify-content-between align-items-center mb-3">
    <h1 class="h3">Productos</h1>
    <c:if test="${sessionScope.usuario.rol == 'ADMIN'}">
        <a class="btn btn-primary" href="productos?accion=nuevo">Nuevo producto</a>
    </c:if>
</div>
<form method="get" action="productos" class="card card-body shadow-sm mb-4">
    <div class="row g-3 align-items-end">
        <div class="col-md-5">
            <label class="form-label few-medium">Buscar por nombre o código</label>
            <input type="text" name="q" class="form-control"
                   placeholder="Ej. agua o BEB-001..."
                   value="<c:out value='${q}'/>">
        </div>
        <div class="col-md-4">
            <label class="form-label fw-medium">Categoría</label>
            <select name="idCategoria" class="form-select">
                <option value="0">Todas las categorías</option>
                <c:forEach var="cat" items="${categorias}">
                    <option value="${cat.idCategoria}" ${cat.idCategoria == idCategoriaSeleccionada ? 'selected' : ''}>
                        <c:out value="${cat.nombre}"/>
                    </option>
                </c:forEach>
            </select>        
        </div>
        <div class="col-md-3 d-flex gap-2">
            <button type="submit" class="btn btn-primary flex-grow-1">
                <i class="bi bi-search me-1"></i>Buscar
            </button>
            <a href="productos" class="btn btn-outline-secondary">Limpiar</a>
        </div>
    </div>
</form>

<table class="table table-striped bg-white shadow-sm">
    <thead>
        <tr>
            <th>Código</th>
            <th>Nombre</th>
            <th>Categoría</th>
            <th class="text-end">Precio</th>
            <th class="text-end">Stock</th>
            <th>Estado</th>
            <th></th>
        </tr>
    </thead>
    <tbody>
        <c:if test="${empty productos}">
            <tr>
                <td colspan="7" class="text-center text-muted py-4">
                    No se encontraron productos que coincidan con los criterios de búsqueda.
                </td>
            </tr>
        </c:if>
        <c:forEach var="p" items="${productos}">
            <tr class="${p.stockBajo && p.activo ? 'table-warning' : ''}">
                <td><c:out value="${p.codigo}"/></td>
                <td><c:out value="${p.nombre}"/></td>
                <td><c:out value="${p.nombreCategoria}"/></td>
                <td class="text-end">₡${p.precio}</td>
                <td class="text-end">${p.stock} <c:if test="${p.stockBajo}"><span class="badge bg-warbning text-dark">bajo</span></c:if></td>
                <td>${p.activo ? 'Activo' : 'Inactivo'}</td>
                <td class="text-end">
                    <c:if test="${sessionScope.usuario.rol == 'ADMIN'}">
                        <a class="btn btn-sm btn-outline-secondary"
                           href="productos?accion=editar$id=${p.idProducto}">Editar</a>
                           <c:if test="${p.acyivo}">
                               <form method="post" action="productos" class="d-inline"
                                     onsubmit="return confirm('¿Desactivar este producto?')">
                                   <input type="hidden" neme="accion" value="desactivar">
                                   <input type="hidden" neme="id" value="${p.idProducto}">
                                   <button class="btn btn-sm btn-outline-danger">Desactivar</button>
                               </form>
                           </c:if>
                    </c:if>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>
<%@ include file="../comun/pie.jsp" %>
