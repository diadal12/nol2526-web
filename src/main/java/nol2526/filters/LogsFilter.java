package nol2526.filters;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpFilter;
import jakarta.servlet.http.HttpServletRequest;

import java.io.BufferedWriter;
import java.io.FileWriter;
import java.io.IOException;
import java.time.LocalDateTime;

/**
 * Servlet Filter implementation class LogsFilter
 */
public class LogsFilter extends HttpFilter implements Filter {
       
	private String LOG_FILE_PATH;
    /**
     * @see HttpFilter#HttpFilter()
     */
    public LogsFilter() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see Filter#destroy()
	 */
	public void destroy() {
		// TODO Auto-generated method stub
	}

	/**
	 * @see Filter#doFilter(ServletRequest, ServletResponse, FilterChain)
	 */
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
		// TODO Auto-generated method stub
		HttpServletRequest req = (HttpServletRequest) request;
		
		LocalDateTime now = LocalDateTime.now();
		String servlet = req.getServletPath();
		String user = req.getRemoteUser();
		String ip = req.getRemoteAddr();
		String method = req.getMethod();
		
		String log = now+" "+user+" "+ip+" "+servlet.substring(1)+" "+method;
		writeFile(log);
		// pass the request along the filter chain
		chain.doFilter(request, response);
		
	}
	
	private void writeFile(String line) throws IOException {
		FileWriter fw = new FileWriter(LOG_FILE_PATH, true);
		BufferedWriter bw = new BufferedWriter(fw);
		bw.write(line);
		bw.newLine();
		bw.close();
	}

	/**
	 * @see Filter#init(FilterConfig)
	 */
	public void init(FilterConfig fConfig) throws ServletException {
		// TODO Auto-generated method stub
		LOG_FILE_PATH = fConfig.getServletContext().getInitParameter("logFile");		
	}

}
