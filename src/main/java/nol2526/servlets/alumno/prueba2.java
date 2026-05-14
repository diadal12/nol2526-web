package nol2526.servlets.alumno;

import jakarta.servlet.ServletException;
import nol2526.model.Asignatura;
import nol2526.services.CentroEducativoService;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;

import com.google.gson.Gson;

import nol2526.servlets.*;
/**
 * Servlet implementation class prueba2
 */
public class prueba2 extends BaseServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public prueba2() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String key= getKey(request);
		CentroEducativoService service = getService(request);
		
		//Map<String,String> asigs = service.getAsignaturasAlumno(key, getRemoteUser(request));
		List<Map<String, String>> asigs = service.getAsignaturasAlumno(key, getRemoteUser(request));

		Gson gson = new Gson();
		response.getWriter().append(gson.toJson(asigs));
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
