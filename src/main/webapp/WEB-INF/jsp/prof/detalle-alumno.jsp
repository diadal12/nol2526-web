<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<nav aria-label="breadcrumb">
  <ol class="breadcrumb">
    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/">Inicio</a></li>
    <li class="breadcrumb-item active">Perfil del Alumno</li>
  </ol>
</nav>

<!-- Contenedor principal: se rellena por AJAX -->
<div id="ficha-alumno">
  <div class="text-center py-5 text-muted">
    <div class="spinner-border text-primary" role="status"></div>
    <p class="mt-3 nol-lead">Cargando ficha del alumno…</p>
  </div>
</div>

<!-- Toast de feedback -->
<div class="position-fixed bottom-0 end-0 p-3" style="z-index: 9999">
  <div id="toastFeedback" class="toast align-items-center border-0" role="alert" aria-live="assertive" aria-atomic="true">
    <div class="d-flex">
      <div class="toast-body" id="toastMensaje"></div>
      <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
    </div>
  </div>
</div>

<!-- Template de la ficha (oculto, se clona por JS) -->
<template id="tpl-ficha">
  <div class="nol-card">
    <div class="row align-items-center">

      <!-- Foto del alumno -->
      <div class="col-md-3 text-center mb-3 mb-md-0">
        <img id="alumno-foto"
             src=""
             alt="Foto del alumno"
             class="student-photo mb-3 shadow-sm">
      </div>

      <!-- Datos del alumno -->
      <div class="col-md-9">
        <h2 class="nol-page-title mb-1" id="alumno-nombre"></h2>
        <p class="nol-page-meta mb-3">
          <i class="bi bi-card-text"></i> DNI: <strong id="alumno-dni" class="text-white"></strong>
        </p>

        <!-- Asignaturas matriculadas -->
        <div class="mb-4">
          <h6 class="text-uppercase nol-value-accent fw-bold small mb-2" style="letter-spacing: 0.05em;">Asignaturas Matriculadas</h6>
          <div class="d-flex flex-wrap gap-2" id="alumno-asignaturas"></div>
        </div>

        <!-- Nota actual + formulario de edición -->
        <div class="nol-info-card">
          <div class="nol-info-card-header">
            <h5><i class="bi bi-pencil-square"></i> Nota de la asignatura</h5>
          </div>
          <div class="nol-info-card-body">
            <div class="row g-2 align-items-end">
              <div class="col-sm-4">
                <label class="field-label mb-1">Nota actual</label>
                <div class="input-group">
                  <input type="number"
                         id="input-nota"
                         class="nol-input mb-0"
                         min="0" max="10" step="0.1"
                         placeholder="Sin nota">
                  <span class="input-group-text bg-dark border-secondary text-white">/10</span>
                </div>
                <div class="form-text nol-page-meta mt-1" id="nota-original-texto"></div>
              </div>

              <div class="col-sm-auto">
                <button id="btn-guardar-nota"
                        class="btn-nol-primary"
                        type="button">
                  <i class="bi bi-floppy"></i> Guardar nota
                </button>
              </div>

              <div class="col-sm-auto">
                <button id="btn-cancelar-nota"
                        class="btn-nol-outline"
                        type="button">
                  Cancelar
                </button>
              </div>
            </div>

            <!-- Spinner guardado -->
            <div id="spinner-guardando" class="mt-2 d-none">
              <span class="spinner-border spinner-border-sm text-primary me-1"></span>
              <span class="nol-page-meta">Guardando…</span>
            </div>
          </div>
        </div>

      </div><!-- /col-md-9 -->
    </div><!-- /row -->
  </div><!-- /card -->
</template>

<script>
(function () {
  "use strict";

  /* ── Parámetros que vienen del JSP padre (asignatura + alumno seleccionados) ── */
  const ctxPath    = "${pageContext.request.contextPath}";
  const idAlumno   = "${param.idAlumno}";      // p.ej. pasado como ?idAlumno=5
  const idAsignatura = "${param.idAsignatura}"; // p.ej. pasado como ?idAsignatura=3

  /* ── Estado local ── */
  let notaOriginal = null;

  /* ── Referencia al contenedor principal ── */
  const contenedor = document.getElementById("ficha-alumno");

  /* ════════════════════════════════════════
     1. CARGA INICIAL  (GET /profesor/alumno)
     ════════════════════════════════════════ */
  function cargarFicha() {
    const url = `${ctxPath}/profesor/alumno?idAlumno=${idAlumno}&idAsignatura=${idAsignatura}`;

    fetch(url, {
      method: "GET",
      headers: { "Accept": "application/json" }
    })
    .then(res => {
      if (!res.ok) throw new Error(`HTTP ${res.status}`);
      return res.json();
    })
    .then(data => renderFicha(data))
    .catch(err => mostrarError("No se pudo cargar la ficha del alumno.", err));
  }

  /* ════════════════════════════════════════
     2. RENDER DE LA FICHA
     ════════════════════════════════════════ */
  function renderFicha(alumno) {
    // Clonar template
    const tpl  = document.getElementById("tpl-ficha");
    const nodo = tpl.content.cloneNode(true);

    // Foto
    const foto = nodo.getElementById("alumno-foto");
    foto.src = `${ctxPath}/avatar/${alumno.fotoUsuario}`;
    foto.alt = `Foto de ${alumno.nombre}`;

    // Nombre y DNI
    nodo.getElementById("alumno-nombre").textContent =
      `${alumno.apellidos}, ${alumno.nombre}`;
    nodo.getElementById("alumno-dni").textContent = alumno.dni;

    // Badges de asignaturas modificados para usar .badge-nol
    const badgesDiv = nodo.getElementById("alumno-asignaturas");
    (alumno.asignaturas || []).forEach(a => {
      const span = document.createElement("span");
      span.className = "badge-nol";
      span.textContent = a;
      badgesDiv.appendChild(span);
    });

    // Nota
    notaOriginal = alumno.nota;
    const inputNota = nodo.getElementById("input-nota");
    if (alumno.nota !== null && alumno.nota !== undefined) {
      inputNota.value = alumno.nota;
    }
    
    // Cambios dinámicos de color para el texto de la nota guardada según los estilos del CSS
    const notaTextoEl = nodo.getElementById("nota-original-texto");
    if (alumno.nota !== null && alumno.nota !== undefined) {
      notaTextoEl.textContent = `Nota guardada: ${alumno.nota}`;
      // Aplica verde si aprueba (>=5) o rojo si suspende (<5) usando tus clases semánticas
      notaTextoEl.className = "form-text mt-1 fw-bold " + (alumno.nota >= 5 ? "nol-value-success" : "nol-value-danger");
    } else {
      notaTextoEl.textContent = "Sin nota registrada";
      notaTextoEl.className = "form-text nol-value-muted mt-1";
    }

    // Reemplazar contenedor
    contenedor.innerHTML = "";
    contenedor.appendChild(nodo);

    // Eventos del formulario (ahora que el DOM existe)
    iniciarEventosNota();
  }

  /* ════════════════════════════════════════
     3. EVENTOS: GUARDAR / CANCELAR NOTA
     ════════════════════════════════════════ */
  function iniciarEventosNota() {
    const btnGuardar  = document.getElementById("btn-guardar-nota");
    const btnCancelar = document.getElementById("btn-cancelar-nota");
    const inputNota   = document.getElementById("input-nota");

    btnGuardar.addEventListener("click", () => guardarNota());
    btnCancelar.addEventListener("click", () => cancelarEdicion());

    // Marcar campo como modificado usando estilos nativos o sutiles bordes
    inputNota.addEventListener("input", () => {
      if (parseFloat(inputNota.value) !== notaOriginal) {
        inputNota.style.borderColor = "#2d7dd2"; // var(--nol-accent)
      } else {
        inputNota.style.borderColor = "";
      }
    });
  }

  /* ════════════════════════════════════════
     4. GUARDAR NOTA  (POST /profesor/alumno)
     ════════════════════════════════════════ */
  function guardarNota() {
    const inputNota = document.getElementById("input-nota");
    const nota = parseFloat(inputNota.value);

    // Validación cliente
    if (isNaN(nota) || nota < 0 || nota > 10) {
      mostrarToast("La nota debe estar entre 0 y 10.", "bg-danger");
      inputNota.focus();
      return;
    }

    // UI: bloquear y mostrar spinner
    const btnGuardar = document.getElementById("btn-guardar-nota");
    const spinner    = document.getElementById("spinner-guardando");
    btnGuardar.disabled = true;
    spinner.classList.remove("d-none");

    const body = new URLSearchParams({
      idAlumno,
      idAsignatura,
      nota
    });

    fetch(`${ctxPath}/profesor/alumno`, {
      method: "POST",
      headers: {
        "Content-Type": "application/x-www-form-urlencoded",
        "Accept"       : "application/json"
      },
      body
    })
    .then(res => {
      if (!res.ok) throw new Error(`HTTP ${res.status}`);
      return res.json();
    })
    .then(data => {
      // Actualizar estado local
      notaOriginal = nota;
      const notaTextoEl = document.getElementById("nota-original-texto");
      notaTextoEl.textContent = `Nota guardada: ${nota}`;
      notaTextoEl.className = "form-text mt-1 fw-bold " + (nota >= 5 ? "nol-value-success" : "nol-value-danger");
      
      inputNota.style.borderColor = "";
      mostrarToast(data.mensaje || "Nota guardada correctamente.", "bg-success");
    })
    .catch(err => {
      mostrarToast("Error al guardar la nota. Inténtalo de nuevo.", "bg-danger");
      console.error(err);
    })
    .finally(() => {
      btnGuardar.disabled = false;
      spinner.classList.add("d-none");
    });
  }

  /* ════════════════════════════════════════
     5. CANCELAR: restaurar nota original
     ════════════════════════════════════════ */
  function cancelarEdicion() {
    const inputNota = document.getElementById("input-nota");
    inputNota.value = notaOriginal !== null ? notaOriginal : "";
    inputNota.style.borderColor = "";
  }

  /* ════════════════════════════════════════
     6. UTILIDADES
     ════════════════════════════════════════ */
  function mostrarToast(mensaje, bgClass) {
    const toastEl  = document.getElementById("toastFeedback");
    const toastMsg = document.getElementById("toastMensaje");

    // Limpiar clases de color anteriores
    toastEl.classList.remove("bg-success", "bg-danger", "bg-warning", "text-white");
    toastEl.classList.add(bgClass, "text-white");
    toastMsg.textContent = mensaje;

    const toast = new bootstrap.Toast(toastEl, { delay: 3500 });
    toast.show();
  }

  // Modificado para usar la clase .alert-error de tu CSS en vez de la de Bootstrap estándar
  function mostrarError(mensaje, err) {
    console.error(err);
    contenedor.innerHTML = `
      <div class="alert-error d-flex align-items-center gap-2" role="alert">
        <div class="error-icon m-0" style="width:32px; height:32px;">
          <svg viewBox="0 0 24 24"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"></path><line x1="12" y1="9" x2="12" y2="13"></line><line x1="12" y1="17" x2="12.01" y2="17"></line></svg>
        </div>
        <span>${mensaje}</span>
      </div>`;
  }

  /* ── Arranque ── */
  if (!idAlumno || !idAsignatura) {
    mostrarError("Parámetros insuficientes: se requiere idAlumno e idAsignatura.", "");
  } else {
    cargarFicha();
  }

})();
</script>