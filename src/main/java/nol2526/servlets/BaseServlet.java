package nol2526.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import nol2526.services.CentroEducativoService;

import java.io.IOException;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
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
public abstract class BaseServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    /**
     * @see HttpServlet#HttpServlet()
     */
    protected static final List<String> FOTOS_DISPONIBLES = Arrays.asList(
            "06374291A.png", "11223344Y.png", "23456387R.png", 
            "33445566X.png", "99887766K.png", "10293756L.png", 
            "12345678W.png", "23456733H.png", "44556677W.png"
        );
	protected Map<String, String> users = new HashMap<>();
    public BaseServlet() {
        super();
        // TODO Auto-generated constructor stub
    
        
    // LLENAMOS EL DICCIONARIO QUE USAREMOS PARA LA AUTENTICACION CON INFORMACION
    // Esto es importante porque no debemos usar una contraseña empotrada como teniamos antes para las pruebas
    // (hablo de password = 123456, sino que deberemos acceder mediante un hash.
    
    
    // Alumnos por defecto en la BD (Password: 123456)
    users.put("12345678W", "123456"); // Pepe Garcia
    users.put("23456387R", "123456"); // Maria Fernandez
    users.put("34567891F", "123456"); // Miguel Hernandez
    users.put("93847525G", "123456"); // Laura Benitez
    users.put("37264096W", "123456"); // Minerva Alonso
    
    // Alumnos creados en el script repoblar.sh (Password: pas{++1})
    users.put("33445566X", "pas1"); // John
    users.put("11223344Y", "pas2"); // Sarah
    users.put("55667788Z", "pas3"); // Neo
    // Alumno sin asignaturas
    users.put("44556677W", "pas4"); 
    
    // Profesores por defecto en la BD (Password: 123456)
    users.put("23456733H", "123456"); // Ramón Garcia
    users.put("10293756L", "123456"); // Pedro Valderas
    users.put("06374291A", "123456"); // Manoli Albert
    users.put("65748923M", "123456"); // Joan Fons
    
    // Profesores creados en el script repoblar.sh (Password: pas{++1})
    users.put("99887766P", "pas1");
    users.put("88776655M", "pas2");
    users.put("77665544G", "pas3");
    // Profesor sin asignaturas
    users.put("99887766K", "pas4"); 
    
    
    // Cuenta de Administrador
    users.put("111111111", "654321"); 
    
    
    
    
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
    	CentroEducativoService service = (CentroEducativoService) session.getAttribute("service");
    	
    	if(service==null) {
    		service = new CentroEducativoService();
    		
    		session.setAttribute("service", service);
    	}
    	
    	if(key == null) {
    		// Obtenemos la identidad validada por Tomcat
    		String dni = req.getRemoteUser();
    		
    		// Retrieve password del vector de usuarios
    		
    		String password = users.get(dni);
    		// String password = "123456"; **Esta es la implementacion empotrada previa **
    		
    		// Si un user no esta en el diccionario nos ahorramos la excepcion
    		if(password==null) {
    			throw new RuntimeException("El usuario " + dni + " no está registrado en el vector de usuarios");
    		}
    		

    		key = service.login(dni, password);

    		
    		session.setAttribute("key", key);
    	}
    	
    	return key;
    }
    
    protected CentroEducativoService getService(HttpServletRequest req) {
    	
    	HttpSession session = req.getSession();
    	
        CentroEducativoService service = (CentroEducativoService) session.getAttribute("service");

        return service;

    }
}
