package nol2526.servlets.profesor;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import nol2526.model.Alumno;
import nol2526.services.CentroEducativoService;
import nol2526.servlets.BaseServlet;
import com.google.gson.Gson;
import java.io.File;
import java.nio.file.Files;
import java.util.Base64;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ProfesorAlumnosAjaxServlet extends BaseServlet {
    private static final long serialVersionUID = 1L;
    private static Gson gson = new Gson();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isProfesor(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Acceso denegado");
            return;
        }

        String key = getKey(request);
        String dniProfesor = getRemoteUser(request);
        String acr = request.getParameter("acr");
        CentroEducativoService service = getService(request);
        
        // SEGURIDAD: Comprobar que el profesor imparte la asignatura
        boolean imparte = false;
        List<Map<String,String>> asigsProfesor = service.getAsignaturasProfesor(key, dniProfesor);
        for(Map<String,String> a : asigsProfesor) {
            if(a.get("asignatura").equals(acr)) { imparte = true; break; }
        }
        if(!imparte) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Acceso denegado");
            return;
        }

        List<Map<String,String>> alumnos = service.getAlumnosAsignatura(key, acr);
        List<Map<String,Object>> resultado = new ArrayList<>();

        for(Map<String,String> a : alumnos) {
            String dni = a.get("alumno");
            Alumno alu = service.getAlumno(key, dni);
            Map<String,Object> item = new HashMap<>();
            item.put("dni", dni);
            item.put("nombre", alu.getNombre() + " " + alu.getApellidos());
            item.put("nota", a.get("nota")); // Puede ser null
            
            String archivoFoto = dni + ".png";
            if (!FOTOS_DISPONIBLES.contains(archivoFoto)) {
                archivoFoto = "default.png";
            }
            item.put("foto", archivoFoto);
            
            // Leer archivo desde la carpeta del proyecto y convertirlo a Base64
            String base64Image = "";
            String realPath = getServletContext().getRealPath("/avatar/" + archivoFoto);
            if (realPath != null) {
                File imgFile = new File(realPath);
                if (imgFile.exists()) {
                    byte[] fileContent = Files.readAllBytes(imgFile.toPath());
                    base64Image = "data:image/png;base64," + Base64.getEncoder().encodeToString(fileContent);
                }
            }
            item.put("foto", base64Image);
            resultado.add(item);
        }

        response.setContentType("application/json;charset=UTF-8");
        response.getWriter().write(gson.toJson(resultado));
    }
}