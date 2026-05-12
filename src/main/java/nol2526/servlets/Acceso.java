package nol2526.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Servlet Acceso
 *
 * Punto de entrada post-login. Tomcat ya ha autenticado al usuario mediante
 * FORM-based authentication (j_security_check). Este servlet simplemente
 * inspecciona el rol del usuario y lo redirige a la zona correspondiente.
 *
 * URL: /Acceso
 * Método esperado: GET (redirect tras j_security_check) o POST
 */
public class Acceso extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // ── Zonas protegidas ──────────────────────────────────────────────────────
    private static final String ZONA_ALUMNO   = "/WEB-INF/jsp/alu/certificado.jsp";
    private static final String ZONA_PROFESOR = "/WEB-INF/jsp/prof/lista-alumnos.jsp";
    private static final String LOGIN_PAGE    = "login.jsp";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        redirigirSegunRol(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        redirigirSegunRol(req, resp);
    }

    // ─────────────────────────────────────────────────────────────────────────

    /**
     * Comprueba el rol del usuario autenticado y redirige a la zona correcta.
     *
     * El rolDestino que llega en el parámetro oculto del formulario se usa
     * como pista, pero la decisión final siempre la toma isUserInRole() para
     * no confiar en datos del cliente.
     */
    private void redirigirSegunRol(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {

        String contextPath = req.getContextPath();

        // ¿Está el usuario autenticado?
        if (req.getUserPrincipal() == null) {
            // No autenticado → volver al login
            resp.sendRedirect(contextPath + "/" + LOGIN_PAGE);
            return;
        }

        String usuario = req.getUserPrincipal().getName();
        log("Acceso: usuario autenticado → " + usuario);

        // Pista de rol que envió el formulario (no es de confianza, solo orientativa)
        String rolDestino = req.getParameter("rolDestino");

        // ── Decisión basada en el rol real de Tomcat ──────────────────────────
        if (req.isUserInRole("rolpro")) {
            req.getRequestDispatcher(ZONA_PROFESOR).forward(req, resp);
        } else if (req.isUserInRole("rolalu")) {
            req.getRequestDispatcher(ZONA_ALUMNO).forward(req, resp);
        } else {
            // Usuario autenticado pero sin rol reconocido → error
            log("Acceso: usuario sin rol asignado → " + usuario);
            HttpSession session = req.getSession(false);
            if (session != null) session.invalidate();
            resp.sendRedirect(contextPath + "/" + LOGIN_PAGE + "?error=norole");
        }
    }
}
