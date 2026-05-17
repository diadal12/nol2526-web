<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Notas Online</title>

    <!-- CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/nol.css" rel="stylesheet">
</head>

<body class="d-flex flex-column min-vh-100" style="background: var(--nol-dark);">

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg"
     style="background: var(--nol-mid); border-bottom: 1px solid rgba(45,125,210,0.2);">

    <div class="container">

        <!-- LOGO -->
        <a class="navbar-brand fw-bold"
           href="${pageContext.request.contextPath}/"
           style="color: #ffffff; font-family: 'Georgia', serif; letter-spacing: -0.01em;">
            Notas<span style="color: var(--nol-accent);">.</span>OnLine
        </a>

        <!-- DERECHA -->
        <div class="ms-auto d-flex align-items-center gap-3">

            <c:if test="${not empty pageContext.request.remoteUser}">
                <span style="font-family: 'Helvetica Neue', sans-serif; font-size: 0.82rem; color: var(--nol-muted);">
                    ${sessionScope.nombre}
                </span>

                <a href="${pageContext.request.contextPath}/logout"
                   class="btn-nol-outline"
                   style="padding: 0.4rem 0.9rem;">
                    Cerrar sesión
                </a>
            </c:if>

        </div>
    </div>
</nav>

<!-- CONTENIDO -->
<main class="container mt-4 mb-5 flex-grow-1">