<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="mb-4">
  <h2 class="fw-bold">Mis Asignaturas</h2>
  <p class="text-muted">Selecciona una asignatura para gestionar o consultar detalles.</p>
</div>

<div class="list-group shadow-sm">
  <c:forEach var="a" items="${requestScope.asignaturas}">
    <div class="list-group-item list-group-item-action d-flex justify-content-between align-items-center p-3">
      
      <div class="d-flex align-items-center">
        <div class="icon-box bg-primary-subtle text-primary rounded p-2 me-3">
          <i class="bi bi-book"></i>
        </div>
        
        <c:choose>
          <c:when test="${rolActual eq 'alu'}">
            <a href="detalle?asig=${a.acronimo}" class="text-decoration-none fw-semibold text-dark fs-5">
              ${a.nombre}
            </a>
          </c:when>
          <c:otherwise>
            <a href="alumnos?asig=${a.acronimo}" class="text-decoration-none fw-semibold text-dark fs-5">
              ${a.nombre}
            </a>
          </c:otherwise>
        </c:choose>
      </div>

      <div class="text-end">
        <span class="badge bg-secondary rounded-pill">
          ${a.creditos} ECTS
        </span>
        <small class="d-block text-muted mt-1" style="font-size: 0.7rem;">${a.acronimo}</small>
      </div>

    </div>
  </c:forEach>
</div>

<c:if test="${empty requestScope.asignaturas}">
  <div class="alert alert-info">
    No tienes asignaturas registradas en este momento.
  </div>
</c:if>