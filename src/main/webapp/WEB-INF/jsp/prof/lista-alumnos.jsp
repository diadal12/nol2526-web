
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<jsp:include page="/WEB-INF/views/header.jsp" />

<div class="d-flex justify-content-between align-items-center mb-3 mt-2">
  <!-- BREADCRUMB: Mis Asignaturas / Asignatura / Alumno Actual -->
  <nav aria-label="breadcrumb">
    <ol class="breadcrumb mb-0 fs-5">
      <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/profesor/asignaturas" class="text-decoration-none text-muted">Mis Asignaturas</a></li>
      <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/profesor/alumnos?acr=${requestScope.asignatura.acronimo}" class="text-decoration-none text-muted">${requestScope.asignatura.nombre}</a></li>
      <li class="breadcrumb-item active text-white" id="breadcrumb-alumno" aria-current="page">Cargando...</li>
    </ol>
  </nav>
  
  <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-danger btn-sm">
    <i class="bi bi-box-arrow-right"></i> Cerrar sesión
  </a>
</div>

<div class="d-flex justify-content-between align-items-center mb-4">
  <div>
    <p class="text-muted small mb-0 mt-1">
      Nota media: <strong id="nota-media">—</strong>
      &nbsp;&middot;&nbsp;
      <span id="contador"></span>
    </p>
  </div>
  <span class="badge bg-dark fs-6">${requestScope.asignatura.acronimo}</span>
</div>

<div class="row justify-content-center">
  <div class="col-md-10">

    <div class="d-flex align-items-center gap-3">

      <!-- Botón Anterior -->
      <button id="btn-prev"
              class="btn btn-lg btn-outline-primary rounded-circle shadow-sm flex-shrink-0"
              style="width:52px;height:52px;" disabled aria-label="Alumno anterior">
        <i class="bi bi-chevron-left"></i>
      </button>

      <!-- Tarjeta Dinámica de Alumno -->
      <div id="alumno-card" class="flex-grow-1 card shadow border-0" style="min-height:260px;">
        <div class="card-body text-center py-5">
          <div class="spinner-border text-primary" role="status">
            <span class="visually-hidden">Cargando...</span>
          </div>
          <p class="text-muted mt-2">Cargando información del alumno...</p>
        </div>
      </div>

      <!-- Botón Siguiente -->
      <button id="btn-next"
              class="btn btn-lg btn-outline-primary rounded-circle shadow-sm flex-shrink-0"
              style="width:52px;height:52px;" disabled aria-label="Alumno siguiente">
        <i class="bi bi-chevron-right"></i>
      </button>

    </div>

    <!-- Barra de progreso -->
    <div class="mt-3">
      <div class="progress" style="height:3px;">
        <div id="progreso-bar" class="progress-bar bg-primary" style="width:0%;transition:width .3s ease;"></div>
      </div>
    </div>

  </div>
</div>

<!-- Configuración oculta para JS -->
<div id="config"
     data-asig="${requestScope.asignatura.acronimo}"
     data-index="${empty param.index ? '0' : param.index}"
     data-ctx="${pageContext.request.contextPath}"
     hidden></div>

<style>
  #alumno-card { transition: opacity .2s ease; }
  #alumno-card.cargando { opacity: .35; pointer-events: none; }
  .foto-alu { width:100px; height:100px; object-fit:cover; border-radius:50%; }
  .input-nota { max-width:110px; font-size:1.8rem; font-weight:700; text-align:center; }
  #nota-feedback { min-height:1.3em; font-size:.8rem; }
</style>

<script>
(function () {
  "use strict";

  const cfg  = document.getElementById("config");
  const ctx  = cfg.dataset.ctx;
  const asig = cfg.dataset.asig;

  // Usamos URLSearchParams para asegurar que agarramos el índice directamente de la URL
  const urlParams = new URLSearchParams(window.location.search);
  let urlIdx = parseInt(urlParams.get('index'), 10);
  let dataIdx = parseInt(cfg.dataset.index, 10);
  const initIndex = !isNaN(urlIdx) ? urlIdx : (!isNaN(dataIdx) ? dataIdx : 0);

  let alumnos = [];
  let indice  = initIndex;
  let timer   = null;

  /* ── Botones ── */
  document.getElementById("btn-prev").addEventListener("click", () => ir(indice - 1));
  document.getElementById("btn-next").addEventListener("click", () => ir(indice + 1));

  /* ── Carga inicial ── */
  fetch(ctx + "/profesor/alumnosAjax?asig=" + encodeURIComponent(asig))
    .then(function(r) {
      if (!r.ok) throw new Error("HTTP " + r.status);
      return r.json();
    })
    .then(function(data) {
      alumnos = data;
      if (alumnos.length === 0) { mostrarVacio(); return; }
      if (indice < 0 || indice >= alumnos.length) {
        indice = 0;
      }
      actualizarCabecera();
      render();
    })
    .catch(function(e) { mostrarError(e.message); });

  /* ── Navegación ── */
  function ir(nuevo) {
    if (nuevo < 0 || nuevo >= alumnos.length) return;
    indice = nuevo;
    render();
  }

  /* ── Render tarjeta ── */
  function render() {
    var a    = alumnos[indice];
    var nota = (a.nota !== undefined && a.nota !== "") ? a.nota : "";
    var foto = ctx + "/fotos/" + esc(a.dni) + ".png";
    var def  = ctx + "/fotos/default.png";

    // Actualizar nombre en el Breadcrumb
    document.getElementById("breadcrumb-alumno").textContent = esc(a.nombre) + " " + esc(a.apellidos);

    document.getElementById("alumno-card").classList.remove("cargando");
    document.getElementById("alumno-card").innerHTML =
      '<div class="card-body p-4">' +
        '<div class="row align-items-center g-4">' +

          /* Foto */
          '<div class="col-md-3 text-center">' +
            '<img src="' + foto + '" onerror="this.src=\'' + def + '\'" ' +
                 'alt="Foto de ' + esc(a.nombre) + '" class="foto-alu shadow-sm mb-2">' +
            '<p class="small text-muted mb-0">' + esc(a.dni) + '</p>' +
          '</div>' +

          /* Datos */
          '<div class="col-md-5">' +
            '<h5 class="fw-bold mb-1">' + esc(a.apellidos) + ', ' + esc(a.nombre) + '</h5>' +
            '<span class="badge bg-primary bg-opacity-10 text-primary">' + esc(asig) + '</span>' +
          '</div>' +

          /* Nota */
          '<div class="col-md-4 text-center">' +
            '<label for="input-nota" class="form-label text-muted small fw-semibold text-uppercase">' +
              'Calificación' +
            '</label>' +
            '<input id="input-nota" type="number" min="0" max="10" step="0.1" ' +
                   'value="' + esc(nota) + '" placeholder="—" ' +
                   'class="form-control input-nota mx-auto border-2" ' +
                   'aria-label="Calificación">' +
            '<div id="nota-feedback" class="mt-1 text-center"></div>' +
          '</div>' +

        '</div>' +
      '</div>' +
      '<div class="card-footer bg-transparent border-0 text-center text-muted small pb-3">' +
        'Alumno ' + (indice + 1) + ' de ' + alumnos.length +
      '</div>';

    /* Listener nota con debounce */
    var inp = document.getElementById("input-nota");
    inp.addEventListener("input", function() {
      clearTimeout(timer);
      timer = setTimeout(function() { guardar(inp.value); }, 700);
    });

    actualizarBotones();
    actualizarProgreso();
  }

  /* ── Guardar nota ── */
  function guardar(valor) {
    var fb  = document.getElementById("nota-feedback");
    var num = parseFloat(valor);
    if (isNaN(num) || num < 0 || num > 10) {
      fb.innerHTML = '<span class="text-danger">Valor fuera de rango (0–10)</span>';
      return;
    }
    fb.innerHTML = '<span class="text-muted">Guardando\u2026</span>';

    fetch(ctx + "/profesor/actualizaNota", {
      method : "POST",
      headers: { "Content-Type": "application/json" },
      body   : JSON.stringify({ asig: asig, dni: alumnos[indice].dni, nota: String(num) })
    })
      .then(function(r) { return r.json(); })
      .then(function(d) {
        if (d.ok) {
          alumnos[indice].nota = String(num);
          actualizarCabecera();
          fb.innerHTML = '<span class="text-success"><i class="bi bi-check-circle me-1"></i>Guardado</span>';
          setTimeout(function() { fb.innerHTML = ""; }, 2200);
        } else {
          fb.innerHTML = '<span class="text-danger">Error: ' + esc(d.error) + '</span>';
        }
      })
      .catch(function() {
        fb.innerHTML = '<span class="text-danger">Error de red</span>';
      });
  }

  /* ── Helpers UI ── */
  function actualizarCabecera() {
    var notas = alumnos.map(function(a) { return parseFloat(a.nota); }).filter(function(n) { return !isNaN(n); });
    var media = notas.length
      ? (notas.reduce(function(s, n) { return s + n; }, 0) / notas.length).toFixed(2)
      : "—";
    document.getElementById("nota-media").textContent = media;
    document.getElementById("contador").textContent =
      alumnos.length + " alumno" + (alumnos.length !== 1 ? "s" : "");
  }

  function actualizarBotones() {
    document.getElementById("btn-prev").disabled = (indice === 0);
    document.getElementById("btn-next").disabled = (indice === alumnos.length - 1);
  }

  function actualizarProgreso() {
    var pct = alumnos.length > 1 ? Math.round(indice / (alumnos.length - 1) * 100) : 100;
    document.getElementById("progreso-bar").style.width = pct + "%";
  }

  function mostrarVacio() {
    document.getElementById("alumno-card").innerHTML =
      '<div class="card-body text-center py-5">' +
        '<i class="bi bi-people fs-1 text-muted d-block mb-3"></i>' +
        '<p class="text-muted mb-0">No hay alumnos matriculados en esta asignatura.</p>' +
      '</div>';
  }

  function mostrarError(msg) {
    document.getElementById("alumno-card").innerHTML =
      '<div class="card-body text-center py-5">' +
        '<i class="bi bi-exclamation-triangle text-danger fs-1 d-block mb-3"></i>' +
        '<p class="text-danger mb-0">Error al cargar: ' + esc(msg) + '</p>' +
      '</div>';
  }

  function esc(s) {
    return String(s == null ? "" : s)
      .replace(/&/g, "&amp;").replace(/</g, "&lt;")
      .replace(/>/g, "&gt;").replace(/"/g, "&quot;");
  }

})();
</script>

<jsp:include page="/WEB-INF/views/footer.jsp" />
