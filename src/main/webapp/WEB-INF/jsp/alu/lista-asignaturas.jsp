<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%-- Importamos las clases necesarias --%>
<%@ page import="java.util.List" %>
<%@ page import="nol2526.model.Asignatura" %>

<%
    // Recuperamos la lista del request y hacemos el casting
    List<Asignatura> asignaturas = (List<Asignatura>) request.getAttribute("asignaturas");
    // Recuperamos el rol (asegúrate de que el servlet o baseServlet lo envíe)
    String rolActual = (String) request.getAttribute("rolActual");
%>

<div class="mb-4">
    <h2 class="fw-bold">Mis Asignaturas</h2>
    <p class="text-muted">Selecciona una asignatura para gestionar o consultar detalles.</p>
</div>

<div class="list-group shadow-sm">
    <% 
    if (asignaturas != null) { 
        for (Asignatura a : asignaturas) { 
    %>
        <div class="list-group-item list-group-item-action d-flex justify-content-between align-items-center p-3">
            
            <div class="d-flex align-items-center">
                <div class="icon-box bg-primary-subtle text-primary rounded p-2 me-3">
                    <i class="bi bi-book"></i>
                </div>
                
                <% if ("alu".equals(rolActual)) { %>
                    <a href="detalle?asig=<%= a.getAcronimo() %>" class="text-decoration-none fw-semibold text-dark fs-5">
                        <%= a.getNombre() %>
                    </a>
                <% } else { %>
                    <a href="alumnos?asig=<%= a.getAcronimo() %>" class="text-decoration-none fw-semibold text-dark fs-5">
                        <%= a.getNombre() %>
                    </a>
                <% } %>
            </div>

            <div class="text-end">
                <span class="badge bg-secondary rounded-pill">
                    <%= a.getCreditos() %> ECTS
                </span>
                <small class="d-block text-muted mt-1" style="font-size: 0.7rem;"><%= a.getAcronimo() %></small>
            </div>

        </div>
    <% 
        } 
    } 
    %>
</div>

<%-- Lógica para mostrar el mensaje de "vacío" --%>
<% if (asignaturas == null || asignaturas.isEmpty()) { %>
    <div class="alert alert-info">
        No tienes asignaturas registradas en este momento.
    </div>
<% } %>