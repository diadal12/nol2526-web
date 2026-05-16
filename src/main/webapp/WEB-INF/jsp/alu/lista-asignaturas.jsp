<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<div class="row">
    
    <%-- MITAD IZQUIERDA: Lista de asignaturas (7 columnas) --%>
    <div class="col-lg-7 col-md-12 mb-4">
        <div class="mb-4">
            <h2 class="nol-title">Mis Asignaturas</h2>
            <p class="nol-lead">Selecciona una asignatura para gestionar o consultar detalles.</p>
        </div>

        <div class="list-group shadow-sm">
            <c:forEach var="item" items="${asignaturas}">
                <div class="list-group-item list-group-item-action d-flex justify-content-between align-items-center p-3" 
                     style="background: var(--nol-mid); border-color: rgba(45, 125, 210, 0.18);">
                    
                    <div class="d-flex align-items-center">
                        <div class="icon-box rounded p-2 me-3" style="background: rgba(45, 125, 210, 0.18); color: var(--nol-accent);">
                            <i class="bi bi-book"></i>
                        </div>
                        <a href="detalle?asig=${item.asignatura}" class="text-decoration-none fw-semibold text-white fs-5">
                            ${item.asignatura}
                        </a>
                    </div>

                    <div class="text-end">
                        <span class="badge badge-nol">
                            Nota: ${item.nota}
                        </span>
                    </div>
                </div>
            </c:forEach>
        </div>

        <c:if test="${empty asignaturas}">
            <div class="alert mt-3" style="background: rgba(45, 125, 210, 0.12); border: 1px solid rgba(45, 125, 210, 0.3); color: #fff;">
                No tienes asignaturas registradas en este momento.
            </div>
        </c:if>
    </div>

    <%-- MITAD DERECHA: Perfil del Alumno (5 columnas) --%>
    <div class="col-lg-5 col-md-12">
        <div class="nol-card text-center">
            <img src="https://via.placeholder.com/120" alt="Foto de perfil" class="rounded-circle mb-3 shadow-sm" 
                 style="width: 120px; height: 120px; border: 2px solid var(--nol-accent); object-fit: cover;">
            
            <h5>${requestScope.nombre}</h5>
            <p class="nol-card-label">Matriculado</p>
            
            <div class="nol-divider"></div>
            
            <p>
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent id dui lacinia, maximus velit quis, finibus orci. 
                Sed a vulputate purus. Aliquam in lacus at ex viverra blandit sit amet eget mauris."
            </p>

            <div class="mt-4">
                <button class="btn-nol-outline btn-nol-outline-block">Editar Perfil</button>
            </div>
        </div>
    </div>

</div>