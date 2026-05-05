<%@ taglib uri="[http://java.sun.com/jsp/jstl/core](http://java.sun.com/jsp/jstl/core)" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Certificado Oficial - ${requestScope.alumno.nombre}</title>
    <link href="[https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css](https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css)" rel="stylesheet">
    <style>
        body { background-color: white; }
        .header-cert { border-bottom: 2px solid #dee2e6; margin-bottom: 2rem; }
        @media print {
            .no-print { display: none !important; }
            .card { border: none !important; }
            body { padding: 0; }
        }
    </style>
</head>
<body>

<div class="container py-5">
    <!-- Cabecera del Certificado -->
    <div class="d-flex justify-content-between align-items-center header-cert pb-3">
        <div>
            <h2 class="mb-0">Certificado de Calificaciones</h2>
            <p class="text-muted mb-0">Expediente Académico Oficial</p>
        </div>
        <img src="data:image/png;base64,${requestScope.fotoBase64}" 
             alt="Foto Alumno" 
             class="img-thumbnail shadow-sm" 
             style="width:100px; height:120px; object-fit: cover;">
    </div>

    <!-- Datos del Alumno -->
    <div class="mb-4">
        <p class="mb-1"><strong>Alumno/a:</strong> ${requestScope.alumno.apellidos}, ${requestScope.alumno.nombre}</p>
        <p class="mb-1"><strong>DNI:</strong> ${sessionScope.dni}</p>
        <p class="mb-1"><strong>Fecha de emisión:</strong> <%= new java.util.Date() %></p>
    </div>

    <!-- Tabla de Notas -->
    <table class="table table-striped table-hover border">
        <thead class="table-dark">
            <tr>
                <th>Asignatura</th>
                <th class="text-center">Créditos</th>
                <th class="text-center">Nota Final</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="entry" items="${requestScope.notasMap}">
                <tr>
                    <td>${entry.key}</td>
                    <td class="text-center">${entry.value.creditos}</td>
                    <td class="text-center">
                        <span class="fw-bold ${entry.value.nota >= 5 ? 'text-success' : 'text-danger'}">
                            ${entry.value.nota}
                        </span>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <!-- Botón de acción -->
    <div class="text-end mt-4">
        <button class="btn btn-secondary no-print" onclick="window.history.back()">
            Volver
        </button>
        <button class="btn btn-primary no-print" onclick="window.print()">
            <i class="bi bi-printer"></i> Imprimir Certificado
        </button>
    </div>
</div>

</body>
</html>