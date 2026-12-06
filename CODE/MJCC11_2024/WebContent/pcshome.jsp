<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@ page import="java.sql.DriverManager"%>
<%@ page import="java.sql.Connection"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>PCS home</title>
<script type="text/javascript">
function fun(val)
{
	var element=document.getElementById('td1');
	if(val=='YES')
		element.style.display='block';
	
	
	
	else
		element.style.display='none';
	
	}
</script>
</head>
<body style="background-image:url(images/blackboard.png)">
<br/><br/><br/><br/><br/><br/><br/>

<a style="color: white; padding-left: 1080px "href="cshome.jsp">Back</a> &nbsp;&nbsp;&nbsp;<a style="color: white;"href="Index.jsp">Logout</a>
<br/><br/><br/>
<center>
 <h1 style=" color: white">View DataOwner's Information:</h1>
<select onchange="fun(this.value)">
<option>Select Option</option>
<option>YES </option>
<option>NO </option>
</select>
<br/><br/><br/>

<table border="0" style="display:none;width:156px;color:black;" id='td1'>

<tr><td style="color:tomato;font-family:  "Times New Roman", Times, serif;font-size:large;">OWNERNAMES</td></tr>
<%

	try{
		Class.forName ("com.mysql.jdbc.Driver");
	Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/MJCC03_2020","root","root");
        Statement s1=con.createStatement();
        String s2="select ownername from ownerreg";
        ResultSet rs=s1.executeQuery(s2);
while(rs.next()){

	String owrname=rs.getString(1);
%>
<tr><td style="color:white;"><a style="color: white;font-family:  "Times New Roman" href="Ownfiledetails.jsp?<%=owrname %>"><h3><%=owrname %></h3></a></td></tr>
<% }
}catch(Exception e){
	
	e.printStackTrace();
	
	}%>
	</table>
	</center>
</body>
</html>