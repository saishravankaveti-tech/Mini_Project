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
import javax.swing.JFrame;
import javax.swing.JOptionPane;

import dbconnection.DBConnect;

/**
 * Servlet implementation class Key
 */
@WebServlet("/Key")
public class Key extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Key() {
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
		String uname=request.getParameter("uname") ;
		String fname=request.getParameter("fname") ;
		String skey=request.getParameter("skey");
		Connection con=null;
			Statement s1,s2=null;
			ResultSet rs1,rs2=null;
			String key=null;
			String status="invalid";
		try {
			Class.forName("com.mysql.jdbc.Driver");
			con=DBConnect.getConnect();
			s1=con.createStatement();
			s2=con.createStatement();
			String query="Select * from uploadfile where filename='"+fname+"'";
			String query1="Select * from userreg where username='"+uname+"' and secretkey='"+skey+"' and status='valid'";
			
			System.out.println(query1);
			
			 rs1=s1.executeQuery(query);
			 rs2=s2.executeQuery(query1);
			 while(rs1.next())
			 {
			  key=rs1.getString(7);
			 }
			 while(rs2.next())
			 {
			  status="valid";
			 }
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		if(key!=null && status.equals("valid"))
		{
			JFrame f;  
			 f=new JFrame();  
			    JOptionPane.showMessageDialog(f,"Conducting Deterministic Finite Automata (DFA).","Alert",JOptionPane.WARNING_MESSAGE); 
			response.sendRedirect("renival.jsp?key="+key);
		}
		else{
			response.sendRedirect("keyalert.jsp");
	}

}}
