<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<jsp:include page="/WEB-INF/views/header.jsp" />

<div class="bienvenida-wrap w-100 text-center d-flex flex-column justify-content-center align-items-center"
     style="min-height: 70vh;">

    <h1 class="display-4 fw-bold">Bienvenid@ a Notas OnLine</h1>
    <p class="lead">
        La plataforma oficial para la consulta y gestión de calificaciones académicas.
    </p>

    <div class="bienvenida-divider"></div>

    <div class="row g-4 justify-content-center mt-4 text-start">

        <!-- PORTAL ALUMNO -->
        <div class="col-md-4">
            <div class="nol-card h-100">
                <h5>Portal del Alumno</h5>
                <p class="small">
                    Accede para ver tu expediente y descargar certificados.
                </p>

                <a href="${pageContext.request.contextPath}/alumno/asignaturas"
                   class="btn-nol-primary mt-2">
                    Consultar mis notas
                </a>
            </div>
        </div>

        <!-- PORTAL DOCENTE -->
        <div class="col-md-4">
            <div class="nol-card h-100">
                <h5>Portal Docente</h5>
                <p class="small">
                    Gestión de actas, introducción de notas y listado de alumnos.
                </p>

                <a href="${pageContext.request.contextPath}/profesor/asignaturas"
                   class="btn-nol-outline mt-2">
                    Gestionar mis grupos
                </a>
            </div>
        </div>

    </div>


</div>

<jsp:include page="/WEB-INF/views/footer.jsp" />