package nol2526.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import nol2526.services.CentroEducativoService;

import java.io.IOException;

/**
 * Servlet implementation class BaseServlet
 */
@WebServlet("/BaseServlet")
public abstract class BaseServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public BaseServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

    protected HttpSession getSession(HttpServletRequest req) {
    	return req.getSession();
    }
	
    protected String getRemoteUser(HttpServletRequest req) {
    	return req.getRemoteUser();
    }

    protected boolean isAlumno(HttpServletRequest req) {
    	return req.isUserInRole("rolalu");
    }
    
    protected boolean isProfesor(HttpServletRequest req) {
    	return req.isUserInRole("rolpro");
    }
    
    protected String getKey(HttpServletRequest req) {
    	
    	HttpSession session = req.getSession();
    	String key = (String) session.getAttribute("key");
    	
    	if(key == null) {
    		String dni = req.getRemoteUser();
    		
    		String password = "123";
    		
    		CentroEducativoService service = new CentroEducativoService();
    		key = service.login(dni, password);
    		session.setAttribute("key", key);
    	}
    	
    	return key;
    }
}
