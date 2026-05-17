<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bienvenid@ — Notas OnLine</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/nol.css" rel="stylesheet">
</head>

<body class="d-flex flex-column min-vh-100 justify-content-center align-items-center">

    <div class="bienvenida-wrap w-100 text-center">
        
        <h1 class="display-4 fw-bold">Bienvenid@ a Notas OnLine</h1>
        <p class="lead">La plataforma oficial para la consulta y gestión de calificaciones académicas.</p>
        <div class="bienvenida-divider"></div>
        
        <div class="row g-4 justify-content-center mt-4 text-start">
            <div class="col-md-4">
                <div class="nol-card h-100">
                    <h5>Portal del Alumno</h5>
                    <p class="small">Accede para ver tu expediente y descargar certificados.</p>
                    <a href="${pageContext.request.contextPath}/alumno/asignaturas" class="btn-nol-primary mt-2">
                        Consultar mis notas
                    </a>
                </div>
            </div>
            <div class="col-md-4">
                <div class="nol-card h-100">
                    <h5>Portal Docente</h5>
                    <p class="small">Gestión de actas, introducción de notas y listado de alumnos.</p>
                    <a href="${pageContext.request.contextPath}/profesor/asignaturas" class="btn-nol-outline mt-2">
                        Gestionar mis grupos
                    </a>
                </div>
            </div>
        </div>


        <div class="mt-5 pt-4 text-start mx-auto text-white" style="max-width: 600px; border-top: 1px solid rgba(255,255,255,0.2);">
            <h5 class="fw-bold text-white">Grupo DEW TI12</h5>
            <ol class="text-white fs-6">
                <li>Erick Mark</li>
                <li>Diego Adsuara</li>
                <li>Daniel Soben</li>
                <li>Marcos Peralta</li>
                <li>Helen Doval</li>
                <li>Artur Kryvunets</li>
            </ol>
        </div>

    </div>

</body>
</html>