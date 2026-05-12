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
import nol2526.model.Asignatura;
import nol2526.servlets.BaseServlet;

import java.io.IOException;
import java.lang.reflect.Type;
import java.util.List;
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

        // 2. Obtenemos el DNI y la llave de sesión usando vuestro BaseServlet
        String dni = getRemoteUser(request);
        String key = getKey(request);

        // 3. Petición a CentroEducativo usando JERSEY
        // La URL debe incluir el key en el query string independientemente del método [5]
        Client client = ClientBuilder.newClient();
        String urlDestino = "http://localhost:9090/CentroEducativo/alumnos/" + dni + "/asignaturas";
        
        WebTarget target = client.target(urlDestino).queryParam("key", key);
        
        // Hacemos un GET solicitando application/json [6]
        Response apiResponse = target.request(MediaType.APPLICATION_JSON).get();

        // Si la respuesta es exitosa (código 200)
        if (apiResponse.getStatus() == 200) {
            
            // Extraemos el JSON devuelto en formato de texto
            String jsonResult = apiResponse.readEntity(String.class);

            // 4. Transformar JSON a Java usando GSON
            Gson gson = new Gson();
            // Como recibimos una lista de asignaturas, usamos TypeToken de Gson
            Type listType = new TypeToken<ArrayList<Asignatura>>(){}.getType();
            List<Asignatura> listaAsignaturas = gson.fromJson(jsonResult, listType);

            // 5. Enviar los datos a la Vista
            request.setAttribute("asignaturas", listaAsignaturas);
            request.getRequestDispatcher("/alumno/listaAsignaturas.jsp").forward(request, response);
            
        } else {
            // Manejo de errores si la API falla
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error al conectar con la base de datos");
        }
        
        // Cerramos el cliente Jersey por limpieza
        client.close();
    }
}