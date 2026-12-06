package servlet;

import implementation.implement1;
import interfaces.inter1;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import bean.Ownreg1;

/**
 * Servlet implementation class OwnerRegister
 */
@WebServlet("/OwnerRegister")
public class OwnerRegister extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public OwnerRegister() {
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
		String Oname=request.getParameter("Name");
		String Passwd=request.getParameter("password");
		String Confirm=request.getParameter("RetypePassword");
		/*String Emailid=request.getParameter("Email");*/
		 String gender=request.getParameter("gender");
		/*String Dob=request.getParameter("dob");*/
		String address=request.getParameter("address");     
		
	    HttpSession session=request.getSession();  
        session.setAttribute("Oname",Oname);  
        
        System.out.println(Oname);
        
        Ownreg1 b = new Ownreg1();
		
		b.setOname(Oname);
		b.setPasswd(Passwd);
		b.setConfirm(Confirm);
	    /*bean.setEmailid(Emailid);*/
	    b.setGender(gender);
		/*bean.setDob(Dob);*/
		b.setAddress(address);
		
		inter1 im = new implement1();
		
		int i=im.ownreginsert(b);
		
		System.out.println(i);
		
		if(i == 1)
		   {
		
				response.sendRedirect("ownlogin.jsp");
			}
			
			else
			{
				response.sendRedirect("keyalert.jsp");
			}
			
		}
			

	}


