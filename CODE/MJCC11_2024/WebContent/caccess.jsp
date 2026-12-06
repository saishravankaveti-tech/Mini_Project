<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%> 
<%@ page import="java.sql.Connection"%>
<%@ page import="java.sql.*"%>
<%@page import="java.util.*" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Cloud Access Page</title>
</head>
<body style="background-image:url(images/blackboard.png)">
<br/><br/><br/><br/><br/>
<h3 align="right"><a style="color: white"; href="Index.jsp">LOGOUT</a></h3>
<br/><br/>
<center>
<table border="1" style="width:1080px;color:black; border-color: yellow">
<tr><th style="color:tomato;">USERNAME</th>
<th style="color:tomato;">PASSWORD</th>
<th style="color:tomato;">ADDRESS</th>
<th style="color:tomato;">REQUEST</th>
</tr>
<%
	try{
		Class.forName ("com.mysql.jdbc.Driver");
	Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/MJCC03_2020","root","root");
        Statement s1=con.createStatement();
        String s2="select * from userreg";
        ResultSet rs=s1.executeQuery(s2);
while(rs.next()){

	String unme=rs.getString(1);
	String upass=rs.getString(2);
	String uadd=rs.getString(5);
	String rqst=rs.getString(8);
	
%>
<tr><td style="color:white;"><%=unme %></td>
<td style="color:white;"><%=upass %></td>
<td style="color:white;"><%=uadd %></td>
<td style="color:white;"><a style="color: cyan" href="requestupdate1.jsp?uname=<%=unme%>"><%=rqst %></a></td>
</tr>
<% }

	
	}catch(Exception e){
	
	e.printStackTrace();
	
	}
	%>
	
</table>
</center>
<br/><br/>

</body>
</html>
