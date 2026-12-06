<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Original File</title>
</head>
<body style="background-image:url(images/blackboard.png)">
<% 
String file1=request.getQueryString();
file1=file1.substring(9,file1.length());
%>
<br/><br/><br/><br/><br/><br/><br/><br/>
<a style="color: white;padding: 1080px"; href="Index.jsp">Logout</a>
<center>
<table style="margin-top:60px;font-size:35px;">
<tr><td>
<a style="color: white" href="uploaddata//File//<%=file1 %>" download> <%=file1 %></a></td></tr>
</table>
</center>
</body>
</html>