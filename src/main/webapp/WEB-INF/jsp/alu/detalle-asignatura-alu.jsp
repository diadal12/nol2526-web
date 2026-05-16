<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core"    prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"     prefix="fmt" %>
<%--
    Vista: detalle de una asignatura para el alumno autenticado.

    Atributos esperados en requestScope (puestos por AlumnoDetalleAsignaturaServlet):
      - asignatura  : objeto Asignatura  { acronimo, nombre, curso, cuatrimestre, creditos }
      - nota        : Float o null        (null = sin calificar todavía)
      - notaMedia   : Float o null        (media de todos los alumnos en esa asignatura)

    Atributo en sessionScope:
      - dni         : String              (DNI del alumno en sesión, para el enlace de vuelta)
--%>
<%@ include file="/WEB-INF/views/layout.jsp" %>

<div class="container py-4">

    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item">
                <a href="${pageContext.request.contextPath}/alumno/asignaturas">
                    Mis asignaturas
                </a>
            </li>
            <li class="breadcrumb-item active" aria-current="page">
                ${requestScope.asignatura.nombre}
            </li>
        </ol>
    </nav>

    <div class="row align-items-start mb-4">
        <div class="col">
            <h2 class="mb-1">${requestScope.asignatura.nombre}</h2>
            <p class="text-muted mb-0">
                <span class="badge bg-secondary me-1">
                    ${requestScope.asignatura.acronimo}
                </span>
                Curso ${requestScope.asignatura.curso} &middot;
                Cuatrimestre ${requestScope.asignatura.cuatrimestre} &middot;
                ${requestScope.asignatura.creditos} créditos ECTS
            </p>
        </div>
    </div>

    <div class="row g-3 mb-5">

        <%-- Tarjeta: tu calificación --%>
        <div class="col-sm-6">
            <div class="nol-card nol-card-center">
                <p class="nol-card-label">Tu calificación</p>
                <c:choose>
                    <c:when test="${empty requestScope.nota}">
                        <div class="nol-card-value nol-value-muted">—</div>
                        <p class="nol-card-sub nol-sub-muted">Pendiente de calificación</p>
                    </c:when>
                    <c:when test="${requestScope.nota >= 5}">
                        <div class="nol-card-value nol-value-success">
                            <fmt:formatNumber value="${requestScope.nota}" maxFractionDigits="1"/>
                        </div>
                        <p class="nol-card-sub nol-sub-success">
                            <c:choose>
                                <c:when test="${requestScope.nota >= 9}">Matrícula de Honor</c:when>
                                <c:when test="${requestScope.nota >= 7}">Notable / Sobresaliente</c:when>
                                <c:otherwise>Aprobado</c:otherwise>
                            </c:choose>
                        </p>
                    </c:when>
                    <c:otherwise>
                        <div class="nol-card-value nol-value-danger">
                            <fmt:formatNumber value="${requestScope.nota}" maxFractionDigits="1"/>
                        </div>
                        <p class="nol-card-sub nol-sub-danger">Suspenso</p>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <%-- Tarjeta: nota media de la asignatura --%>
        <div class="col-sm-6">
            <div class="nol-card nol-card-center">
                <p class="nol-card-label">Media de la asignatura</p>
                <c:choose>
                    <c:when test="${empty requestScope.notaMedia}">
                        <div class="nol-card-value nol-value-muted">—</div>
                        <p class="nol-card-sub nol-sub-muted">Sin datos aún</p>
                    </c:when>
                    <c:otherwise>
                        <div class="nol-card-value nol-value-accent">
                            <fmt:formatNumber value="${requestScope.notaMedia}" maxFractionDigits="1"/>
                        </div>
                        <p class="nol-card-sub nol-sub-muted">Sobre 10 puntos</p>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

    </div>

    <c:if test="${not empty requestScope.nota}">
        <div class="nol-progress-wrap mb-5">
            <div class="nol-progress-header">
                <span>0</span>
                <span>Tu nota: <strong><fmt:formatNumber value="${requestScope.nota}" maxFractionDigits="1"/></strong></span>
                <span>10</span>
            </div>
            <div class="nol-progress">
                <c:set var="porcentaje" value="${requestScope.nota * 10}"/>
                <div class="${requestScope.nota >= 5 ? 'nol-progress-bar nol-progress-bar-success' : 'nol-progress-bar nol-progress-bar-danger'}"
                     role="progressbar"
                     style="width: ${porcentaje}%"
                     aria-valuenow="${requestScope.nota}" aria-valuemin="0" aria-valuemax="10">
                </div>
            </div>
            <p class="nol-progress-mid-label">↑ Aprobado (5,0)</p>
        </div>
    </c:if>

    <div class="nol-info-card mb-4">
        <div class="nol-info-card-header">
            <h5>Información de la asignatura</h5>
        </div>
        <div class="nol-info-card-body">
            <dl class="nol-dl">
                <dt>Nombre completo</dt>
                <dd>${requestScope.asignatura.nombre}</dd>

                <dt>Acrónimo</dt>
                <dd><code>${requestScope.asignatura.acronimo}</code></dd>

                <dt>Curso</dt>
                <dd>${requestScope.asignatura.curso}º</dd>

                <dt>Cuatrimestre</dt>
                <dd>${requestScope.asignatura.cuatrimestre}</dd>

                <dt>Créditos ECTS</dt>
                <dd>${requestScope.asignatura.creditos}</dd>
            </dl>
        </div>
    </div>

    <%-- ── Acciones ── --%>
    <div class="d-flex gap-2 flex-wrap">
        <a href="${pageContext.request.contextPath}/alumno/asignaturas"
           class="btn-nol-outline">
            ← Volver a mis asignaturas
        </a>
        <a href="${pageContext.request.contextPath}/alumno/certificado"
           class="btn-nol-primary">
            Ver certificado de notas
        </a>
    </div>

</div>
