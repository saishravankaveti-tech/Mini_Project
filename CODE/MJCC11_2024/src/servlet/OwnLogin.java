package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dbconnection.DBConnect;

/**
 * Servlet implementation class OwnLogin
 */
@WebServlet("/OwnLogin")
public class OwnLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public OwnLogin() {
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
		
		String owname=request.getParameter("owname");
		
		HttpSession s1=request.getSession();
		s1.setAttribute("owname",owname);
		
		
		
		String Passwd=request.getParameter("passwd");
		
		int i=0;
		String oname=null;
           ResultSet rs;
		
		   Statement st;
		   
		 Connection con =DBConnect.getConnect();
		 try {
		    	st=con.createStatement();
				 rs=st.executeQuery("SELECT * FROM ownerreg where ownername='"+owname+"' and password='"+Passwd+"'");
				
		         while(rs.next())
		         {
		        	 oname=rs.getString(1);
		        	 i=1; 
		         }
		         
		         
				
			} catch (Exception e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		
		if(i==1)
		{
			response.sendRedirect("upload.jsp");
		}
		else
		{
			response.sendRedirect("keyalert.jsp");
		}
	}

}
