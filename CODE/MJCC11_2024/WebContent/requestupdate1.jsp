
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.util.*" %>
    <%@ page import="java.sql.Connection"%>
<%@ page import="java.sql.*"%>
<%@ page import="java.sql.DriverManager"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>requestupdate</title>
</head>
<body style="background-image:url(images/blackboard.png)">
<br/><br/><br/><br/><br/><br/>
<h2>
<a style="color: white;margin-left:1080px;" href="Index.jsp">LOGOUT</a></h2><br/><br/>
<table border="1" style="width:1000px;color:black;" align="center" bordercolor="yellow">

<tr><th style="color:tomato;">USERNAME</th>
<th style="color:tomato;">PASSWORD</th>
<th style="color:tomato;">ADDRESS</th>
<th style="color:tomato;">REQUEST</th>
</tr>

<%
try{
String name=request.getParameter("uname");
System.out.println("name: "+name);
int i=0;
String invalid="valid";
Class.forName ("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/MJCC03_2020","root","root");
Statement st=con.createStatement();
String query="UPDATE  userreg  SET status='"+invalid+"' WHERE username='"+name+"'";
i=st.executeUpdate(query);	

System.out.println(i);
if(i==1){
	//RequestDispatcher rd=request.getRequestDispatcher("/Loginca.jsp");
	//rd.forward(request, response);
}


String valid="invalid";
Class.forName ("com.mysql.jdbc.Driver");
Connection con1=DriverManager.getConnection("jdbc:mysql://localhost:3306/MJCC03_2020","root","root");
Statement st1=con.createStatement();
String query1="select * from userreg where status='"+valid+"'";
System.out.println("catabbbbbbbbbbbbbbbbbbb");
ResultSet rs1=st1.executeQuery(query1);
while(rs1.next()){
	String usname=rs1.getString(1);
	String pwd=rs1.getString(2);
	String uadd=rs1.getString(5);
	String status=rs1.getString(8);
	

%>
	
<tr><td style="color:white;"><%=usname %></td>
<td style="color:white;"><%=pwd %></td>
<td style="color:white;"><%=uadd %></td>
<td style="color:white;"><a style="color: cyan" href="requestupdate1.jsp?uname=<%=usname%>"><%=status %></a></td>
</tr>
<%
}
}catch(Exception e)
{
	e.printStackTrace();
}
%>
	
</table></h3>

<br/><br/>



</body>
</html>