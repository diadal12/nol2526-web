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

        <div class="col-sm-6 col-lg-4">
            <div class="card h-100 border-0 shadow-sm">
                <div class="card-body text-center py-4">
                    <p class="text-muted small text-uppercase tracking-wide mb-2">
                        Tu calificación
                    </p>

                    <c:choose>
                        <%-- Sin nota todavía --%>
                        <c:when test="${empty requestScope.nota}">
                            <span class="display-6 fw-light text-secondary">—</span>
                            <p class="text-muted small mt-2 mb-0">Pendiente de calificación</p>
                        </c:when>

                        <%-- Aprobado (nota >= 5) --%>
                        <c:when test="${requestScope.nota >= 5}">
                            <span class="display-4 fw-semibold text-success">
                                <fmt:formatNumber value="${requestScope.nota}"
                                                  maxFractionDigits="1"/>
                            </span>
                            <p class="text-success small mt-2 mb-0">
                                <c:choose>
                                    <c:when test="${requestScope.nota >= 9}">Matrícula de Honor</c:when>
                                    <c:when test="${requestScope.nota >= 7}">Notable / Sobresaliente</c:when>
                                    <c:otherwise>Aprobado</c:otherwise>
                                </c:choose>
                            </p>
                        </c:when>

                        <%-- Suspenso (nota < 5) --%>
                        <c:otherwise>
                            <span class="display-4 fw-semibold text-danger">
                                <fmt:formatNumber value="${requestScope.nota}"
                                                  maxFractionDigits="1"/>
                            </span>
                            <p class="text-danger small mt-2 mb-0">Suspenso</p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <%-- Tarjeta: nota media de la asignatura --%>
        <div class="col-sm-6 col-lg-4">
            <div class="card h-100 border-0 shadow-sm">
                <div class="card-body text-center py-4">
                    <p class="text-muted small text-uppercase mb-2">
                        Media de la asignatura
                    </p>
                    <c:choose>
                        <c:when test="${empty requestScope.notaMedia}">
                            <span class="display-6 fw-light text-secondary">—</span>
                            <p class="text-muted small mt-2 mb-0">Sin datos aún</p>
                        </c:when>
                        <c:otherwise>
                            <span class="display-4 fw-light text-secondary">
                                <fmt:formatNumber value="${requestScope.notaMedia}"
                                                  maxFractionDigits="1"/>
                            </span>
                            <p class="text-muted small mt-2 mb-0">Sobre 10 puntos</p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <%-- Tarjeta: créditos ECTS --%>
        <div class="col-sm-6 col-lg-4">
            <div class="card h-100 border-0 shadow-sm">
                <div class="card-body text-center py-4">
                    <p class="text-muted small text-uppercase mb-2">Créditos ECTS</p>
                    <span class="display-4 fw-light text-primary">
                        ${requestScope.asignatura.creditos}
                    </span>
                    <p class="text-muted small mt-2 mb-0">
                        <c:choose>
                            <c:when test="${not empty requestScope.nota and requestScope.nota >= 5}">
                                Superados
                            </c:when>
                            <c:otherwise>
                                Pendientes
                            </c:otherwise>
                        </c:choose>
                    </p>
                </div>
            </div>
        </div>
    </div>

    <c:if test="${not empty requestScope.nota}">
        <div class="mb-5">
            <div class="d-flex justify-content-between small text-muted mb-1">
                <span>0</span>
                <span>Tu nota:
                    <strong>
                        <fmt:formatNumber value="${requestScope.nota}" maxFractionDigits="1"/>
                    </strong>
                </span>
                <span>10</span>
            </div>
            <div class="progress" style="height: 10px; border-radius: 6px;">
                <c:set var="porcentaje" value="${requestScope.nota * 10}"/>
                <div class="progress-bar
                            ${requestScope.nota >= 5 ? 'bg-success' : 'bg-danger'}"
                     role="progressbar"
                     style="width: ${porcentaje}%"
                     aria-valuenow="${requestScope.nota}"
                     aria-valuemin="0"
                     aria-valuemax="10">
                </div>
            </div>
            <div class="position-relative mt-1" style="height: 16px;">
                <div style="position:absolute; left:50%; transform:translateX(-50%);
                            font-size:0.7rem; color:#6c757d;">
                    Aprobado ↑
                </div>
            </div>
        </div>
    </c:if>

    <div class="card border-0 shadow-sm mb-4">
        <div class="card-header bg-transparent border-bottom py-3">
            <h5 class="mb-0 fw-normal">Información de la asignatura</h5>
        </div>
        <div class="card-body">
            <dl class="row mb-0">
                <dt class="col-sm-4 text-muted fw-normal">Nombre completo</dt>
                <dd class="col-sm-8">${requestScope.asignatura.nombre}</dd>

                <dt class="col-sm-4 text-muted fw-normal">Acrónimo</dt>
                <dd class="col-sm-8">
                    <code>${requestScope.asignatura.acronimo}</code>
                </dd>

                <dt class="col-sm-4 text-muted fw-normal">Curso</dt>
                <dd class="col-sm-8">${requestScope.asignatura.curso}º</dd>

                <dt class="col-sm-4 text-muted fw-normal">Cuatrimestre</dt>
                <dd class="col-sm-8">${requestScope.asignatura.cuatrimestre}</dd>

                <dt class="col-sm-4 text-muted fw-normal">Créditos ECTS</dt>
                <dd class="col-sm-8 mb-0">${requestScope.asignatura.creditos}</dd>
            </dl>
        </div>
    </div>

    <%-- ── Acciones ── --%>
    <div class="d-flex gap-2 flex-wrap">
        <a href="${pageContext.request.contextPath}/alumno/asignaturas"
           class="btn btn-outline-secondary btn-sm">
            ← Volver a mis asignaturas
        </a>

        <a href="${pageContext.request.contextPath}/alumno/certificado"
           class="btn btn-outline-primary btn-sm">
            Ver certificado de notas
        </a>
    </div>

</div>
