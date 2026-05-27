<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/views/header.jsp" />

<div class="row">
    <div class="col-lg-8 col-md-12 mb-4 mx-auto">
        <div class="mb-4">
            <a href="${pageContext.request.contextPath}/profesor/asignaturas" class="text-decoration-none text-muted mb-2 d-inline-block">&larr; Volver a asignaturas</a>
            <h2 class="nol-title">Alumnos matriculados en ${acr}</h2>
            <p class="nol-lead">Selecciona un alumno para calificar.</p>
        </div>

        <c:if test="${not empty alumnos}">
            <div class="d-flex flex-column gap-3">
                <c:forEach var="alumno" items="${alumnos}" varStatus="loop">
                    <div class="nol-card d-flex align-items-center p-3">
                        <img src="${pageContext.request.contextPath}/avatar/${alumno.foto}" 
                             class="rounded-circle me-3" alt="Foto de ${alumno.nombre}" 
                             style="width: 60px; height: 60px; object-fit: cover; border: 2px solid var(--nol-accent);">
                        
                        <div class="flex-grow-1">
                            <h5 class="mb-1 text-white">${alumno.nombre}</h5>
                            <p class="mb-1 text-white-50 small">DNI: ${alumno.dni} | Nota: <strong class="text-white">${alumno.nota}</strong></p>
                            <p class="mb-0 text-muted" style="font-size: 0.85rem;">${loremIpsum}</p>
                        </div>

                        <!-- El enlace pasa asig (para el Servlet de Calificar) y el index exacto -->
                        <a href="${pageContext.request.contextPath}/asignaturaProfesor?asig=${acr}&index=${loop.index}" 
                           class="btn btn-outline-light ms-3">
                            Calificar
                        </a>
                    </div>
                </c:forEach>
            </div>
        </c:if>
        <c:if test="${empty alumnos}">
            <div class="nol-card p-4 text-center">
                <p class="mb-0 text-white">No hay alumnos matriculados en esta asignatura.</p>
            </div>
        </c:if>
    </div>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp" />