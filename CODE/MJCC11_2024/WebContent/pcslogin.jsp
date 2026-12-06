<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>PCSLogin Page</title>
</head>
<body style="background-image:url(images/blackboard.png)">
<br/><br/><br/><br/><br/><br/><br/><br/>
 <a style="padding-left: 250px; color: white;font-size: 20px;font-family: "Times New Roman", Times, serif;;" href="pcslogin.jsp"><span>CLOUD SERVER</span></a> 
 <a style="padding-left: 200px; color: white;font-size: 20px;font-family: "Times New Roman", Times, serif;;" href="dataownerhome.jsp"><span>DATA OWNER</span></a>
 <a style="padding-left: 300px; color: white;font-size: 20px;font-family: "Times New Roman", Times, serif;;" href="userhome.jsp"><span>USER</span></a>

<center>
<br/>
<table border="0">

<tr><td colspan="2">
<h1 style="color:tomato"> CLOUD SERVER LOGIN</h1></td></tr>

    <form action="Pcslog" method="post">
  
      <tr><td style="color: white"><h3>SERVERNAME : </h3></td><td><input type="text"  name="pcsname"></td></tr>
    
      <tr><td style="color: white"><h3>PASSWORD : </h3></td><td><input type="password"  name="passwd"></td> </tr>
  
       <tr><td></td><td><input type="submit" value="Login"></td></tr></table>
    </form>
</center>
</body>
</html>