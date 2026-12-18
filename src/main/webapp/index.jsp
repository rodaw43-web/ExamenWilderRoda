<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="WEB-INF/jsp/comun/encabezado.jsp" %>

<div class="mb-4 pb-2 border-bottom">
    <h1 class="h3 mb-1">Bienvenido, <c:out value="${sessionScope.usuario.nombre}"/></h1>
    <p class="text-muted mb-0">Seleccione un módulo para gestionar el inventario de Comercial Roca Azul.</p>
</div>

<div class="row  g-4">
    <!-- Tarjeta 1: Categorías -->
    <div class="col-mb-6 col-lg-4">
        <div class="card h-100 tarjeta-modulo shadow-sm">
            <div class="card-body d-flex flex-column">
                <div class="icono-modulo">
                    <i class="bi bi-tags"></i>
                </div>
                <h5 class="card-title fw-bold" style="color: #1E3A8A;">Categorías</h5>
                <p class="card-text text-muted small flex-grow-1">
                    Organice y clasifique los productos por líneas o familias para mantener el catálogo ordenado.
                </p>
                <a href="${pageContext.request.contextPath}/categorias" class="btn btn-primary w-100 mt-2">
                    Entrar a Categorías
                </a>
            </div>
        </div>
    </div>

    <!-- Tarjeta 2: Proveedores -->
    <div class="col-mb-6 col-lg-4">
        <div class="card h-100 tarjeta-modulo shadow-sm">
            <div class="card-body d-flex flex-column">
                <div class="icono-modulo">
                    <i class="bi bi-truck"></i>
                </div>
                <h5 class="card-title fw-bold" style="color: #1E3A8A;">Proveedores</h5>
                <p class="card-text text-muted small flex-grow-1">
                    Administre el directorio de distribuidores, contactos y empresas que abastecen la tienda.
                </p>
                <a href="${pageContext.request.contextPath}/proveedores" class="btn btn-primary w-100 mt-2">
                    Entrar en Proveedores
                </a>
            </div>
        </div>
    </div>

    <!-- Tarjeta 3: Productos -->
    <div class="col-md-6 col-lg-4">
        <div class="card h-100 tarjeta-modulo shadow-sm">
            <div class="card-body d-flex flex-column">
                <div class="icono-modulo">
                    <i class="bi bi-box-seam"></i>
                </div>
                <h5 class="card-title fw-bold" style="color: #1E3A8A;">Productos</h5>
                <p class="card-text text-muted small flex-grow-1">
                    Consulte precios, códigos, existencias actuales y registre nuevos artículos en inventario.
                </p>
                <a href="${pageContext.request.contextPath}/productos" class="btn btn-primary w-100 mt-2">
                    Entrar a Productos
                </a>
            </div>
        </div>
    </div>

    <!-- Tarjeta 4: Movimientos -->
    <div class="col-md-6 col-lg-4">
        <div class="card h-100 tarjeta-modulo shadow-sm">
            <div class="card-body d-flex flex-column">
                <div class="icono-modulo">
                    <i class="bi bi-arrow-left-right"></i>
                </div>
                <h5 class="card-title fw-bold" style="color: #1E3A8A;">Movimientos</h5>
                <p class="card-text text-muted small flex-grow-1">
                    Registre entradas de mercadería y salidas de bodega con historial detallado por usuario.
                </p>
                <a href="${pageContext.request.contextPath}/movimientos" class="btn btn-primary w-100 mt-2">
                    Entrar a Movimientos
                </a>
            </div>
        </div>
    </div>

    <!-- Módulos exclusivos para ADMINISTRADOR -->
    <c:if test="${sessionScope.usuario.rol == 'ADMIN'}">
        <!-- Tarjeta 5: Usuarios -->
        <div class="col-md-6 col-lg-4">
            <div class="card h-100 tarjeta-modulo shadow-sm">
                <div class="card-body d-flex flex-column">
                    <div class="icono-modulo">
                        <i class="bi bi-people-fill"></i>
                    </div>
                    <h5 class="card-title fw-bold" style="color: #1E3A8A;">Usuarios</h5>
                    <p class="card-text text-muted small flex-grow-1">
                        Gestione las cuentas del personal, asignación de roles (Admin u Operador) y estados de acceso.
                    </p>
                    <a href="${pageContext.request.contextPath}/usuarios" class="btn btn-primary w-100 mt-2">
                        Entrar a Usuarios
                    </a>
                </div>
            </div>
        </div>

        <!-- Tarjeta 6: Reportes -->
        <div class="col-md-6 col-lg-4">
            <div class="card h-100 tarjeta-modulo shadow-sm">
                <div class="card-body d-flex flex-column">
                    <div class="icono-modulo">
                        <i class="bi bi-file-earmark-bar-graph-fill"></i>
                    </div>
                    <h5 class="card-title fw-bold" style="color: #1E3A8A">Reportes</h5>
                    <p class="crad-text text-muted small flex-grow-1">
                        Visualice alertas de stock bajo, movimientos por fecha y resumen valorizado por categoría.
                    </p>
                    <a href="${pageContext.request.contextPath}/reportes" class="btn btn-primary w-100 mt-2">
                        Entrar a Reportes
                    </a>
                </div>
            </div>
        </div>
    </c:if>
</div>

<%@ include file="WEB-INF/jsp/comun/pie.jsp" %>
