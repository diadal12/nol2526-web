package nol2526.servlets;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class InicioServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public InicioServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Como es solo una pantalla de bienvenida, hacemos un pase directo (forward) al JSP
        request.getRequestDispatcher("/WEB-INF/views/bienvenida.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Por si acaso llega una petición POST, la mandamos al doGet
        doGet(request, response);
    }
}