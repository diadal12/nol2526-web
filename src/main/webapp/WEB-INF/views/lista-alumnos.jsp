<%@ include file="/WEB-INF/views/layout.jsp"%>

<h2>Alumnos de ${requestScope.asignatura.nombre}</h2>

<div class="d-flex align-items-center gap-3 mt-3">
  <button id="btn-prev" class="btn btn-outline-secondary">
    &lt;
  </button>

  <div id="alumno-card" class="flex-grow-1 card p-3">
    <p class="text-muted">Cargando...</p>
  </div>

  <button id="btn-next" class="btn btn-outline-secondary">
    &gt;
  </button>
</div>

<div id="config"
     data-asig="${requestScope.asignatura.acronimo}"
     data-ctx="${pageContext.request.contextPath}"
     hidden></div>

<%--<script src="${pageContext.request.contextPath}/js/notas.js"></script>--%>