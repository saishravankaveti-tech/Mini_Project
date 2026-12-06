<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@ page import="java.sql.DriverManager"%>
<%@ page import="java.sql.Connection"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>smhome page</title>
</head>
<body style="background-image:url(images/blackboard.png)">
<br/><br/>
<center>
<br/><br/><br/><br/><br/><br/>
<a style="color: white; padding-left: 1080px "href="cshome.jsp">Back</a> &nbsp;&nbsp;&nbsp;<a style="color: white;"href="Index.jsp">Logout</a>
<br/><br/>
<table border="1" bordercolor="yellow" style="width:1000px;" id='td1'>

<tr><th style="color:tomato;">USERNAME</th>
<th style="color:tomato;">PASSWORD</th>
<th style="color:tomato;">ADDRESS</th>
<th style="color:tomato;">PUBLICKEY</th>
<th style="color:tomato;">SECRETKEY</th></tr>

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
	String upky=rs.getString(6);
	String usky=rs.getString(7);
%>
<tr><td style="color:white;"><%=unme %></td>
<td style="color:white;"><%=upass %></td>
<td style="color:white;"><%=uadd %></td>
<td style="color:white;"><%=upky %></td>
<td style="color:white;">******</td>
</tr>
<% }
}catch(Exception e){
	
	e.printStackTrace();
	
	}%>
	
</table></h3></center>
<br/><br/>
</body>
</html>