package nol2526.servlets.alumno;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import nol2526.model.Alumno;
import nol2526.services.CentroEducativoService;
import nol2526.servlets.BaseServlet;

import java.io.IOException;
import java.util.List;
import java.util.Map;

/**
 * Servlet implementation class certificadoServlet
 */

public class certificadoServlet extends BaseServlet {
	private static final long serialVersionUID = 1L;


	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String key = getKey(request);
		String dni = getRemoteUser(request);
		CentroEducativoService service = getService(request);
		
		Alumno alu = service.getAlumno(key, dni);
		
		List<Map<String, String>> asigs = service.getAsignaturasAlumno(key, dni);
		String nombre = alu.getNombre() + " " + alu.getApellidos();
		String archivoFoto = dni + ".png";
		
        if (!FOTOS_DISPONIBLES.contains(archivoFoto)) {
            archivoFoto = "default.png";
        }
		
		
		request.setAttribute("nombre", nombre);
		request.setAttribute("dni", dni);
		request.setAttribute("asignaturas", asigs);
		request.setAttribute("foto", archivoFoto);
		request.getRequestDispatcher("/WEB-INF/jsp/alu/certificadoAlumno.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
