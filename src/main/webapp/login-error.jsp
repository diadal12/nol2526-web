<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Acceso denegado — Notas OnLine</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/nol.css" rel="stylesheet">
</head>
<body>

    <div class="brand-panel">
        <div class="brand-logo">Notas<span>.</span>OnLine</div>
        <p class="brand-tagline">Sistema de gestión de calificaciones</p>
        <div class="brand-divider"></div>
        <p class="brand-desc">
            Plataforma centralizada para la consulta y gestión
            de calificaciones del alumnado y profesorado.
        </p>
        <div class="brand-group">
            <p>Desarrollo Web 2025/2026</p>
            <p>Grupo G · </p>
        </div>
    </div>

    <div class="form-panel">
        <div class="form-box">

            <div class="error-icon">
                <svg viewBox="0 0 24 24">
                    <circle cx="12" cy="12" r="10"/>
                    <line x1="12" y1="8" x2="12" y2="12"/>
                    <line x1="12" y1="16" x2="12.01" y2="16"/>
                </svg>
            </div>

            <h1 class="form-title">Acceso denegado</h1>
            <p class="form-subtitle">
                Las credenciales introducidas no son correctas
                o no tienes permiso para acceder a esta aplicación.
            </p>

            <div class="alert-error">
                Verifica tu DNI y contraseña e inténtalo de nuevo.
                Si el problema persiste, contacta con el administrador.
            </div>

            <a href="${not empty sessionScope.targetUrl ? sessionScope.targetUrl : pageContext.request.contextPath.concat('/login.jsp')}" class="btn-nol-primary">
                Volver a intentarlo
            </a>

            <a href="${pageContext.request.contextPath}/"
               class="back-link">
                ← Volver a la página de inicio
            </a>

        </div>
    </div>

</body>
</html>
