<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>

<jsp:include page="/WEB-INF/views/header.jsp" />

<div class="row">

    <div class="col-lg-7 col-md-12 mb-4">
        <div class="mb-4">
            <h2 class="nol-title">Mis Asignaturas</h2>
            <p class="nol-lead">Selecciona una asignatura para gestionar o consultar detalles.</p>
        </div>

        <c:if test="${not empty asignaturas}">
            <div class="d-flex flex-column gap-3">
                <c:forEach var="item" items="${asignaturas}">
                    <div class="nol-card d-flex justify-content-between align-items-center p-3">

                        <div class="d-flex align-items-center">
                            <div class="icon-box rounded p-2 me-3"
                                 style="background: rgba(45, 125, 210, 0.18); color: var(--nol-accent);">
                                <i class="bi bi-book"></i>
                            </div>

                            <a href="${pageContext.request.contextPath}/asignaturaProfesor?asig=${item.key.acronimo}"
                               class="text-decoration-none fw-semibold text-white fs-5">
                                ${item.key.nombre} (${item.key.acronimo})
                            </a>
                        </div>

                        <div class="text-end">
                            <span class="badge-nol">
                                Media: <fmt:formatNumber value="${item.value}" maxFractionDigits="2" />
                            </span>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>

        <c:if test="${empty asignaturas}">
            <div class="nol-card p-4 text-center">
                <p class="mb-0 text-white">No tienes asignaturas registradas.</p>
            </div>
        </c:if>
    </div>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp" />
``