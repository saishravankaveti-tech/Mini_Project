<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@ page import="java.sql.DriverManager"%>
<%@ page import="java.sql.Connection"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Search Engine</title>
</head>
<body style="background-image:url(images/blackboard.png)">
<br/><br/><br/><br/><br/>
<h2 style="margin-left:1080px;"><a style="color: white" href="Index.jsp">Logout</a></h2>
<center>
<br/>
<form action="search.jsp" method="post">
<table cellspacing="20">

<td style="color: white">Search Files From Here</td>
<tr><td><input type="text" name="srchname"></td><td></td></tr>
<tr><td><input type="submit" value="Submit"></td><td></td></tr>
</table>
</form>

<br/><br/>

<table border="1" bordercolor="yellow" style="width:1000px;height:36px;">
<tr>
<th style="color:white;">DataHolderName</th>
<th style="color:white;">FileName</th>
<th style="color:white;">FileType</th>
<th style="color:white;">FileSize</th>

</tr>
<%
String filename=request.getParameter("srchname");
System.out.println("search filename:"+filename);
if(filename!=null)
{
	try{
		Class.forName ("com.mysql.jdbc.Driver");
	Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/MJCC03_2020","root","root");
        Statement s1=con.createStatement();
        String s2="select * from uploadfile where filename='"+filename+"'";
        ResultSet rs=s1.executeQuery(s2);
while(rs.next()){

	String ownme=rs.getString(1);
	String fnme=rs.getString(2);
	String ftype=rs.getString(3);
	String fsze=rs.getString(4);
	String fkey=rs.getString(7);
	
%>

<tr>
<td style="color:cyan;"><%=ownme %></td>
<td style="color:cyan;"><a style="color: red" href="uploaddata//EncFile//<%=fnme %>"download><%=fnme %></a></td>
<td style="color:cyan;"><%=ftype %></td>
<td style="color:cyan;"><%=fsze %></td>

</tr>
<% }

}catch(Exception e){
	
	e.printStackTrace();
	
	}
		
}
	%>
		
</table>

<br/><br/><br/>

<a style="color: white" href="decrypt.jsp">DecryptFile</a>
</center>
</body>
</html>