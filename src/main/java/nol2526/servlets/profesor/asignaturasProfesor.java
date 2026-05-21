package nol2526.servlets.profesor;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import nol2526.model.Asignatura;
import nol2526.services.CentroEducativoService;
import nol2526.servlets.BaseServlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Servlet implementation class asignaturasProfesor
 */
public class asignaturasProfesor extends BaseServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		if (!isProfesor(request)) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN, "Acceso denegado");
			return;
		}
		
		autenticarEnCentroEducativo(request);
		
		String dni = getRemoteUser(request);
		String key = getKey(request);
		CentroEducativoService service = getService(request);
		
		List<String> listaAsignaturas = service.getAsignaturasProfesor(key, dni);
		Map<Asignatura, Float> res = new LinkedHashMap<>();
		for(String acrStr : listaAsignaturas) {
			Asignatura asig = service.getAsignatura(key, acrStr);
			
			// Calculamos la nota media de la asignatura
			List<Map<String,String>> alumnos = service.getAlumnosAsignatura(key, acrStr);
			float suma = 0;
			int count = 0;
			for(Map<String,String> aluInfo : alumnos) {
				String notaStr = aluInfo.get("nota");
				if(notaStr != null && !notaStr.trim().isEmpty()) {
					suma += Float.parseFloat(notaStr);
					count++;
				}
			}
			float media = (count > 0) ? (suma / count) : 0.0f;
			res.put(asig, media);
		}
		
		request.setAttribute("asignaturas", res);
		request.getRequestDispatcher("/WEB-INF/jsp/prof/lista-asignaturas.jsp").forward(request, response);
	}
}
