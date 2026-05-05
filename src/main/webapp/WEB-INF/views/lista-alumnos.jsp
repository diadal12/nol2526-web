<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<div class="d-flex justify-content-between align-items-center mb-4">
  <h2>Alumnos de <span class="text-primary">${requestScope.asignatura.nombre}</span></h2>
  <span class="badge bg-dark">${requestScope.asignatura.acronimo}</span>
</div>

<div class="row justify-content-center">
  <div class="col-md-10">
    <div class="d-flex align-items-center gap-3">
      <!-- Botón Anterior -->
      <button id="btn-prev" class="btn btn-lg btn-outline-primary rounded-circle shadow-sm">
        <i class="bi bi-chevron-left"></i>
      </button>

      <!-- Tarjeta Dinámica de Alumno -->
      <div id="alumno-card" class="flex-grow-1 card shadow border-0 py-5">
        <div class="card-body text-center">
          <div class="spinner-border text-primary" role="status">
            <span class="visually-hidden">Cargando...</span>
          </div>
          <p class="text-muted mt-2">Cargando información del alumno...</p>
        </div>
      </div>

      <!-- Botón Siguiente -->
      <button id="btn-next" class="btn btn-lg btn-outline-primary rounded-circle shadow-sm">
        <i class="bi bi-chevron-right"></i>
      </button>
    </div>
  </div>
</div>

<!-- Configuración oculta para JS -->
<div id="config"
     data-asig="${requestScope.asignatura.acronimo}"
     data-ctx="${pageContext.request.contextPath}"
     hidden></div>

<%--<script src="${pageContext.request.contextPath}/js/notas.js"></script>--%>