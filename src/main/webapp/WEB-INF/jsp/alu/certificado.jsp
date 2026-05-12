<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>
        Certificado Oficial - ${requestScope.alumno.nombre}
    </title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>

        :root {
            --nol-dark: #0f1923;
            --nol-mid: #1a2a3a;
            --nol-accent: #2d7dd2;
            --nol-accent2: #1a5fa0;
            --nol-light: #e8f0f8;
            --nol-muted: #8ca0b3;
        }

        body {
            background: var(--nol-dark);
            color: white;
            font-family: "Helvetica Neue", sans-serif;
        }

        .certificate-wrapper {
            max-width: 980px;
            margin: 3rem auto;
        }

        .certificate-card {
            background: var(--nol-mid);
            border-radius: 18px;
            overflow: hidden;
            border: 1px solid rgba(255,255,255,0.06);
            box-shadow: 0 10px 30px rgba(0,0,0,0.25);
        }

        .certificate-header {
            background: linear-gradient(
                135deg,
                var(--nol-accent),
                var(--nol-accent2)
            );

            padding: 2rem;
        }

        .certificate-title {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: .25rem;
        }

        .certificate-subtitle {
            color: rgba(255,255,255,0.8);
            margin-bottom: 0;
        }

        .certificate-body {
            padding: 2rem;
        }

        .student-photo {
            width: 110px;
            height: 130px;
            object-fit: cover;
            border-radius: 12px;
            border: 3px solid rgba(255,255,255,0.25);
            background: white;
        }

        .info-card {
            background: rgba(255,255,255,0.03);
            border: 1px solid rgba(255,255,255,0.06);
            border-radius: 12px;
            padding: 1.25rem;
            height: 100%;
        }

        .info-label {
            font-size: .78rem;
            text-transform: uppercase;
            letter-spacing: .08em;
            color: var(--nol-muted);
            margin-bottom: .3rem;
        }

        .info-value {
            font-size: 1rem;
            font-weight: 600;
            color: white;
        }

        .table-custom {
            margin-top: 2rem;
            border-radius: 12px;
            overflow: hidden;
            border: 1px solid rgba(255,255,255,0.08);
        }

        .table-custom thead {
            background: rgba(45,125,210,0.18);
        }

        .table-custom thead th {
            color: white;
            border: none;
            text-transform: uppercase;
            font-size: .82rem;
            letter-spacing: .05em;
            padding: 1rem;
        }

        .table-custom tbody td {
            background: transparent;
            color: var(--nol-light);
            border-color: rgba(255,255,255,0.06);
            padding: 1rem;
            vertical-align: middle;
        }

        .table-custom tbody tr:hover td {
            background: rgba(255,255,255,0.03);
        }

        .badge-grade {
            padding: .55rem .85rem;
            border-radius: 999px;
            font-weight: 700;
            min-width: 72px;
            display: inline-block;
        }

        .grade-pass {
            background: rgba(25,135,84,0.15);
            color: #75d7a4;
        }

        .grade-fail {
            background: rgba(220,53,69,0.15);
            color: #ff8d9b;
        }

        .btn-nol-primary {
            background: var(--nol-accent);
            border: none;
            border-radius: 8px;
            color: white;
            padding: .75rem 1.25rem;
        }

        .btn-nol-primary:hover {
            background: var(--nol-accent2);
            color: white;
        }

        .btn-nol-outline {
            background: transparent;
            border: 1px solid rgba(255,255,255,0.15);
            color: rgba(255,255,255,0.8);
            border-radius: 8px;
            padding: .75rem 1.25rem;
        }

        .btn-nol-outline:hover {
            border-color: rgba(45,125,210,0.5);
            color: white;
        }

        @media print {

            body {
                background: white;
                color: black;
            }

            .certificate-card {
                box-shadow: none;
                border: none;
            }

            .no-print {
                display: none !important;
            }

            .table-custom tbody td,
            .info-value,
            .certificate-subtitle {
                color: black !important;
            }
        }

    </style>
</head>

<body>

<div class="container certificate-wrapper">

    <div class="certificate-card">

        <!-- CABECERA ORIGINAL ESTILIZADA -->
        <div class="certificate-header">

            <div class="d-flex flex-column flex-md-row
                        justify-content-between
                        align-items-center
                        gap-4">

                <div>

                    <h1 class="certificate-title">
                        Certificado de Calificaciones
                    </h1>

                    <p class="certificate-subtitle">
                        Documento oficial del expediente académico del alumno.
                    </p>

                </div>

                <img
                        src="data:image/png;base64,${requestScope.fotoBase64}"
                        alt="Foto Alumno"
                        class="student-photo shadow-sm">

            </div>

        </div>

        <!-- CONTENIDO -->
        <div class="certificate-body">

            <!-- INFO -->
            <div class="row g-3">

                <div class="col-md-4">

                    <div class="info-card">

                        <div class="info-label">
                            Alumno/a
                        </div>

                        <div class="info-value">
                            ${requestScope.alumno.apellidos},
                            ${requestScope.alumno.nombre}
                        </div>

                    </div>

                </div>

                <div class="col-md-4">

                    <div class="info-card">

                        <div class="info-label">
                            DNI
                        </div>

                        <div class="info-value">
                            ${sessionScope.dni}
                        </div>

                    </div>

                </div>

                <div class="col-md-4">

                    <div class="info-card">

                        <div class="info-label">
                            Fecha de emisión
                        </div>

                        <div class="info-value">
                            <%= new java.util.Date() %>
                        </div>

                    </div>

                </div>

            </div>

            <!-- TABLA -->
            <div class="table-responsive table-custom">

                <table class="table align-middle mb-0">

                    <thead>

                    <tr>

                        <th>
                            Asignatura
                        </th>

                        <th class="text-center">
                            Créditos
                        </th>

                        <th class="text-center">
                            Nota Final
                        </th>

                    </tr>

                    </thead>

                    <tbody>

                    <c:forEach var="entry"
                               items="${requestScope.notasMap}">

                        <tr>

                            <td class="fw-semibold">
                                ${entry.key}
                            </td>

                            <td class="text-center">
                                ${entry.value.creditos}
                            </td>

                            <td class="text-center">

                                <span class="badge-grade
                                    ${entry.value.nota >= 5
                                        ? 'grade-pass'
                                        : 'grade-fail'}">

                                    ${entry.value.nota}

                                </span>

                            </td>

                        </tr>

                    </c:forEach>

                    </tbody>

                </table>

            </div>

            <!-- BOTONES -->
            <div class="d-flex justify-content-end
                        gap-2
                        mt-4
                        no-print">

                <button
                        class="btn btn-nol-outline"
                        onclick="window.history.back()">

                    <i class="bi bi-arrow-left"></i>

                    Volver

                </button>

                <button
                        class="btn btn-nol-primary"
                        onclick="window.print()">

                    <i class="bi bi-printer"></i>

                    Imprimir certificado

                </button>

            </div>

        </div>

    </div>

</div>

</body>
</html>