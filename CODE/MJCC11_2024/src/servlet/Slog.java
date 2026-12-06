package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Slog
 */
@WebServlet("/Slog")
public class Slog extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Slog() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String smname=request.getParameter("usname");
		System.out.println("smname:"+smname);
        String passwd=request.getParameter("passwd1");
        System.out.println("passwd:"+passwd);
        
        if(smname.equalsIgnoreCase("SMANAGER") && passwd.equalsIgnoreCase("SMANAGER"))
        
        {	response.sendRedirect("smhome.jsp");
        
        }
        else
        {
        	response.sendRedirect("keyalert.jsp");
        
        }
		
		
	}

}
