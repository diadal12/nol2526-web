<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bienvenid@ — Notas OnLine</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
    :root {
        --nol-dark:    #0f1923;
        --nol-mid:     #1a2a3a;
        --nol-accent:  #2d7dd2;
        --nol-accent2: #1a5fa0;
        --nol-light:   #e8f0f8;
        --nol-muted:   #6b8099;
    }

    .bienvenida-wrap {
        text-align: center;
        padding: 3rem 1.5rem;
        font-family: 'Georgia', 'Times New Roman', serif;
        color: #ffffff;
    }

    .bienvenida-wrap h1 {
        font-size: 2.2rem;
        font-weight: 700;
        color: var(--nol-accent);
        margin-bottom: 0.5rem;
    }

    .bienvenida-wrap .lead {
        font-size: 0.95rem;
        color: var(--nol-muted);
        font-family: 'Helvetica Neue', sans-serif;
        font-style: italic;
    }

    .bienvenida-divider {
        width: 36px;
        height: 2px;
        background: var(--nol-accent);
        margin: 1.6rem auto;
    }

    .nol-card {
        background: var(--nol-mid);
        border: 1px solid rgba(45,125,210,0.18);
        border-radius: 10px;
        padding: 2rem 1.75rem;
        height: 100%;
        transition: border-color 0.2s, transform 0.2s;
    }
    .nol-card:hover {
        border-color: rgba(45,125,210,0.5);
        transform: translateY(-3px);
    }

    .nol-card h5 {
        font-size: 1rem;
        font-weight: 600;
        color: #ffffff;
        font-family: 'Helvetica Neue', sans-serif;
        margin-bottom: 0.4rem;
    }

    .nol-card p {
        font-size: 0.8rem;
        color: var(--nol-muted);
        font-family: 'Helvetica Neue', sans-serif;
        line-height: 1.55;
    }

    .btn-nol-primary {
        display: block;
        width: 100%;
        padding: 0.65rem;
        background: var(--nol-accent);
        border: none;
        border-radius: 6px;
        color: #ffffff;
        font-size: 0.78rem;
        letter-spacing: 0.06em;
        text-transform: uppercase;
        text-align: center;
        text-decoration: none;
        font-family: 'Helvetica Neue', sans-serif;
        transition: background 0.18s;
    }
    .btn-nol-primary:hover { background: var(--nol-accent2); color: #fff; }

    .btn-nol-outline {
        display: block;
        width: 100%;
        padding: 0.65rem;
        background: transparent;
        border: 1px solid rgba(255,255,255,0.15);
        border-radius: 6px;
        color: rgba(255,255,255,0.65);
        font-size: 0.78rem;
        letter-spacing: 0.06em;
        text-transform: uppercase;
        text-align: center;
        text-decoration: none;
        font-family: 'Helvetica Neue', sans-serif;
        transition: all 0.18s;
    }
    .btn-nol-outline:hover {
        border-color: rgba(45,125,210,0.5);
        color: #fff;
    }
</style>

<div class="bienvenida-wrap">
    <h1 class="display-4 fw-bold">Bienvenid@ a Notas OnLine</h1>
    <p class="lead">La plataforma oficial para la consulta y gestión de calificaciones académicas.</p>

    <div class="bienvenida-divider"></div>

    <div class="row g-4 justify-content-center mt-2">
        <div class="col-md-5">
            <div class="nol-card">
                <h5>Portal del Alumno</h5>
                <p class="small">Accede para ver tu expediente y descargar certificados.</p>
                <a href="${pageContext.request.contextPath}/alumno/asignaturas" class="btn-nol-primary">
                    Consultar mis notas
                </a>
            </div>
        </div>

        <div class="col-md-5">
            <div class="nol-card">
                <h5>Portal Docente</h5>
                <p class="small">Gestión de actas, introducción de notas y listado de alumnos.</p>
                <a href="${pageContext.request.contextPath}/profesor/asignaturas" class="btn-nol-outline">
                    Gestionar mis grupos
                </a>
            </div>
        </div>
    </div>
</div>