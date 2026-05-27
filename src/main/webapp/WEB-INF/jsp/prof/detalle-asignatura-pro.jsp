<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<jsp:include page="/WEB-INF/views/header.jsp" />

<style>
    /* Ajustes específicos de la vista interactiva */
    .grading-panel { max-width: 600px; margin: 3rem auto; text-align: center; }
    .student-nav { display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem; }
    .grade-input {
        font-size: 3rem; text-align: center; background: transparent; 
        border: none; border-bottom: 2px solid var(--nol-accent); 
        color: white; width: 150px; outline: none; transition: border-color 0.3s;
    }
    .grade-input:focus { border-color: var(--nol-light); }
    .toast-save {
        opacity: 0; transition: opacity 0.3s; color: #4caf87;
        font-family: 'Helvetica Neue', sans-serif; font-size: 0.85rem; margin-top: 10px;
    }
</style>

<div class="container py-4">
    <nav aria-label="breadcrumb" class="mb-4">
      <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/profesor/asignaturas">Mis Asignaturas</a></li>
        <li class="breadcrumb-item"><a href="javascript:history.back()">${asignatura.nombre} (${asignatura.acronimo})</a></li>
        <li class="breadcrumb-item active" id="bc-alu-nombre" aria-current="page">Cargando...</li>
      </ol>
    </nav>

    <div class="grading-panel nol-card">
        <h2 class="nol-page-title mb-4">Gestión de Calificaciones</h2>
        
        <!-- Estado de carga -->
        <div id="loading" class="text-center my-4">
            <div class="spinner-border text-primary" role="status"></div>
            <p class="mt-2 nol-lead">Cargando estudiantes...</p>
        </div>
        
        <div id="no-students" style="display:none;" class="alert-error">
            No hay estudiantes matriculados en esta asignatura.
        </div>

        <!-- Interfaz Principal (Oculta hasta cargar AJAX) -->
        <div id="student-container" style="display:none;">
            <div class="student-nav">
                <button id="btn-prev" class="btn-nol-outline">🡄 Anterior</button>
                <div class="text-center">
                    <img id="alu-foto" src="" alt="Foto Alumno" class="rounded-circle shadow-sm mb-3" style="width: 120px; height: 120px; object-fit: cover; border: 3px solid var(--nol-accent);">
                    <h4 id="alu-nombre" style="color:white; font-family:'Georgia'; margin:0;"></h4>
                    <span id="alu-dni" class="badge-nol mt-2"></span>
                </div>
                <button id="btn-next" class="btn-nol-outline">Siguiente 🡆</button>
            </div>

            <div class="mt-5">
                <div class="nol-card-label">CALIFICACIÓN</div>
                <input type="number" step="0.1" min="0" max="10" id="alu-nota" class="grade-input" placeholder="-" />
                <div id="toast-save" class="toast-save">✓ Nota guardada en el servidor</div>
            </div>
            
            <p class="mt-4 text-white" style="font-size: 0.75rem;">
                * Puedes usar las flechas <kbd>&larr;</kbd> <kbd>&rarr;</kbd> de tu teclado para navegar.
            </p>
        </div>
    </div>
</div>

<script>
document.addEventListener("DOMContentLoaded", () => {
    const acr = "${asignatura.acronimo}";
    let alumnos = [];
    let currentIndex = -1;

    const uiNombre = document.getElementById("alu-nombre");
    const uiDni = document.getElementById("alu-dni");
    const uiNota = document.getElementById("alu-nota");
    const uiFoto = document.getElementById("alu-foto");
    const btnPrev = document.getElementById("btn-prev");
    const btnNext = document.getElementById("btn-next");
    const toast = document.getElementById("toast-save");

    // 1. Petición AJAX para obtener el listado (JSON Vector)
    fetch("${pageContext.request.contextPath}/profesor/alumnosAjax?acr=" + acr)
        .then(res => res.json())
        .then(data => {
            alumnos = data;
            document.getElementById("loading").style.display = 'none';
            
            if(alumnos.length > 0) {
                document.getElementById("student-container").style.display = 'block';
                
                // Extraemos el parámetro index de la URL actual
                const urlParams = new URLSearchParams(window.location.search);
                let startIndex = parseInt(urlParams.get("index"));
                if (isNaN(startIndex) || startIndex < 0 || startIndex >= alumnos.length) {
                    startIndex = 0;
                }
                mostrarAlumno(startIndex);
            } else {
                document.getElementById("no-students").style.display = 'block';
            }
        });

    function mostrarAlumno(idx) {
        if(idx < 0 || idx >= alumnos.length) return;
        currentIndex = idx;
        const alu = alumnos[idx];

        uiNombre.textContent = alu.nombre;
        uiDni.textContent = alu.dni;
        uiNota.value = alu.nota ? alu.nota : "";
        uiFoto.src = alu.foto;

        // Actualizar el breadcrumb con el nombre del alumno actual
        document.getElementById("bc-alu-nombre").textContent = alu.nombre;

        btnPrev.disabled = (idx === 0);
        btnNext.disabled = (idx === alumnos.length - 1);
    }

    // 2. Navegación fluida (Teclado y Ratón)
    btnPrev.addEventListener("click", () => mostrarAlumno(currentIndex - 1));
    btnNext.addEventListener("click", () => mostrarAlumno(currentIndex + 1));

    document.addEventListener("keydown", (e) => {
        if(alumnos.length === 0 || document.activeElement === uiNota) return; 
        if(e.key === "ArrowLeft") mostrarAlumno(currentIndex - 1);
        else if(e.key === "ArrowRight") mostrarAlumno(currentIndex + 1);
    });

    // 3. Evento on-change para enviar los datos modificados al Servidor
    uiNota.addEventListener("change", () => {
        const val = uiNota.value;
        if(val === "") return; // Opcional: Impedir guardar en blanco
        
        const alu = alumnos[currentIndex];
        const bodyData = new URLSearchParams({ acr: acr, dni: alu.dni, nota: val });

        fetch("${pageContext.request.contextPath}/profesor/calificarAjax", {
            method: "POST", headers: { "Content-Type": "application/x-www-form-urlencoded" }, body: bodyData
        }).then(res => { if(res.ok) { alu.nota = val; toast.style.opacity = 1; setTimeout(() => toast.style.opacity = 0, 2000); }});
    });
});
</script>

<jsp:include page="/WEB-INF/views/footer.jsp" />