<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<style>
    /* ESTILOS EXCLUSIVOS PARA LA IMPRESORA */
    @media print {
        /* Ocultamos el menú superior, el pie de página y el propio botón de imprimir */
        nav, footer, .no-print {
            display: none !important;
        }
        /* Convertimos el fondo oscuro a blanco y quitamos sombras para el papel */
        body, .nol-card, main {
            background-color: white !important;
            background: none !important;
            color: black !important;
            box-shadow: none !important;
            border: none !important;
        }
        /* Forzamos que las letras blancas de tu tema se vuelvan negras en el papel */
        .text-white, .text-white-50 {
            color: black !important;
        }
        /* La tabla pierde sus bordes oscuros y adapta su color */
        .badge {
            background-color: transparent !important;
            color: black !important;
            border: 1px solid black !important;
        }
        /* Que la tarjeta ocupe el 100% del folio */
        .container {
            width: 100% !important;
            max-width: 100% !important;
        }
    }
</style>

<div class="container mt-4 mb-5" id="contenido-certificado">
    <div class="row justify-content-center">
        <div class="col-lg-10">
            
            <!-- TARJETA PRINCIPAL DEL CERTIFICADO -->
            <div class="nol-card p-5" style="background: var(--nol-bg-dark, #1e293b); border: 1px solid rgba(255,255,255,0.1);">

                <!-- Cabecera y Botón de Imprimir -->
                <div class="d-flex justify-content-between align-items-center mb-4 pb-3" style="border-bottom: 1px solid rgba(255,255,255,0.2);">
                    <div>
                        <h2 class="fw-bold text-white mb-0" style="font-family: 'Georgia', serif;">Certificado Académico</h2>
                        <p class="text-white-50 mb-0">Plataforma Oficial Notas OnLine</p>
                    </div>
                    <!-- Botón nativo de Javascript para abrir el diálogo de impresión -->
                    <button onclick="window.print()" class="btn btn-primary d-flex align-items-center gap-2 px-4 no-print" style="background-color: var(--nol-mid); border: none;">
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-printer" viewBox="0 0 16 16">
                            <path d="M2.5 8a.5.5 0 1 0 0-1 .5.5 0 0 0 0 1z"/>
                            <path d="M5 1a2 2 0 0 0-2 2v2H2a2 2 0 0 0-2 2v3a2 2 0 0 0 2 2h1v1a2 2 0 0 0 2 2h6a2 2 0 0 0 2-2v-1h1a2 2 0 0 0 2-2V7a2 2 0 0 0-2-2h-1V3a2 2 0 0 0-2-2H5zM4 3a1 1 0 0 1 1-1h6a1 1 0 0 1 1 1v2H4V3zm1 5a2 2 0 0 0-2 2v1H2a1 1 0 0 1-1-1V7a1 1 0 0 1 1-1h12a1 1 0 0 1 1 1v3a1 1 0 0 1-1 1h-1v-1a2 2 0 0 0-2-2H5zm7 2v3a1 1 0 0 1-1 1H5a1 1 0 0 1-1-1v-3a1 1 0 0 1 1-1h6a1 1 0 0 1 1 1z"/>
                        </svg>
                        Imprimir
                    </button>
                </div>

                <!-- Datos del Alumno y Fotografía (Requisito Obligatorio) -->
                <div class="row align-items-center mb-5">
                    <div class="col-md-3 text-center mb-3 mb-md-0">
                        <!-- El proyecto pide que la foto se llame como el DNI -->
                        <img src="${pageContext.request.contextPath}/avatar/${dni}.png" alt="Foto de ${nombre}" 
                             class="rounded shadow-sm" style="width: 120px; height: 150px; object-fit: cover; border: 3px solid var(--nol-mid);">
                    </div>
                    <div class="col-md-9">
                        <h4 class="text-white fw-bold mb-1">${nombre}</h4>
                        <p class="text-white-50 mb-2">DNI/NIF: <strong class="text-white">${dni}</strong></p>
                        <p class="text-white-50 small mb-0">
                            A petición del interesado, se expide el presente documento que certifica 
                            las calificaciones obtenidas en las asignaturas matriculadas hasta la fecha.
                        </p>
                    </div>
                </div>

                <!-- Tabla de Calificaciones -->
                <div class="table-responsive">
                    <table class="table table-borderless table-hover" style="color: white;">
                        <thead style="border-bottom: 2px solid var(--nol-mid);">
                            <tr>
                                <th class="text-white-50 pb-3">Asignatura</th>
                                <th class="text-center text-white-50 pb-3" style="width: 150px;">Calificación</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:if test="${not empty asignaturas}">
                                <c:forEach var="item" items="${asignaturas}">
                                    <tr style="border-bottom: 1px solid rgba(255,255,255,0.05);">
                                        <td class="py-3 text-white fw-semibold align-middle">
                                            ${item.asignatura}
                                        </td>
                                        <td class="py-3 text-center align-middle">
                                            <span class="badge" style="background-color: rgba(45, 125, 210, 0.2); color: #8ab4f8; font-size: 1rem; padding: 0.5rem 1rem; border: 1px solid rgba(45, 125, 210, 0.4);">
                                                ${item.nota}
                                            </span>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:if>
                            <c:if test="${empty asignaturas}">
                                <tr>
                                    <td colspan="2" class="text-center py-4 text-white-50">
                                        No constan calificaciones en el expediente.
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>

                <!-- Pie de validación del documento -->
                <div class="mt-5 pt-3 text-end text-white-50" style="border-top: 1px solid rgba(255,255,255,0.1);">
                    <p class="mb-0 small">Documento generado automáticamente por Notas OnLine.</p>
                </div>

            </div>
        </div>
    </div>
</div>

<!-- Script para meterlo en el layout maestro automáticamente (como en el listado) -->
<script>
    document.addEventListener("DOMContentLoaded", function() {
        var layoutMain = document.querySelector("main.flex-grow-1") || document.querySelector("body > .container");
        var miContenido = document.getElementById("contenido-certificado");
        if (layoutMain && miContenido && layoutMain !== miContenido.parentNode) {
            layoutMain.appendChild(miContenido);
        }
    });
</script>