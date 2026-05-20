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

import java.io.File;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;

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
    
       cargarUsuariosDesdeTomcat();
    }
    
    public void init() throws ServletException {
    	super.init();
        // Se ejecuta una sola vez al cargar el servlet en Tomcat
    	cargarUsuariosDesdeTomcat();
    }
    
    private void cargarUsuariosDesdeTomcat() {
        try {
            // Obtenemos la ruta base de Tomcat actual (funciona en Eclipse y standalone)
            String catalinaBase = System.getProperty("catalina.base");
            File xmlFile = new File(catalinaBase, "conf/tomcat-users.xml");

            if (xmlFile.exists()) {
                DocumentBuilderFactory dbFactory = DocumentBuilderFactory.newInstance();
                DocumentBuilder dBuilder = dbFactory.newDocumentBuilder();
                Document doc = dBuilder.parse(xmlFile);
                doc.getDocumentElement().normalize();

                // Buscamos todas las etiquetas <user> del XML
                NodeList nList = doc.getElementsByTagName("user");

                // Recorremos los usuarios encontrados
                for (int i = 0; i < nList.getLength(); i++) {
                    Element element = (Element) nList.item(i);
                    
                    // Extraemos el dni (username) y la contraseña (password)
                    String username = element.getAttribute("username");
                    String password = element.getAttribute("password");

                    // Si son válidos, los metemos en tu HashMap 'users'
                    if (username != null && !username.isEmpty()) {
                        users.put(username, password);
                    }
                }
                System.out.println("Cargados " + users.size() + " usuarios desde tomcat-users.xml");
            } else {
                System.err.println("No se encontró tomcat-users.xml en " + xmlFile.getAbsolutePath());
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    protected void autenticarEnCentroEducativo(HttpServletRequest req) {
        HttpSession session = req.getSession();
        
        // A. Recuperamos o creamos el servicio (como hacías tú)
        CentroEducativoService service = (CentroEducativoService) session.getAttribute("service");
        if (service == null) {
            service = new CentroEducativoService();
            session.setAttribute("service", service);
        }
        
        // B. Autenticación: Si no hay key, la pedimos
        if (session.getAttribute("key") == null) {
            String dni = req.getRemoteUser();
            
            if (dni != null) {
                // Recuperamos la password del mapa dinámico
                String password = users.get(dni);
                
                if (password == null) {
                    throw new RuntimeException("El usuario " + dni + " no está registrado en el tomcat-users.xml");
                }
                
                try {
                    // Hacemos el POST a /login y guardamos la llave en sesión
                    String key = service.login(dni, password);
                    if (key != null && !key.isEmpty()) {
                        session.setAttribute("key", key);
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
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
    
    /**
     * 2. MÉTODO GETTER PARA LA KEY (Ahora sí, solo devuelve la llave)
     */
    protected String getKey(HttpServletRequest req) {
        HttpSession session = req.getSession();
        return (String) session.getAttribute("key");
    }
    
    /**
     * 3. MÉTODO GETTER PARA EL SERVICIO (Recupera la instancia de la sesión)
     */
    protected CentroEducativoService getService(HttpServletRequest req) {
        HttpSession session = req.getSession();
        return (CentroEducativoService) session.getAttribute("service");
    }
}
