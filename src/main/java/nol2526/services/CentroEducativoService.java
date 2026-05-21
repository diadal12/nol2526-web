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
import nol2526.model.Alumno;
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
        
        // Hacemos un GET solicitando application/json
        Response apiResponse = target.request(MediaType.APPLICATION_JSON).get();
        
		if (apiResponse.getStatus() != 200) {
		    String error = apiResponse.readEntity(String.class);
		    System.out.println("ERROR API: " + error);
		    throw new RuntimeException("Error en API CentroEducativo");
		}

         
            // Extraemos el JSON devuelto en formato de texto
            String jsonResult = apiResponse.readEntity(String.class);
            System.out.println(jsonResult);
            
            // Usamos TypeToken de Gson para transformar el Json en un List<Map<String,String>>
            Type listType = new TypeToken<List<Map<String,String>>>(){}.getType();
            List<Map<String, String>> listaAsignaturasConNotas= new Gson().fromJson(jsonResult, listType);

        return listaAsignaturasConNotas;
	}
	
	public Asignatura getAsignatura(String key, String acr) {
		
		WebTarget target = client.target(BASE_URL).path("/asignaturas/"+acr).queryParam("key", key);
        
        // Hacemos un GET solicitando application/json
        Response apiResponse = target.request(MediaType.APPLICATION_JSON).get();
        
		if (apiResponse.getStatus() != 200) {
		    String error = apiResponse.readEntity(String.class);
		    System.out.println("ERROR API: " + error);
		    throw new RuntimeException("Error en API CentroEducativo");
		}

         
            // Extraemos el JSON devuelto en formato de texto
            String jsonResult = apiResponse.readEntity(String.class);
            System.out.println(jsonResult);
            
            // Usamos TypeToken de Gson para transformar el Json en una Asignatura
            Type listType = new TypeToken<Asignatura>(){}.getType();
            Asignatura asig = new Gson().fromJson(jsonResult, listType);
 

            return asig;
	}
	
	public Alumno getAlumno(String key, String dni) {
		
		WebTarget target = client.target(BASE_URL).path("/alumnos/"+dni).queryParam("key", key);
		
		// Hacemos un GET solicitando application/json
		Response apiResponse = target.request(MediaType.APPLICATION_JSON).get();
		
		if (apiResponse.getStatus() != 200) {
		    String error = apiResponse.readEntity(String.class);
		    System.out.println("ERROR API: " + error);
		    throw new RuntimeException("Error en API CentroEducativo");
		}
		
		// Extraemos el JSON devuelto en formato de texto
        String jsonResult = apiResponse.readEntity(String.class);
        System.out.println(jsonResult);
        
        // Usamos TypeToken de Gson para transformar el Json en un Alumno
        Type listType = new TypeToken<Alumno>(){}.getType();
        Alumno alu = new Gson().fromJson(jsonResult, listType);
        
        return alu;
	}
	
	public void close() {
		client.close();
	}
	
	
	
	
	public List<String> getAsignaturasProfesor(String key, String dni){
		WebTarget target = client.target(BASE_URL).path("/profesores/"+dni+"/asignaturas").queryParam("key", key);
		
		Response apiResponse = target.request(MediaType.APPLICATION_JSON).get();
		if (apiResponse.getStatus() != 200) {
			throw new RuntimeException("Error en API CentroEducativo (Asignaturas Profe)");
		}
		
		String jsonResult = apiResponse.readEntity(String.class);
		List<String> acronimos = new ArrayList<>();
		try {
			// Intentamos leerlo como lista de objetos y buscamos la clave correcta
			Type listMapType = new TypeToken<List<Map<String, Object>>>(){}.getType();
			List<Map<String, Object>> asigs = gson.fromJson(jsonResult, listMapType);
			for (Map<String, Object> map : asigs) {
				if (map.containsKey("acronimo")) acronimos.add(map.get("acronimo").toString());
				else if (map.containsKey("asignatura")) acronimos.add(map.get("asignatura").toString());
			}
		} catch (Exception e) {
			// Si falla, es porque la API ha devuelto directamente una lista de textos ["ISW", "SSW"]
			Type listStrType = new TypeToken<List<String>>(){}.getType();
			acronimos = gson.fromJson(jsonResult, listStrType);
		}
		return acronimos;
	}

	public List<Map<String,String>> getAlumnosAsignatura(String key, String acr){
		WebTarget target = client.target(BASE_URL).path("/asignaturas/"+acr+"/alumnos").queryParam("key", key);
		
		Response apiResponse = target.request(MediaType.APPLICATION_JSON).get();
		if (apiResponse.getStatus() != 200) {
			throw new RuntimeException("Error en API CentroEducativo (Alumnos Asignatura)");
		}
		
		String jsonResult = apiResponse.readEntity(String.class);
		Type listType = new TypeToken<List<Map<String,String>>>(){}.getType();
		return gson.fromJson(jsonResult, listType);
	}

	public void actualizarNota(String key, String dniAlumno, String acr, float nota) {
		WebTarget target = client.target(BASE_URL).path("/alumnos/"+dniAlumno+"/asignaturas/"+acr).queryParam("key", key);
		// Como vemos en repoblar.sh, el servidor espera la nota directamente (ej. '6.5')
		Response apiResponse = target.request().put(Entity.entity(String.valueOf(nota), MediaType.APPLICATION_JSON));
		if (apiResponse.getStatus() != 200 && apiResponse.getStatus() != 204) {
			throw new RuntimeException("Error al actualizar la nota HTTP " + apiResponse.getStatus());
		}
	}
}
