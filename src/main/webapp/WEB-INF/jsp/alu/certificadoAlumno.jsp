<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Certificado Académico</title>

    <style>
        body {
            font-family: "Times New Roman", serif;
            margin: 50px;
            color: #000;
        }

        .documento {
            border: 2px solid black;
            padding: 40px;
        }

        .header {
            text-align: center;
            margin-bottom: 30px;
        }

        .header h1 {
            font-size: 22px;
            margin: 0;
        }

        .header h2 {
            font-size: 18px;
            margin: 5px 0 0;
        }

        .alumno {
            display: flex;
            align-items: center;
            margin-bottom: 30px;
        }

        .foto {
            width: 120px;
            height: 150px;
            border: 1px solid black;
            object-fit: cover;
        }

        .datos {
            margin-left: 30px;
        }

        .datos p {
            margin: 6px 0;
        }

        .texto {
            text-align: justify;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        table, th, td {
            border: 1px solid black;
        }

        th {
            background: #f0f0f0;
        }

        th, td {
            padding: 8px;
            text-align: center;
        }

        .media {
            margin-top: 20px;
            text-align: right;
            font-weight: bold;
        }

        .firma {
            margin-top: 60px;
            text-align: right;
        }

        .no-print {
            margin-top: 20px;
        }

        @media print {
            .no-print {
                display: none;
            }
            body {
                margin: 0;
            }
        }
    </style>
</head>

<body>

<div class="documento">

    <!-- CABECERA -->
    <div class="header">
        <h1>INSTITUCIÓN ACADÉMICA</h1>
        <h2>Certificado Oficial de Calificaciones</h2>
    </div>

    <!-- DATOS ALUMNO -->
    <div class="alumno">

        <!-- FOTO -->
        <img src="${pageContext.request.contextPath}/avatar/${foto}" class="foto" />

        <!-- DATOS -->
        <div class="datos">
            <p><strong>Nombre:</strong> ${nombre}</p>
            <p><strong>DNI:</strong> ${dni}</p>
        </div>

    </div>

    <!-- TEXTO FORMAL -->
    <div class="texto">
        Se certifica que el alumno indicado ha cursado los estudios correspondientes,
        obteniendo las calificaciones que se detallan a continuación, según consta en los registros oficiales.
    </div>

    <!-- TABLA -->
    <table>
    <thead>
        <tr>
            <th>Acrónimo</th>
            <th>Nota</th>
            <th>Resultado</th>
        </tr>
    </thead>

    <tbody>
        <c:forEach var="a" items="${asignaturas}">
            <tr>

                <!-- ACRÓNIMO -->
                <td>${a["asignatura"]}</td>

                <!-- NOTA -->
                <td>
                    <c:choose>
                        <c:when test="${empty a['nota']}">
                            —
                        </c:when>
                        <c:otherwise>
                            <fmt:formatNumber value="${a['nota']}" maxFractionDigits="1"/>
                        </c:otherwise>
                    </c:choose>
                </td>

                <!-- RESULTADO -->
                <td>
                    <c:choose>
                        <c:when test="${empty a['nota']}">
                            Pendiente
                        </c:when>
                        <c:when test="${a['nota'] +0.0 >= 5}">
                            Aprobado
                        </c:when>
                        <c:otherwise>
                            Suspenso
                        </c:otherwise>
                    </c:choose>
                </td>

            </tr>
        </c:forEach>
    </tbody>
</table>

    <!-- MEDIA -->
    <div class="media">
        Nota media:
        <c:choose>
            <c:when test="${contador > 0}">
                <fmt:formatNumber value="${suma / contador}" maxFractionDigits="2"/>
            </c:when>
            <c:otherwise>
                —
            </c:otherwise>
        </c:choose>
    </div>

    <!-- FECHA -->
    <jsp:useBean id="now" class="java.util.Date" />

	<div class="media">
	    Fecha:
	    <fmt:formatDate value="${now}" pattern="dd/MM/yyyy"/>
	</div>

    <!-- FIRMA -->
    <div class="firma">
        ____________________________<br>
        Firma y sello oficial
    </div>

</div>

<!-- BOTÓN -->
<div class="no-print">
    <button onclick="window.print()">Imprimir certificado</button>
</div>

</body>
</html>