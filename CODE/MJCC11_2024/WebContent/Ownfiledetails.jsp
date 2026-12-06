<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.DriverManager"%>
<%@ page import="java.sql.Connection"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Owner file details</title>
</head>
<body style="background-image:url(images/blackboard.png)">

<br/><br/><br/><br/><br/><br/><br/>
<!-- <a style=" color: white;margin-left: 900px" href="pcshome.jsp">Back</a> <a style=" color: white;margin-left: 1090px" href="Index.jsp">Logout</a> -->
<a style="color: white; padding-left: 1080px "href="pcshome.jsp">Back</a> &nbsp;&nbsp;&nbsp;<a style="color: white;"href="Index.jsp">Logout</a>
<center>

<br/><br/><br/>
<table border="1" bordercolor="yellow" style="width:1000px;" id='td1'>
<tr><th style="color:tomato;">FILENAMES</th>
<th style="color:tomato;">TYPE</th>
<th style="color:tomato;">SIZE</th>
<th style="color:tomato;">CONTENT</th></tr>
<%
String owname=request.getQueryString();
System.out.println("ownername="+owname);
	try{
		Class.forName ("com.mysql.jdbc.Driver");
	Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/MJCC03_2020","root","root");
        Statement s1=con.createStatement();
        String s2="select * from uploadfile where ownername='"+owname+"'";
        ResultSet rs=s1.executeQuery(s2);
while(rs.next()){

	String fnme=rs.getString(2);
	String ftpe=rs.getString(3);
	String fsze=rs.getString(4);
	String fcnt=rs.getString(6);
%>
<tr><td style="color:white;"><%=fnme %></td>
<td style="color:white;"><%=ftpe %></td>
<td style="color:white;"><%=fsze %></td>
<td style="color:white;"><textarea rows="05" cols="25"><%=fcnt %></textarea></td></tr>
<% }
}catch(Exception e){
	
	e.printStackTrace();
	
	}%>
	
</table>
</center>
</body>
</html>