<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ include file="/WEB-INF/views/layout.jsp"%>

<h2>Mis asignaturas</h2>

<ul class="list-group mt-3">
<c:forEach var="a" items="${requestScope.asignaturas}">
  <li class="list-group-item">

    <c:choose>
      <c:when test="${rolActual eq 'alu'}">
        <a href="detalle?asig=${a.acronimo}">
          ${a.nombre}
        </a>
      </c:when>
      <c:otherwise>
        <a href="alumnos?asig=${a.acronimo}">
          ${a.nombre}
        </a>
      </c:otherwise>
    </c:choose>

    <span class="badge bg-secondary float-end">
      ${a.creditos} cr.
    </span>
  </li>
</c:forEach>
</ul>