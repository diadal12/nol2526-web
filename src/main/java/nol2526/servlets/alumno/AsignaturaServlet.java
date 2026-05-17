package nol2526.servlets.alumno;

import jakarta.servlet.ServletException;

import nol2526.model.Asignatura;
import nol2526.services.CentroEducativoService;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;

import nol2526.servlets.*;
/**
 * Servlet implementation class AsignaturaServlet
 */

public class AsignaturaServlet extends BaseServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String key = getKey(request);
		String acr = request.getParameter("asig");
		String dni = getRemoteUser(request);
		CentroEducativoService service = getService(request);
		
		boolean estaMatriculado = false;
		
		List<Map<String,String>> asigsAlumno = service.getAsignaturasAlumno(key, dni);
		for(Map<String,String> asig : asigsAlumno) {
			if(asig.get("asignatura").equals(acr)) {
				estaMatriculado = true;
				String notaTexto = asig.get("nota");
				
				// Comprobamos si el texto de la nota no es nulo y no está vacío
				if (notaTexto != null && !notaTexto.trim().isEmpty()) {
				    // Si tiene nota, la convertimos a Float
				    request.setAttribute("nota", Float.parseFloat(notaTexto));
				} else {
				    // Si no tiene nota, mandamos un texto vacío o null para que el JSP no falle
				    request.setAttribute("nota", ""); 
				}
				break;
			}
		}
		
		if(!estaMatriculado) {
			throw new RuntimeException("Acceso denegado: No estás matricualdo en esta asignatura");
		}
		
		Asignatura asig = service.getAsignatura(key, acr);
		
		request.setAttribute("asignatura", asig);
		request.getRequestDispatcher("/WEB-INF/jsp/alu/detalle-asignatura-alu.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
