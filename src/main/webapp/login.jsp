<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Acceso — Notas OnLine</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        /* ── Variables ── */
        :root {
            --nol-dark:    #0f1923;
            --nol-mid:     #1a2a3a;
            --nol-accent:  #2d7dd2;
            --nol-accent2: #1a5fa0;
            --nol-light:   #e8f0f8;
            --nol-muted:   #6b8099;
            --nol-error:   #c0392b;
        }

        /* ── Layout de dos columnas ── */
        html, body { height: 100%; margin: 0; }
        body {
            font-family: 'Georgia', 'Times New Roman', serif;
            display: flex;
            min-height: 100vh;
            background: var(--nol-dark);
        }

        /* Columna izquierda: marca */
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

        /* Columna derecha: formulario */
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
        }

        /* Selector de rol */
        .role-selector {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 8px;
            margin-bottom: 1.6rem;
        }
        .role-btn {
            padding: 0.7rem;
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 8px;
            background: transparent;
            color: rgba(255,255,255,0.45);
            font-size: 0.8rem;
            cursor: pointer;
            transition: all 0.18s ease;
            font-family: 'Helvetica Neue', sans-serif;
            letter-spacing: 0.04em;
            text-transform: uppercase;
        }
        .role-btn:hover {
            border-color: rgba(45,125,210,0.4);
            color: rgba(255,255,255,0.7);
        }
        .role-btn.active {
            border-color: var(--nol-accent);
            background: rgba(45,125,210,0.12);
            color: #ffffff;
        }

        /* Campos del formulario */
        .field-label {
            font-size: 0.72rem;
            text-transform: uppercase;
            letter-spacing: 0.1em;
            color: var(--nol-muted);
            display: block;
            margin-bottom: 0.4rem;
            font-family: 'Helvetica Neue', sans-serif;
        }
        .nol-input {
            width: 100%;
            background: rgba(255,255,255,0.04);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 6px;
            padding: 0.65rem 0.85rem;
            color: #ffffff;
            font-size: 0.9rem;
            font-family: 'Courier New', monospace;
            transition: border-color 0.18s;
            outline: none;
            margin-bottom: 1.2rem;
        }
        .nol-input::placeholder { color: rgba(255,255,255,0.2); }
        .nol-input:focus {
            border-color: var(--nol-accent);
            background: rgba(45,125,210,0.06);
        }

        /* Botón de envío */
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
            margin-top: 0.4rem;
        }
        .btn-login:hover { background: var(--nol-accent2); }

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

        /* Mensaje de error (si viene de error) */
        .alert-error {
            background: rgba(192,57,43,0.12);
            border: 1px solid rgba(192,57,43,0.3);
            border-radius: 6px;
            padding: 0.7rem 0.9rem;
            font-size: 0.8rem;
            color: #e88;
            margin-bottom: 1.4rem;
            font-family: 'Helvetica Neue', sans-serif;
        }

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
            <p>Grupo DEW · Erick Mark · Diego Adsuara · Daniel Soben · Marcos Peralta · Helen Doval · Artur Kryvunets © 2026</p>
        </div>
    </div>

    <div class="form-panel">
        <div class="form-box">

            <h1 class="form-title">Acceder</h1>
            <p class="form-subtitle">Identifícate para continuar</p>

            <%-- Mostrar error si venimos de login-error --%>
            <%
                String loginError = request.getParameter("error");
                if ("true".equals(loginError)) {
            %>
            <div class="alert-error">
                Credenciales incorrectas. Verifica tu DNI y contraseña.
            </div>
            <% } %>

            <div class="role-selector">
                <button type="button" class="role-btn active" id="btn-alu"
                        onclick="selectRole('alu')">
                    Alumno/a
                </button>
                <button type="button" class="role-btn" id="btn-pro"
                        onclick="selectRole('pro')">
                    Profesor/a
                </button>
            </div>

            <%--
                CRÍTICO: action debe ser j_security_check (interceptado por Tomcat)
                Los campos DEBEN llamarse j_username y j_password
                El method DEBE ser POST
            --%>
            <form method="POST"
                  action="${pageContext.request.contextPath}/j_security_check">

                <label class="field-label" for="j_username">DNI</label>
                <input class="nol-input"
                       type="text"
                       id="j_username"
                       name="j_username"
                       placeholder="ej. 12345678W"
                       autocomplete="username"
                       required>

                <label class="field-label" for="j_password">Contraseña</label>
                <input class="nol-input"
                       type="password"
                       id="j_password"
                       name="j_password"
                       placeholder="••••••••"
                       autocomplete="current-password"
                       required>

                <input type="hidden" id="rol-destino" name="rolDestino" value="alu">

                <button type="submit" class="btn-login">Entrar</button>
            </form>

            <a href="${pageContext.request.contextPath}/" class="back-link">
                ← Volver a la página de inicio
            </a>
        </div>
    </div>

    <script>
        function selectRole(rol) {
            document.getElementById('btn-alu').classList.toggle('active', rol === 'alu');
            document.getElementById('btn-pro').classList.toggle('active', rol === 'pro');
            document.getElementById('rol-destino').value = rol;
        }
    </script>
</body>
</html>
