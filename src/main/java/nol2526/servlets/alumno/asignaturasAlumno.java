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
import java.util.Arrays;
import java.util.HashMap;

public class asignaturasAlumno extends BaseServlet {

	
	// Definimos la lista estática con los nombres exactos de los archivos que hay en /nol2526/avatar

    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Verificamos que sea un alumno mediante seguridad programática
        if (!isAlumno(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Acceso denegado");
            return;
        }
        // Llamamos al metodo de BaseServlet para que lea el XML y haga el POST. Esto garantiza
        // que la varaiable key se genere y se guarde 
        
        autenticarEnCentroEducativo(request);
        
        // 2. Obtenemos el DNI y la llave de sesión usando nuestro BaseServlet
        String dni = getRemoteUser(request);
        String key = getKey(request);
        CentroEducativoService service = getService(request);
        
        
        // 3. Petición a CentroEducativo usando JERSEY
        // La URL debe incluir el key en el query string independientemente del método [5]
        List<Map<String,String>> listaAsignaturas = service.getAsignaturasAlumno(key, dni);
        Map<Asignatura, String> res = new HashMap<Asignatura, String>();
        for(Map<String, String> asig : listaAsignaturas ) {
        	Asignatura acr = service.getAsignatura(key, asig.get("asignatura"));
        	res.put(acr, asig.get("nota"));
        }
        Alumno alu = service.getAlumno(key, dni);
        String nombre = alu.getNombre() + " " + alu.getApellidos(); 
        
        // 4. Si la lista de fotos reales no contiene la foto de este alumno, usamos la de por defecto
        
        String archivoFoto = dni + ".png";
        if (!FOTOS_DISPONIBLES.contains(archivoFoto)) {
            archivoFoto = "default.png";
        }
        
        String textoRelleno = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aenean commodo ligula eget dolor...";
        
        // 5. Enviar los datos a la Vista
        request.setAttribute("loremIpsum", textoRelleno);
        request.setAttribute("asignaturas", res);
        request.setAttribute("nombre", nombre);
        getSession(request).setAttribute("nombre", nombre);
        request.setAttribute("fotoUsuario", archivoFoto); // Guardamos el nombre de la foto en la mochila
        request.getRequestDispatcher("/WEB-INF/jsp/alu/lista-asignaturas.jsp").forward(request, response);
           
        
    }
}