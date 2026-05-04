package nol2526.servlets;

import jakarta.servlet.ServletException;
import java.io.PrintWriter;
import java.time.LocalDateTime;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.BufferedWriter;
import java.io.FileWriter;
import java.io.IOException;

/**
 * Servlet implementation class logServlet
 */
//(description = "Log Version 0", urlPatterns = { "/logServlet" })
public class logServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final String LOG_FILE_PATH = "/tmp/nol2526.log";
    /**
     * @see HttpServlet#HttpServlet()
     */
    public logServlet() {
        super();
        // TODO Auto-generated constructor stub
    }
	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/plain; Charset-UTF8");
		PrintWriter out = response.getWriter();
		
		LocalDateTime now = LocalDateTime.now();
		String servlet = request.getServletPath();
		String user = request.getRemoteUser();
		String ip = request.getRemoteAddr();
		String method = request.getMethod();
		
		String log = now+" "+user+" "+ip+" "+servlet.substring(1)+" "+method;
		out.println(log);
		writeFile(log);

	}
	
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}
	
	private void writeFile(String line) throws IOException {
		FileWriter fw = new FileWriter(LOG_FILE_PATH, true);
		BufferedWriter bw = new BufferedWriter(fw);
		bw.write(line);
		bw.newLine();
		bw.close();
	}

}
