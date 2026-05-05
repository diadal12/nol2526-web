<%@ taglib uri="[http://java.sun.com/jsp/jstl/core](http://java.sun.com/jsp/jstl/core)" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Notas OnLine</title>
    <link href="[https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css](https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css)" rel="stylesheet">
    <link rel="stylesheet" href="[https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css](https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css)">
    <link href="${pageContext.request.contextPath}/css/estilos.css" rel="stylesheet">
</head>
<body class="d-flex flex-column min-vh-100 bg-light">

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/">
                <i class="bi bi-journal-bookmark-fill"></i> NOL
            </a>
            
            <div class="ms-auto">
                <c:if test="${not empty sessionScope.dni}">
                    <span class="navbar-text me-3 text-light">Hola, ${sessionScope.nombre}</span>
                    <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-danger btn-sm">
                        Cerrar sesión
                    </a>
                </c:if>
            </div>
        </div>
    </nav>

    <main class="container mt-5">
        <div class="bg-white p-4 shadow-sm rounded">
            <jsp:include page="${contenido}" />
        </div>
    </main>

    <footer class="mt-auto py-4 bg-white border-top">
        <div class="container text-center">
            <span class="text-muted small">
                <strong>Grupo DEW</strong> · Erick Mark · Diego Adsuara · Daniel Soben · Marcos Peralta · Artur Kryvunets &copy; 2026
            </span>
        </div>
    </footer>

    <script src="[https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js](https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js)"></script>
</body>
</html>