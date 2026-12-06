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

import dbconnection.DBConnect;

/**
 * Servlet implementation class UserLogin
 */
@WebServlet("/UserLogin")
public class UserLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserLogin() {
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
		

		String usname=request.getParameter("usname");
        String Passwd=request.getParameter("passwd1");
        String Pkey=request.getParameter("passwd2");
		
		int i=0;
		
           ResultSet rs;
		
		   Statement st;
		   
		 Connection con =DBConnect.getConnect();
		 try {
		    	st=con.createStatement();
				 rs=st.executeQuery("SELECT * FROM userreg where username='"+usname+"' and password='"+Passwd+"' and publickey='"+Pkey+"'");
				
		         while(rs.next())
		         {
		        	
		        	 i=1; 
		         }
		         
		         
				
			} catch (Exception e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		
		if(i==1)
		{
			response.sendRedirect("search.jsp");
		}
		else
		{
			response.sendRedirect("keyalert.jsp");
		}

	}

}
