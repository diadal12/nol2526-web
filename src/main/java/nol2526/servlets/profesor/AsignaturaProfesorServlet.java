package nol2526.servlets.profesor;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import nol2526.model.Asignatura;
import nol2526.services.CentroEducativoService;
import nol2526.servlets.BaseServlet;
import java.io.IOException;
import java.util.List;
import java.util.Map;

public class AsignaturaProfesorServlet extends BaseServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isProfesor(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Acceso denegado");
            return;
        }
        String key = getKey(request);
        String acr = request.getParameter("asig");
        String dni = getRemoteUser(request);
        CentroEducativoService service = getService(request);

        // SEGURIDAD: Comprobar que el profesor imparte la asignatura solicitada
        boolean imparte = false;
        List<Map<String,String>> asigsProfesor = service.getAsignaturasProfesor(key, dni);
        for(Map<String,String> a : asigsProfesor) {
            if(a.get("asignatura").equals(acr)) { imparte = true; break; }
        }
        if(!imparte) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Acceso denegado: No impartes esta asignatura");
            return;
        }

        Asignatura asig = service.getAsignatura(key, acr);
        request.setAttribute("asignatura", asig);
        request.getRequestDispatcher("/WEB-INF/jsp/pro/detalle-asignatura-pro.jsp").forward(request, response);
    }
}