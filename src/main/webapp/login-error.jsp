<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Acceso denegado — Notas OnLine</title>
    <meta http-equiv="refresh"
          content="0; url=${pageContext.request.contextPath}/login.jsp?error=true">
</head>
<body>
    <%--
        Tomcat redirige aquí cuando las credenciales son incorrectas.
        Inmediatamente redirigimos a login.jsp con ?error=true para
        mostrar el mensaje de error inline en el formulario.

        Si el navegador no soporta meta refresh, el enlace manual funciona.
    --%>
    <p>
        Credenciales incorrectas.
        <a href="${pageContext.request.contextPath}/login.jsp?error=true">
            Volver al formulario
        </a>
    </p>
</body>
</html>
