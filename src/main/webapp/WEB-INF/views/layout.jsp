
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Notas Online</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="<%= request.getContextPath() %>/css/nol.css" rel="stylesheet">
</head>
<body class="d-flex flex-column min-vh-100" style="background: var(--nol-dark);">

    <nav class="navbar navbar-expand-lg" style="background: var(--nol-mid); border-bottom: 1px solid rgba(45,125,210,0.2);">
    <div class="container">
        <%-- 1. Sustituimos el scriptlet del Context Path por su equivalente en Expression Language --%>
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/inicio"
           style="color: #ffffff; font-family: 'Georgia', serif; letter-spacing: -0.01em;">
            Notas<span style="color: var(--nol-accent);">.</span>OnLine
        </a>

        <div class="ms-auto d-flex align-items-center gap-3">
            
            <%-- 2. Sustituimos el "if" de Java por la etiqueta JSTL comprobando el usuario de Tomcat --%>
            <c:if test="${not empty pageContext.request.remoteUser}">
                
                <span style="font-family: 'Helvetica Neue', sans-serif; font-size: 0.82rem; color: var(--nol-muted);">
                    <%-- 3. Accedemos al atributo "nombre" de la sesión limpiamente. 
                            También puedes añadir el DNI al lado si quieres ser más explícito --%>
                    ${sessionScope.nombre}
                </span>
                
                <%-- 4. Actualizamos la ruta al mapeo /logout que creamos en el web.xml --%>
                <a href="${pageContext.request.contextPath}/logout"
                   class="btn-nol-outline"
                   style="padding: 0.4rem 0.9rem;">
                    Cerrar sesi&oacute;n
                </a>
                
            </c:if>
            
        </div>
    </div>
	</nav>

    <main class="container mt-4 mb-5 flex-grow-1">
        <jsp:include page="${contenido}" />
    </main>

    <footer class="mt-auto py-3" style="border-top: 1px solid rgba(45,125,210,0.15);">
        <div class="container text-center">
            <span style="font-family: 'Helvetica Neue', sans-serif; font-size: 0.75rem; color: var(--nol-muted);">
                <strong style="color: rgba(255,255,255,0.3);">Grupo DEW</strong>
                &middot; Erick Mark &middot; Diego Adsuara &middot; Daniel Soben &middot; Marcos Peralta &middot; Helen Doval &middot; Artur Kryvunets &copy; 2026
            </span>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

