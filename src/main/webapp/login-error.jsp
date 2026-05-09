<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Acceso denegado — Notas OnLine</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        /* ── Variables (idénticas a login.jsp) ── */
        :root {
            --nol-dark:    #0f1923;
            --nol-mid:     #1a2a3a;
            --nol-accent:  #2d7dd2;
            --nol-accent2: #1a5fa0;
            --nol-light:   #e8f0f8;
            --nol-muted:   #6b8099;
            --nol-error:   #c0392b;
        }

        html, body { height: 100%; margin: 0; }
        body {
            font-family: 'Georgia', 'Times New Roman', serif;
            display: flex;
            min-height: 100vh;
            background: var(--nol-dark);
        }

        /* Columna izquierda: marca (idéntica a login.jsp) */
        .brand-panel {
            flex: 0 0 42%;
            background: var(--nol-mid);
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 3rem 3.5rem;
            border-right: 1px solid rgba(45,125,210,0.25);
            position: relative;
            overflow: hidden;
        }
        .brand-panel::before {
            content: '';
            position: absolute;
            top: -80px; left: -80px;
            width: 320px; height: 320px;
            border-radius: 50%;
            border: 1px solid rgba(45,125,210,0.12);
        }
        .brand-panel::after {
            content: '';
            position: absolute;
            bottom: -60px; right: -60px;
            width: 240px; height: 240px;
            border-radius: 50%;
            border: 1px solid rgba(45,125,210,0.08);
        }
        .brand-logo {
            font-size: 3.2rem;
            font-weight: 700;
            letter-spacing: -0.02em;
            color: #ffffff;
            line-height: 1;
            margin-bottom: 0.4rem;
        }
        .brand-logo span { color: var(--nol-accent); }
        .brand-tagline {
            font-size: 0.95rem;
            color: var(--nol-muted);
            font-style: italic;
            margin-bottom: 2.5rem;
            font-family: 'Georgia', serif;
        }
        .brand-divider {
            width: 36px;
            height: 2px;
            background: var(--nol-accent);
            margin-bottom: 2rem;
        }
        .brand-desc {
            font-size: 0.85rem;
            color: rgba(255,255,255,0.45);
            line-height: 1.7;
            font-family: 'Helvetica Neue', sans-serif;
            max-width: 280px;
        }
        .brand-group {
            margin-top: auto;
            padding-top: 2rem;
            border-top: 1px solid rgba(255,255,255,0.06);
        }
        .brand-group p {
            font-size: 0.75rem;
            color: rgba(255,255,255,0.25);
            margin: 0;
            font-family: 'Helvetica Neue', sans-serif;
            letter-spacing: 0.03em;
        }

        /* Columna derecha */
        .form-panel {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
            background: var(--nol-dark);
        }
        .form-box {
            width: 100%;
            max-width: 380px;
        }

        /* Icono de error */
        .error-icon {
            width: 52px;
            height: 52px;
            border-radius: 50%;
            background: rgba(192,57,43,0.12);
            border: 1px solid rgba(192,57,43,0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 1.5rem;
        }
        .error-icon svg {
            width: 24px;
            height: 24px;
            stroke: #e88;
            fill: none;
            stroke-width: 2;
            stroke-linecap: round;
            stroke-linejoin: round;
        }

        .form-title {
            font-size: 1.5rem;
            font-weight: 400;
            color: #ffffff;
            margin-bottom: 0.3rem;
            font-family: 'Georgia', serif;
        }
        .form-subtitle {
            font-size: 0.82rem;
            color: var(--nol-muted);
            margin-bottom: 2rem;
            font-family: 'Helvetica Neue', sans-serif;
            line-height: 1.5;
        }

        /* Caja de error */
        .alert-error {
            background: rgba(192,57,43,0.12);
            border: 1px solid rgba(192,57,43,0.3);
            border-radius: 6px;
            padding: 0.8rem 1rem;
            font-size: 0.82rem;
            color: #e88;
            margin-bottom: 1.8rem;
            font-family: 'Helvetica Neue', sans-serif;
            line-height: 1.5;
        }

        /* Botón de reintentar */
        .btn-login {
            width: 100%;
            padding: 0.75rem;
            background: var(--nol-accent);
            border: none;
            border-radius: 6px;
            color: #ffffff;
            font-size: 0.85rem;
            letter-spacing: 0.06em;
            text-transform: uppercase;
            cursor: pointer;
            transition: background 0.18s;
            font-family: 'Helvetica Neue', sans-serif;
            text-decoration: none;
            display: block;
            text-align: center;
        }
        .btn-login:hover {
            background: var(--nol-accent2);
            color: #ffffff;
        }

        /* Enlace volver */
        .back-link {
            display: block;
            text-align: center;
            margin-top: 1.4rem;
            font-size: 0.8rem;
            color: var(--nol-muted);
            text-decoration: none;
            font-family: 'Helvetica Neue', sans-serif;
            transition: color 0.15s;
        }
        .back-link:hover { color: rgba(255,255,255,0.6); }

        /* Responsive */
        @media (max-width: 640px) {
            body { flex-direction: column; }
            .brand-panel {
                flex: none;
                padding: 2rem;
                border-right: none;
                border-bottom: 1px solid rgba(45,125,210,0.2);
            }
            .brand-logo { font-size: 2.2rem; }
            .brand-group { display: none; }
        }
    </style>
</head>
<body>

    <div class="brand-panel">
        <div class="brand-logo">Notas<span>.</span>OnLine</div>
        <p class="brand-tagline">Sistema de gestión de calificaciones</p>
        <div class="brand-divider"></div>
        <p class="brand-desc">
            Plataforma centralizada para la consulta y gestión
            de calificaciones del alumnado y profesorado.
        </p>
        <div class="brand-group">
            <p>Desarrollo Web 2025/2026</p>
            <p>Grupo G · </p>
        </div>
    </div>

    <div class="form-panel">
        <div class="form-box">

            <div class="error-icon">
                <svg viewBox="0 0 24 24">
                    <circle cx="12" cy="12" r="10"/>
                    <line x1="12" y1="8" x2="12" y2="12"/>
                    <line x1="12" y1="16" x2="12.01" y2="16"/>
                </svg>
            </div>

            <h1 class="form-title">Acceso denegado</h1>
            <p class="form-subtitle">
                Las credenciales introducidas no son correctas
                o no tienes permiso para acceder a esta aplicación.
            </p>

            <div class="alert-error">
                Verifica tu DNI y contraseña e inténtalo de nuevo.
                Si el problema persiste, contacta con el administrador.
            </div>

            <a href="${pageContext.request.contextPath}/login.jsp"
               class="btn-login">
                Volver a intentarlo
            </a>

            <a href="${pageContext.request.contextPath}/"
               class="back-link">
                ← Volver a la página de inicio
            </a>

        </div>
    </div>

</body>
</html>
