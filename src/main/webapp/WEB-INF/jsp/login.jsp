<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="comun/encabezado.jsp" %>
<div class="card shadow-sm mx-auto mt-4" style="max-width: 400px; border-top: 5px solid #1E3A8A;">
    <div class="card-body p-4">
        <div class="text-center mb-3">
            <img src="${pageContext.request.contextPath}/img/logo.png" alt="Logo comercial Roca Azul" class="logo-login">
            <h1 class="h4 mb-1">Comercial Roca Azul</h1>
            <p class="text-muted small">Ingrese sus datos para continuar</p>
        </div>
        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>
        <form method="post" action="login">
            <label class="form-label fw-meium">Usuario</label>
            <input class="form-control mb-3" name="usuario" required autofocus value="<c:out value='${param.usuario}'/>">
            <label class="form-label fw-medium">Contraseña</label>
            <input class="form-control mb-4" name="clave" type="password" required>
            <button class="btn btn-primary w-100 py-2">Entrar al sistema</button>
        </form>
    </div>   
</div>
<%@ include file="comun/pie.jsp" %>
