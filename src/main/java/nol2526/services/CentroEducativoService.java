package nol2526.services;


import java.lang.reflect.Type;
import java.net.CookieManager;
import java.net.CookiePolicy;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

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
	private Client client;
	
	public CentroEducativoService() {

		CookieManager cookieManager = new CookieManager();
		cookieManager.setCookiePolicy(CookiePolicy.ACCEPT_ALL);

		client = ClientBuilder.newBuilder()
            .register(new org.glassfish.jersey.client.ClientConfig())
            .build();

		java.net.CookieHandler.setDefault(cookieManager);


	}
	
	public String login(String dni, String password) {
		
		
		//concatena la dir base con la dir final
		WebTarget target = client.target(BASE_URL).path("/login");
		
		Usuario body = new Usuario(dni,password);
		// la API solo acepta JSON
		String jsonBody = gson.toJson(body);
		
		// envia mediante post el cuerpo usando JSON con MediaType.APPLICATION_SON) y avisa que espera recibir
		// un texto plano
		Response response = target.request(MediaType.TEXT_PLAIN).post(Entity.entity(jsonBody, MediaType.APPLICATION_JSON));
		
		if(response.getStatus() != 200) {
			throw new RuntimeException("Error en login CentroEducativo. HTTP " + response.getStatus());
		}
		
		String key = response.readEntity(String.class);
		return key;
	}
	
	public List<Map<String,String>> getAsignaturasAlumno(String key, String dni){
		
        WebTarget target = client.target(BASE_URL).path("/alumnos/"+dni+"/asignaturas").queryParam("key", key);
        
        // Hacemos un GET solicitando application/json [6]
        Response apiResponse = target.request(MediaType.APPLICATION_JSON).get();
        
		if (apiResponse.getStatus() != 200) {
		    String error = apiResponse.readEntity(String.class);
		    System.out.println("ERROR API: " + error);
		    throw new RuntimeException("Error en API CentroEducativo");
		}

         
            // Extraemos el JSON devuelto en formato de texto
            String jsonResult = apiResponse.readEntity(String.class);
            System.out.println(jsonResult);
            // Como recibimos una lista de asignaturas, usamos TypeToken de Gson
            Type listType = new TypeToken<List<Map<String,String>>>(){}.getType();
            List<Map<String, String>> listaAsignaturasConNotas= new Gson().fromJson(jsonResult, listType);
           // List<Asignatura> listaAsignaturas = gson.fromJson(jsonResult, listType);
            

            //Map<String, String> resultado = new Gson().fromJson(jsonResult, new TypeToken<Map<String, String>>(){}.getType());


        
        // Cerramos el cliente Jersey por limpieza
        return listaAsignaturasConNotas;
	}
	
	public Asignatura getAsignatura(String key, String acr) {
		
		WebTarget target = client.target(BASE_URL).path("/asignaturas/"+acr).queryParam("key", key);
        
        // Hacemos un GET solicitando application/json [6]
        Response apiResponse = target.request(MediaType.APPLICATION_JSON).get();
        
		if (apiResponse.getStatus() != 200) {
		    String error = apiResponse.readEntity(String.class);
		    System.out.println("ERROR API: " + error);
		    throw new RuntimeException("Error en API CentroEducativo");
		}

         
            // Extraemos el JSON devuelto en formato de texto
            String jsonResult = apiResponse.readEntity(String.class);
            System.out.println(jsonResult);
            // Como recibimos una lista de asignaturas, usamos TypeToken de Gson
            Type listType = new TypeToken<Asignatura>(){}.getType();
            Asignatura asig = new Gson().fromJson(jsonResult, listType);
 

            return asig;
	}
	
	public void close() {
		client.close();
	}
	
	
	
	
}
