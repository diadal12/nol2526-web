<%@ taglib uri="[http://java.sun.com/jsp/jstl/core](http://java.sun.com/jsp/jstl/core)" prefix="c" %>

<div class="text-center py-5">
    <h1 class="display-4 fw-bold text-primary">Bienvenid@ a Notas OnLine</h1>
    <p class="lead text-secondary">La plataforma oficial para la consulta y gestión de calificaciones académicas.</p>
    
    <hr class="my-4 mx-auto" style="max-width: 100px;">

    <div class="row g-4 justify-content-center mt-2">
        <div class="col-md-5">
            <div class="card h-100 border-0 shadow-sm">
                <div class="card-body py-4">
                    <h5 class="card-title">Portal del Alumno</h5>
                    <p class="card-text text-muted small">Accede para ver tu expediente y descargar certificados.</p>
                    <a href="${pageContext.request.contextPath}/alumno/asignaturas" class="btn btn-primary w-100">
                        Consultar mis notas
                    </a>
                </div>
            </div>
        </div>

        <div class="col-md-5">
            <div class="card h-100 border-0 shadow-sm">
                <div class="card-body py-4">
                    <h5 class="card-title">Portal Docente</h5>
                    <p class="card-text text-muted small">Gestión de actas, introducción de notas y listado de alumnos.</p>
                    <a href="${pageContext.request.contextPath}/profesor/asignaturas" class="btn btn-outline-dark w-100">
                        Gestionar mis grupos
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>