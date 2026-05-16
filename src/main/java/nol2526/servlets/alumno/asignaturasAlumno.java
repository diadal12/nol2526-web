package nol2526.servlets.alumno;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.ws.rs.client.Client;
import jakarta.ws.rs.client.ClientBuilder;
import jakarta.ws.rs.client.WebTarget;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;

import nol2526.model.Alumno;
import nol2526.model.Asignatura;
import nol2526.services.CentroEducativoService;
import nol2526.servlets.BaseServlet;

import java.io.IOException;
import java.lang.reflect.Type;
import java.util.List;
import java.util.Map;
import java.util.ArrayList;

public class asignaturasAlumno extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Verificamos que sea un alumno mediante seguridad programática
        if (!isAlumno(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Acceso denegado");
            return;
        }

        // 2. Obtenemos el DNI y la llave de sesión usando nuestro BaseServlet
        String dni = getRemoteUser(request);
        String key = getKey(request);
        CentroEducativoService service = getService(request);
        
        
        // 3. Petición a CentroEducativo usando JERSEY
        // La URL debe incluir el key en el query string independientemente del método [5]
        List<Map<String,String>> listaAsignaturas = service.getAsignaturasAlumno(key, dni);
        
        Alumno alu = service.getAlumno(key, dni);
        String nombre = alu.getNombre() + " " + alu.getApellidos(); 
        
        // 5. Enviar los datos a la Vista
        request.setAttribute("asignaturas", listaAsignaturas);
        request.setAttribute("nombre", nombre);
        request.getRequestDispatcher("/WEB-INF/jsp/alu/lista-asignaturas.jsp").forward(request, response);
           
        
    }
}