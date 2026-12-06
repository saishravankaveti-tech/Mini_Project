package files;

import org.jasypt.util.text.BasicTextEncryptor;



public class EncryptCode {
	
	public static void main(String[] args)
	{
	
	String filecontent="this is file content data";
	
	/*HttpSession h1=request.getSession(false);
	String s=(String)h1.getAttribute("filecontent");*/
	
	BasicTextEncryptor enc=new BasicTextEncryptor();
	enc.setPassword("hello");
	String encryptedcontent=enc.encrypt(filecontent);
	String decryptedcontent=enc.decrypt(encryptedcontent);
	
	System.out.println(encryptedcontent);
	System.out.println(decryptedcontent);
	
	}

}
