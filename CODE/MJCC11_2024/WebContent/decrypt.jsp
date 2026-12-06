<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Decrypt Page</title>
</head>
<body style="background-image:url(images/blackboard.png);margin-top:120px;">
<center>
<br/><br/>

<h1 style="color: red">Please Provide Your Authorization Details</h1>

<form action="Key" method="Post">
<table border="0" cellspacing="20">
<tr><td style="color: white">USERNAME:</td><td><input type="text" name="uname"></td></tr>

<tr><td style="color: white">SECRETKEY:</td><td><input type="password" name="skey"></td></tr>

<tr><td style="color: white">FILENAME:</td><td><input type="text" name="fname"></td></tr>

<tr><td></td><td><input type="submit" value="Get Key"></td></tr>
</table>
</form>
</center>

</body>
</html>