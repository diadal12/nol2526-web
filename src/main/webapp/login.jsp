<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Acceso — Notas OnLine</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/nol.css" rel="stylesheet">
</head>
<body>

    <%-- Guardar la URL original. Al usar form-login, Tomcat hace un FORWARD a esta página, por lo que la URL original está en los atributos de forward --%>
    <%
        String forwardUri = (String) request.getAttribute("jakarta.servlet.forward.request_uri");
        boolean isProfe = forwardUri != null && forwardUri.contains("/profesor");
        String rolDisplay = isProfe ? "Profesor/a" : "Alumno/a";
        
        if (forwardUri != null && !forwardUri.endsWith("/login.jsp") && !forwardUri.endsWith("/login-error.jsp")) {
            String qs = (String) request.getAttribute("jakarta.servlet.forward.query_string");
            String saveUrl = forwardUri + (qs != null && !qs.isEmpty() ? "?" + qs : "");
            session.setAttribute("targetUrl", saveUrl);
        }
    %>

    <div class="brand-panel">
        <div class="brand-logo">Notas<span>.</span>OnLine</div>
        <p class="brand-tagline">Sistema de gestión de calificaciones</p>
        <div class="brand-divider"></div>
        <p class="brand-desc">
            Plataforma centralizada para la consulta y gestión
            de calificaciones del alumnado y profesorado.
        </p>
        <div class="brand-group">
            <p>Grupo DEW · Erick Mark · Diego Adsuara · Daniel Soben · Marcos Peralta · Helen Doval · Artur Kryvunets © 2026</p>
        </div>
    </div>

    <div class="form-panel">
        <div class="form-box">

            <h1 class="form-title">Acceder</h1>
            <p class="form-subtitle">Identifícate para continuar</p>

            <%-- Mostrar error si venimos de login-error --%>
            <%
                String loginError = request.getParameter("error");
                if ("true".equals(loginError)) {
            %>
            <div class="alert-error">
                Credenciales incorrectas. Verifica tu DNI y contraseña.
            </div>
            <% } %>

            <div class="role-selector" style="justify-content: center; cursor: default;">
                <div class="role-btn active" style="pointer-events: none; width: auto; padding: 10px 40px;">
                    <%= rolDisplay %>
                </div>
            </div>

            <%--
                CRÍTICO: action debe ser j_security_check (interceptado por Tomcat)
                Los campos DEBEN llamarse j_username y j_password
                El method DEBE ser POST
            --%>
            <form method="POST"
                  action="${pageContext.request.contextPath}/j_security_check">

                <label class="field-label" for="j_username">DNI</label>
                <input class="nol-input"
                       type="text"
                       id="j_username"
                       name="j_username"
                       placeholder="ej. 12345678W"
                       autocomplete="username"
                       required>

                <label class="field-label" for="j_password">Contraseña</label>
                <input class="nol-input"
                       type="password"
                       id="j_password"
                       name="j_password"
                       placeholder="••••••••"
                       autocomplete="current-password"
                       required>

                <button type="submit" class="btn-login">Entrar</button>
            </form>

            <a href="${pageContext.request.contextPath}/" class="back-link">
                ← Volver a la página de inicio
            </a>
        </div>
    </div>
</body>
</html>
