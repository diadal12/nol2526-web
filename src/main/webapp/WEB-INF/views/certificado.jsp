<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html><html><head>
  <link href="...bootstrap.min.css" rel="stylesheet">
  <style>
    @media print {
      .no-print { display: none !important; }
      body { font-size: 12pt; }
    }
  </style>
</head><body>

<div class="container py-4">
  <h2 class="text-center">
    Certificado de Calificaciones
  </h2>
  <p>
    <strong>Alumno/a:</strong>
    ${requestScope.alumno.apellidos},
    ${requestScope.alumno.nombre}
  </p>
  <img
    src="data:image/png;base64,${requestScope.fotoBase64}"
    style="width:80px">

  <table class="table table-bordered mt-3">
    <thead><tr>
      <th>Asignatura</th><th>Créditos</th><th>Nota</th>
    </tr></thead>
    <tbody>
    <c:forEach var="entry"
               items="${requestScope.notasMap}">
      <tr>
        <td>${entry.key}</td>
        <td>${entry.value.creditos}</td>
        <td>${entry.value.nota}</td>
      </tr>
    </c:forEach>
    </tbody>
  </table>

  <button class="btn btn-primary no-print"
          onclick="window.print()">
    Imprimir
  </button>
</div>
</body></html>