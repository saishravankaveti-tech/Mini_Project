<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>ownlogin</title>
</head>
<body style="background-image:url(images/blackboard.png)">
<br/><br/><br/><br/><br/><br/><br/><br/>
<center>
<h2 style="color:tomato;">Data Owner Login Page</h2>
    <form action="OwnLogin" method="post">
    <table cellspacing="10">   
    <tr><td><h3 style="color: white">Owner Name</h3></td>
   <td><input type="text" placeholder="OwnerName" name="owname"></td></tr>
     
     <tr><td><h3 style="color: white">Password</h3></td>
   <td><input type="password" placeholder="Password" name="passwd"></td></tr>
      
       <tr><td></td><td><input type="submit" value="Login"></td></tr></table>
    </form>
    </center>
</body>
</html>