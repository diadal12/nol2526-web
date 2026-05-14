<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%-- 1. IMPORTANTE: Importamos la librería JSTL Core para usar las etiquetas --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<div class="mb-4">
    <h2 class="fw-bold">Mis Asignaturas</h2>
    <p class="text-muted">Selecciona una asignatura para gestionar o consultar detalles.</p>
</div>

<div class="list-group shadow-sm">
    <%-- 2. AQUÍ VA EL FOREACH: Recorre la lista que enviaste desde el Servlet --%>
    <c:forEach var="item" items="${asignaturas}">
        <div class="list-group-item list-group-item-action d-flex justify-content-between align-items-center p-3">
            
            <div class="d-flex align-items-center">
                <div class="icon-box bg-primary-subtle text-primary rounded p-2 me-3">
                    <i class="bi bi-book"></i>
                </div>
                
                <%-- 3. JSTL 'choose' sustituye a tu if/else del rol --%>
                <c:choose>
                    <c:when test="${rolActual == 'alu'}">
                        <a href="detalle?asig=${item.asignatura}" class="text-decoration-none fw-semibold text-dark fs-5">
                            ${item.asignatura}
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="alumnos?asig=${item.asignatura}" class="text-decoration-none fw-semibold text-dark fs-5">
                            ${item.asignatura}
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="text-end">
                <%-- 4. Sustituimos los ECTS por la NOTA que recibimos de la base de datos --%>
                <span class="badge bg-secondary rounded-pill">
                    Nota: ${item.nota}
                </span>
            </div>

        </div>
    </c:forEach>
</div>

<%-- 5. Lógica para mostrar el mensaje de "vacío" usando JSTL en lugar de Java --%>
<c:if test="${empty asignaturas}">
    <div class="alert alert-info">
        No tienes asignaturas registradas en este momento.
    </div>
</c:if>