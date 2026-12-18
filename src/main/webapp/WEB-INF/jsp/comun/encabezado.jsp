<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Comercial Roca Azul - Gestion de Inventario</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.5.0/font/bootstrap-icons.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
    </head>
    <body class="bg-light">
        <%-- Semana 6: menú sin login. En las semanas 10 y 11 se agregan la sesión y los roles. --%>
        <nav class="navbar navbar-expand navbar-dark navbar-personalizado mb-4">
            <div class="container">
                <a class="navbar-brand d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/">
                    <img src="${pageContext.request.contextPath}/img/logo.png" alt="Logo" class="logo-navbar">
                    <span>Comercial Roca Azul</span>
                </a>

                <c:if test="${not empty sessionScope.usuario}">

                    <ul class="navbar-nav me-auto">
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/categorias">Categorías</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/proveedores">Proveedores</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/productos">Productos</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/movimientos">Movimientos</a></li>

                        <c:if test="${sessionScope.usuario.rol == 'ADMIN'}">
                            <%-- Semana 10: el menu solo aparece si hay alguien con secion. Semana 11 y 12: Usuarios y reportes solo para ADMIN --%>
                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/usuarios">Usuarios</a></li>
                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/reportes">Reportes</a></li>
                            </c:if>
                    </ul>

                    <span class="navbar-text text-white me-3">
                        <i class="bi bi-person-circle me-1"></i>
                        <c:out value="${sessionScope.usuario.nombre}"/> (<c:out value="${sessionScope.usuario.rol}"/>)
                    </span>
                    <a class="btn btn-outline-light btn-sm" href="${pageContext.request.contextPath}/logout">Salir</a>
                </c:if>       
            </div>
        </nav>
        <main class="container"></main>
    </body>
</html>
