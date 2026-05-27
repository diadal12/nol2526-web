package nol2526.servlets.profesor;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import nol2526.model.Alumno;
import nol2526.services.CentroEducativoService;
import nol2526.servlets.BaseServlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ListaAlumnosProfesorServlet extends BaseServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isProfesor(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Acceso denegado");
            return;
        }

        String key = getKey(request);
        String dniProfesor = getRemoteUser(request);
        String acr = request.getParameter("acr");

        if (acr == null || acr.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Falta el acrónimo de la asignatura");
            return;
        }

        CentroEducativoService service = getService(request);

        // Seguridad: Comprobar que el profesor imparte esta asignatura
        List<String> asigsProfesor = service.getAsignaturasProfesor(key, dniProfesor);
        if(!asigsProfesor.contains(acr)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Acceso denegado: No impartes esta asignatura");
            return;
        }

        // Obtener lista de alumnos de la asignatura
        List<Map<String,String>> alumnosAsignatura = service.getAlumnosAsignatura(key, acr);
        List<Map<String, Object>> listaAlumnos = new ArrayList<>();

        for (Map<String, String> asigAlumno : alumnosAsignatura) {
            String dniAlumno = asigAlumno.get("alumno");
            String nota = asigAlumno.get("nota");
            Alumno alu = service.getAlumno(key, dniAlumno);
            
            String archivoFoto = dniAlumno + ".png";
            if (!FOTOS_DISPONIBLES.contains(archivoFoto)) {
                archivoFoto = "default.png";
            }

            Map<String, Object> alumnoData = new HashMap<>();
            alumnoData.put("dni", dniAlumno);
            alumnoData.put("nombre", alu.getNombre() + " " + alu.getApellidos());
            alumnoData.put("nota", (nota != null && !nota.trim().isEmpty()) ? nota : "Sin calificar");
            alumnoData.put("foto", archivoFoto);
            
            listaAlumnos.add(alumnoData);
        }

        String textoRelleno = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aenean commodo ligula eget dolor...";
        request.setAttribute("loremIpsum", textoRelleno);
        request.setAttribute("alumnos", listaAlumnos);
        request.setAttribute("acr", acr);

        request.getRequestDispatcher("/WEB-INF/jsp/prof/intermedia-alumnos.jsp").forward(request, response);
    }
}