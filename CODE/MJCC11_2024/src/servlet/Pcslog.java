package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Pcslog
 */
@WebServlet("/Pcslog")
public class Pcslog extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Pcslog() {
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
		
		String pcsname=request.getParameter("pcsname");
		System.out.println("pcsname:"+pcsname);
        String passwd=request.getParameter("passwd");
        System.out.println("passwd:"+passwd);
        
        if(pcsname.equalsIgnoreCase("cloudserver") && passwd.equalsIgnoreCase("cloudserver"))
        
        	response.sendRedirect("cshome.jsp");
        	//response.sendRedirect("pcshome.jsp");
        
        
        else
        
        	response.sendRedirect("keyalert.jsp");
        
		
		
	}

}
