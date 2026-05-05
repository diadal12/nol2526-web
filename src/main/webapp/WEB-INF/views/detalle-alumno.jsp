<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ include file="/WEB-INF/views/layout.jsp"%>

<div class="card">
  <div class="card-body row">

    <div class="col-md-3">
      <img
        src="data:image/png;base64,${requestScope.fotoBase64}"
        class="img-fluid rounded"
        alt="Foto de ${requestScope.alumno.nombre}">
    </div>

    <div class="col-md-9">
      <h3>
        ${requestScope.alumno.apellidos},
        ${requestScope.alumno.nombre}
        (${requestScope.alumno.dni})
      </h3>

      <p>[Matriculad@ en:
        <c:forEach var="a"
                   items="${requestScope.asignaturas}"
                   varStatus="s">
          ${a}<c:if test="${!s.last}">, </c:if>
        </c:forEach>]
      </p>

      <p>${requestScope.loremIpsum}</p>

      <c:if test="${sessionScope.dni eq requestScope.alumno.dni}">
        <a href="certificado" class="btn btn-sm btn-outline-primary">
          Imprimir certificado
        </a>
      </c:if>
    </div>
  </div>
</div>