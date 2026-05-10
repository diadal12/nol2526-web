package nol2526.services;


import com.google.gson.Gson;

import jakarta.ws.rs.client.Client;
import jakarta.ws.rs.client.ClientBuilder;
import jakarta.ws.rs.client.Entity;
import jakarta.ws.rs.client.WebTarget;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import nol2526.dto.Usuario;

public class CentroEducativoService {

	private static final String BASE_URL = "http://localhost:9090/CentroEducativo";
	private static Gson gson = new Gson();
	
	public String login(String dni, String password) {
		Client client = ClientBuilder.newClient();
		
		WebTarget target = client.target(BASE_URL).path("/login");
		
		Usuario body = new Usuario(dni,password);
		String jsonBody = gson.toJson(body);
		
		Response response = target.request(MediaType.TEXT_PLAIN).post(Entity.entity(jsonBody, MediaType.APPLICATION_JSON));
		
		if(response.getStatus() != 200) {
			client.close();
			throw new RuntimeException("Error en login CentroEducativo. HTTP " + response.getStatus());
		}
		
		String key = response.readEntity(String.class);
		client.close();
		
		return key;
	}
}
