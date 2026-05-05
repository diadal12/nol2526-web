<%@ include file="/WEB-INF/views/layout.jsp" %>

<div class="row justify-content-center mt-5">
  <div class="col-md-8">
    <h1>Bienvenid@ a Notas OnLine</h1>
    <p>Consulta y gestiona calificaciones.</p>

    <div class="d-flex gap-3 mt-4">
      <!-- Redirige al login protegido para rolalu -->
      <a href="${pageContext.request.contextPath}/alumno/asignaturas"
         class="btn btn-primary">
        Si eres alumno/a, consulta tus calificaciones
      </a>

      <!-- Redirige al login protegido para rolpro -->
      <a href="${pageContext.request.contextPath}/profesor/asignaturas"
         class="btn btn-outline-secondary">
        Si eres profesor/a, gestiona tus asignaturas
      </a>
    </div>
  </div>
</div>