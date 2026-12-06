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
 * Servlet implementation class Orginal
 */
@WebServlet("/Orginal")
public class Orginal extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Orginal() {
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
		
		String dkey=request.getParameter("dkey");
		System.out.println("dkey:"+dkey);
		
		Connection con=null;
		Statement s1=null;
		ResultSet rs1=null;
		String filename1=null;
		
	try {
		Class.forName("com.mysql.jdbc.Driver");
		con=DBConnect.getConnect();
		s1=con.createStatement();
		String q1="Select * from uploadfile where filekey='"+dkey+"'";
		rs1=s1.executeQuery(q1);
		 while(rs1.next())
		 {
		  filename1=rs1.getString(2);
		  System.out.println("filename1:"+filename1);
		 }
	
		
	} catch (Exception e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
	if(filename1!=null)
	{
		response.sendRedirect("filedisplay.jsp?filename="+filename1);
		
	}
	
	else
	{
	
		response.sendRedirect("keyalert.jsp");
}
	}

}
