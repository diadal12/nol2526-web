<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/views/header.jsp" />

<div class="row">

    <!-- MITAD IZQUIERDA -->
    <div class="col-lg-7 col-md-12 mb-4">
        <div class="mb-4">
            <h2 class="nol-title">Mis Asignaturas</h2>
            <p class="nol-lead">Selecciona una asignatura para gestionar o consultar detalles.</p>
        </div>

        <c:if test="${not empty asignaturas}">
            <div class="d-flex flex-column gap-3">
                <c:forEach var="item" items="${asignaturas}">
                    <div class="nol-card d-flex justify-content-between align-items-center p-3">

                        <div class="d-flex align-items-center">
                            <div class="icon-box rounded p-2 me-3"
                                 style="background: rgba(45, 125, 210, 0.18); color: var(--nol-accent);">
                                <i class="bi bi-book"></i>
                            </div>

                            <a href="detalle?asig=${item.key.acronimo}"
                               class="text-decoration-none fw-semibold text-white fs-5">
                                ${item.key.acronimo}
                            </a>
                        </div>

                        <div class="text-end">
                            <span class="badge-nol">
                                Nota: ${item.value}
                            </span>
                        </div>
                        
                        
						<div class="dropdown">
						    <button class="btn btn-sm btn-outline-light dropdown-toggle"
						            type="button"
						            data-bs-toggle="dropdown">
						        Info
						    </button>
						
						    <div class="dropdown-menu p-3 text-white"
						         style="min-width: 250px; background: #1e1e2f;">
						
						        <p><strong>Acrónimo:</strong> ${item.key.acronimo}</p>
						        <p><strong>Nombre:</strong> ${item.key.nombre}</p>
						        <p><strong>Créditos:</strong> ${item.key.creditos}</p>
						        <p><strong>Curso:</strong> ${item.key.curso}</p>
						    </div>
						</div>
                                             
                    </div>
                </c:forEach>
            </div>
        </c:if>

        <c:if test="${empty asignaturas}">
            <div class="nol-card p-4 text-center">
                <p class="mb-0 text-white">No tienes asignaturas registradas.</p>
            </div>
        </c:if>
    </div>

    <!-- PERFIL -->
    <div class="col-lg-5 col-md-12">
        <div class="nol-card text-center">

            <img src="${pageContext.request.contextPath}/avatar/${fotoUsuario}"
                 class="rounded-circle mb-3 shadow-sm"
                 style="width: 120px; height: 120px; object-fit: cover;">

            <h5>${requestScope.nombre}</h5>
            <p class="nol-card-label">Matriculado</p>

            <div class="nol-divider"></div>

            <p>${loremIpsum}</p>

            <div class="mt-4 d-flex flex-column gap-2">
                <a href="${pageContext.request.contextPath}/alumno/certificado"
                	target="_blank"
                   class="btn-nol-primary btn-nol-primary-block">
                    Ver certificado
                </a>
            </div>
        </div>
    </div>

</div>

<jsp:include page="/WEB-INF/views/footer.jsp" />
``