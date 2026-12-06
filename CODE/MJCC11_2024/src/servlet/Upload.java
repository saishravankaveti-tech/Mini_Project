package servlet;


import implementation.implement1;
import interfaces.inter1;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.Random;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.jasypt.util.text.BasicTextEncryptor;

import bean.FileInfo;

import com.oreilly.servlet.multipart.MultipartParser;
import com.oreilly.servlet.multipart.Part;



@WebServlet("/Upload")
public class Upload<FilePart, ParamPart> extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public Upload() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		//String onme=request.getParameter("onam");
		 int status=0;
		HttpSession s1=request.getSession(false);
		String owname1=(String)s1.getAttribute("owname");
		String onme=owname1;
		
		System.out.println("onme Page:"+onme);
		
		System.out.println("Servlet Page");
		
		Part part = null;
		
		FilePart filePart = null;		
		
		String key=null;
		
		String filename =null;
		
		String type = null;
		
		double fileSize=0.0;
		
		String filecontent="";
		
		
		String encryptedcontent="";
		String decryptedcontent="";
		
		
		FileInfo bean=new FileInfo();
		
		
		MultipartParser mpp=new MultipartParser(request, 999999999);
		
		
        String realpath=getServletContext().getRealPath("/");
        
        System.out.println("RealPath ::"+realpath);
        
        
        String subpath=realpath.substring(0,realpath.indexOf("."));
        
        System.out.println("subpath ::"+subpath);
        
        String mainpath=subpath+"MJCC03_2020\\WebContent\\uploaddata\\File\\";
        
        while((part=mpp.readNextPart())!=null)
		{
			if(part.isFile())
			{
				filePart =(FilePart) part;
				
				filename= ((com.oreilly.servlet.multipart.FilePart) filePart).getFileName();
				
				mainpath=mainpath+filename;
				
				File uploadedFile = new File(mainpath);
				
				type =  ((com.oreilly.servlet.multipart.FilePart) filePart).getContentType();
				
				fileSize =  ((com.oreilly.servlet.multipart.FilePart) filePart).writeTo(uploadedFile);
				
				
				FileInputStream fileInputStream=new FileInputStream(uploadedFile);
				byte[] b=new byte[fileInputStream.available()];
				fileInputStream.read(b);
				String reading=new String(b);
				
				filecontent=filecontent+reading;
				
				
				
				//Encryption Technique:
			
				BasicTextEncryptor enc=new BasicTextEncryptor();
				
				/*IF WANTED DYNAMIC PASSWORD USE RANDOM KEY GENERATION 
				CONCEPT TO AVOID STATIC PASSWORD FOR MORE SECURITY*/
				
				Random ran=new Random();
				String s21="abcdefghijklmnopqrstuvwxyz";
				String s2="0123456789";
				char c1=s21.charAt(ran.nextInt(s21.length()));
				char c2=s2.charAt(ran.nextInt(s2.length()));
				char c3=s21.charAt(ran.nextInt(s21.length()));
				char c4=s2.charAt(ran.nextInt(s2.length()));
				 key=""+c1+c2+c3+c4;
				System.out.println("key : "+key);
				
				
				enc.setPassword(key);
				encryptedcontent=enc.encrypt(filecontent);
				decryptedcontent=enc.decrypt(encryptedcontent);
				
				System.out.println("ENCRYPT DATA:"+encryptedcontent);
				System.out.println("DECRYPT DATA:"+decryptedcontent);

				//Code for creating Encrypted data to file
				
				String encpath=subpath+"MJCC03_2020\\WebContent\\uploaddata\\EncFile\\";
				
				FileOutputStream f1=new FileOutputStream(new File(encpath+filename));
				
				
					f1.write(encryptedcontent.getBytes());
				
				
			}
		
			   bean.setOnme(onme);
		      bean.setFilename(filename);
		      bean.setType(type);
		      bean.setSize(fileSize);
		      bean.setPath(mainpath);
		      bean.setFilecontent(filecontent);
		      bean.setEncryptedcontent(encryptedcontent);
		      bean.setKey(key);
		      inter1 in=new implement1();
		     
	     status=in.fileupload(bean);
		
		}
	if(status==1)
	{
		response.sendRedirect("ownuploadsucc.jsp");
		/*RequestDispatcher rd=request.getRequestDispatcher("success.jsp?onme="+onme);
		rd.include(request, response);*/
	}
	else
	{
		response.sendRedirect("keyalert.jsp");
	}	

		
	}
}
        
        
	
