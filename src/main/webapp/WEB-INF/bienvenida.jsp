<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bienvenid@ — Notas OnLine</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/nol.css" rel="stylesheet">

<div class="bienvenida-wrap">
    <h1 class="display-4 fw-bold">Bienvenid@ a Notas OnLine</h1>
    <p class="lead">La plataforma oficial para la consulta y gestión de calificaciones académicas.</p>

    <div class="bienvenida-divider"></div>

    <div class="row g-4 justify-content-center mt-2">
        <div class="col-md-5">
            <div class="nol-card">
                <h5>Portal del Alumno</h5>
                <p class="small">Accede para ver tu expediente y descargar certificados.</p>
                <a href="${pageContext.request.contextPath}/alumno/asignaturas" class="btn-nol-primary">
                    Consultar mis notas
                </a>
            </div>
        </div>

        <div class="col-md-5">
            <div class="nol-card">
                <h5>Portal Docente</h5>
                <p class="small">Gestión de actas, introducción de notas y listado de alumnos.</p>
                <a href="${pageContext.request.contextPath}/profesor/asignaturas" class="btn-nol-outline">
                    Gestionar mis grupos
                </a>
            </div>
        </div>
    </div>
</div>