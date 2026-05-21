package nol2526.servlets.profesor;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import nol2526.services.CentroEducativoService;
import nol2526.servlets.BaseServlet;
import java.io.IOException;
import java.util.List;
import java.util.Map;

public class ProfesorCalificarAjaxServlet extends BaseServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isProfesor(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Acceso denegado");
            return;
        }

        String key = getKey(request);
        String dniProfesor = getRemoteUser(request);
        String dni = request.getParameter("dni");
        String acr = request.getParameter("acr");

        CentroEducativoService service = getService(request);

        // SEGURIDAD: Comprobar que el profesor imparte la asignatura donde intenta calificar
        boolean imparte = false;
        List<Map<String,String>> asigsProfesor = service.getAsignaturasProfesor(key, dniProfesor);
        for(Map<String,String> a : asigsProfesor) {
            if(a.get("asignatura").equals(acr)) { imparte = true; break; }
        }
        if(!imparte) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Acceso denegado: No impartes esta asignatura");
            return;
        }

        try {
            float nota = Float.parseFloat(request.getParameter("nota"));
            service.actualizarNota(key, dni, acr, nota);
            response.setStatus(HttpServletResponse.SC_OK);
        } catch (Exception e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Error al actualizar la nota");
        }
    }
}