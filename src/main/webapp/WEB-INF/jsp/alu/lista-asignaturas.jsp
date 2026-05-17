<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ include file="/WEB-INF/views/layout.jsp" %>

<div class="row">
    
    <%-- MITAD IZQUIERDA: Lista de asignaturas (7 columnas) --%>
    <div class="col-lg-7 col-md-12 mb-4">
        <div class="mb-4">
            <h2 class="nol-title">Mis Asignaturas</h2>
            <p class="nol-lead">Selecciona una asignatura para gestionar o consultar detalles.</p>
        </div>

        <c:if test="${not empty asignaturas}">
            <div class="d-flex flex-column gap-3">
                <c:forEach var="item" items="${asignaturas}">
                    <div class="nol-card d-flex justify-content-between align-items-center p-3" style="height: auto;">
                        
                        <div class="d-flex align-items-center">
                            <div class="icon-box rounded p-2 me-3" style="background: rgba(45, 125, 210, 0.18); color: var(--nol-accent); display: inline-flex; align-items: center; justify-content: center;">
                                <i class="bi bi-book"></i>
                            </div>
                            <a href="detalle?asig=${item.asignatura}" class="text-decoration-none fw-semibold text-white fs-5">
                                ${item.asignatura}
                            </a>
                        </div>

                        <div class="text-end">
                            <span class="badge-nol">
                                Nota: ${item.nota}
                            </span>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>

        <c:if test="${empty asignaturas}">
            <div class="nol-card p-4 text-center">
                <p class="mb-0 text-white">No tienes asignaturas registradas en este momento.</p>
            </div>
        </c:if>
    </div>

    <%-- MITAD DERECHA: Perfil del Alumno (5 columnas) --%>
    <div class="col-lg-5 col-md-12">
        <div class="nol-card text-center">
            <img src="${pageContext.request.contextPath}/avatar/${fotoUsuario}" alt="Foto de ${requestScope.nombre}" class="rounded-circle mb-3 shadow-sm" 
                 style="width: 120px; height: 120px; border: 2px solid var(--nol-accent); object-fit: cover;">
            
            <h5>${requestScope.nombre}</h5>
            <p class="nol-card-label">Matriculado</p>
            
            <div class="nol-divider"></div>
            
            <p class="text-justify">
                ${loremIpsum}
            </p>

            <%-- Bloque de acciones --%>
            <div class="mt-4 d-flex flex-column gap-2">
                <a href="${pageContext.request.contextPath}/alumno/certificado" class="btn-nol-primary btn-nol-primary-block">
                    Ver certificado de notas
                </a>
                <button class="btn-nol-outline btn-nol-outline-block">Editar Perfil</button>
            </div>
        </div>
    </div>

</div>