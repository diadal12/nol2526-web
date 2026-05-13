package nol2526.services;


import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.List;

import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.ws.rs.client.Client;
import jakarta.ws.rs.client.ClientBuilder;
import jakarta.ws.rs.client.Entity;
import jakarta.ws.rs.client.WebTarget;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import nol2526.dto.Usuario;
import nol2526.model.Asignatura;
public class CentroEducativoService {

	private static final String BASE_URL = "http://localhost:9090/CentroEducativo";
	private static Gson gson = new Gson();
	
	
	private String cookieSession;
	
	public String login(String dni, String password) {
		Client client = ClientBuilder.newClient();
		
		//concatena la dir base con la dir final
		WebTarget target = client.target(BASE_URL).path("/login");
		
		Usuario body = new Usuario(dni,password);
		// la API solo acepta JSON
		String jsonBody = gson.toJson(body);
		
		// envia mediante post el cuerpo usando JSON con MediaType.APPLICATION_SON) y avisa que espera recibir
		// un texto plano
		Response response = target.request(MediaType.TEXT_PLAIN).post(Entity.entity(jsonBody, MediaType.APPLICATION_JSON));
		
		if(response.getStatus() != 200) {
			client.close();
			throw new RuntimeException("Error en login CentroEducativo. HTTP " + response.getStatus());
		}
		
		this.cookieSession = response.getHeaderString("Set-Cookie");
		String key = response.readEntity(String.class);
		client.close();
		return key;
	}
	
	public List<Asignatura> getAsignaturasAlumno(String key, String dni){
        Client client = ClientBuilder.newClient();
        WebTarget target = client.target(BASE_URL).path("/alumnos/"+dni+"/asignaturas").queryParam("key", key);
        
        // Hacemos un GET solicitando application/json [6]
        Response apiResponse = target.request(MediaType.APPLICATION_JSON).header("Cookie", cookieSession).get();
        
		if (apiResponse.getStatus() != 200) {
		    String error = apiResponse.readEntity(String.class);
		    System.out.println("ERROR API: " + error);
		    client.close();
		    throw new RuntimeException("Error en API CentroEducativo");
		}

         
            // Extraemos el JSON devuelto en formato de texto
            String jsonResult = apiResponse.readEntity(String.class);

            // Como recibimos una lista de asignaturas, usamos TypeToken de Gson
            Type listType = new TypeToken<List<Asignatura>>(){}.getType();
            List<Asignatura> listaAsignaturas = gson.fromJson(jsonResult, listType);

        
        // Cerramos el cliente Jersey por limpieza
        client.close();
        return listaAsignaturas;
	}
	
	public String getCookie() {
		return cookieSession;
	}
	public void setCookie(String cookie) {
		this.cookieSession = cookie;
	}
	
	
	
	
}
