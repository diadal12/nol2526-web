<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html><head>
  <meta charset="UTF-8">
  <title>Notas OnLine</title>
  <link href="https://cdn.../bootstrap.min.css"
        rel="stylesheet">
  <link href="${pageContext.request.contextPath}/css/estilos.css"
        rel="stylesheet">
</head><body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <a class="navbar-brand"
     href="${pageContext.request.contextPath}/">NOL</a>
  <!-- Enlace logout solo si hay sesión -->
  <c:if test="${not empty sessionScope.dni}">
    <a href="${pageContext.request.contextPath}/logout"
       class="btn btn-outline-light btn-sm">
       Cerrar sesión</a>
  </c:if>
</nav>

<main class="container mt-4">
  <!-- Aquí los demás JSP insertan su contenido -->
  <jsp:include page="${contenido}" />
</main>

<footer class="mt-5 py-3 text-muted small">
  Grupo G7 · Ana López · Javier Mora · Sara Ruiz
</footer>
</body></html>