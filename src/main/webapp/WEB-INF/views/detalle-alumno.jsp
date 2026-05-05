<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<nav aria-label="breadcrumb">
  <ol class="breadcrumb">
    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/">Inicio</a></li>
    <li class="breadcrumb-item active">Perfil del Alumno</li>
  </ol>
</nav>

<div class="card shadow-sm border-0">
  <div class="card-body">
    <div class="row align-items-center">
      <!-- Foto del alumno -->
      <div class="col-md-3 text-center mb-3 mb-md-0">
        <img src="data:image/png;base64,${requestScope.fotoBase64}" 
             class="img-fluid rounded-circle border p-1 shadow-sm" 
             alt="Foto de ${requestScope.alumno.nombre}"
             style="width: 180px; height: 180px; object-fit: cover;">
      </div>

      <!-- Datos del alumno -->
      <div class="col-md-9">
        <h2 class="fw-bold mb-1">
          ${requestScope.alumno.apellidos}, ${requestScope.alumno.nombre}
        </h2>
        <p class="text-muted mb-3">
          <i class="bi bi-card-text"></i> DNI: <strong>${requestScope.alumno.dni}</strong>
        </p>

        <div class="mb-4">
          <h6 class="text-uppercase text-primary fw-bold small">Asignaturas Matriculadas</h6>
          <div class="d-flex flex-wrap gap-2">
            <c:forEach var="a" items="${requestScope.asignaturas}">
              <span class="badge rounded-pill bg-light text-dark border">${a}</span>
            </c:forEach>
          </div>
        </div>

        <div class="p-3 bg-light rounded mb-4">
          <p class="mb-0 small text-secondary italic">"${requestScope.loremIpsum}"</p>
        </div>

        <!-- Botón Certificado (Solo si es su propio perfil) -->
        <c:if test="${sessionScope.dni eq requestScope.alumno.dni}">
          <a href="certificado" class="btn btn-primary">
            <i class="bi bi-file-earmark-pdf"></i> Generar Certificado Oficial
          </a>
        </c:if>
      </div>
    </div>
  </div>
</div>