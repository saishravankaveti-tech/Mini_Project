<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@ page import="java.sql.DriverManager"%>
<%@ page import="java.sql.Connection"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Upload web page</title>
<script type="text/javascript">
function fun1(val)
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
<br/><br/><br/><br/><br/><br/>

<h2 style="margin-left:1080px;"><a style="color: white" href="Index.jsp">Logout</a></h2>

<%

HttpSession s1=request.getSession(false);
String owname1=(String)s1.getAttribute("owname");



%>
<center>
<form action="Upload" method="post" enctype="multipart/form-data">
<table cellspacing="20">
<tr><td style="color: white">Data Holder:</td>
<td><input type="text" name="onam" value=<%=owname1 %> readonly="readonly"></td></tr>

<tr><td style="color: white">Choose file:</td><td><input  type="file" name="file1"/></td></tr>
<br/>

<tr><td></td><td><input type="submit" value="submit"/></td></tr>
</table>
</form>


<h2 style="color:tomato;margin-left:01px;">Click To View Uploaded Files</h2><select onchange="fun1(this.value)">
<option>Select Option</option>
<option>YES </option>
<option>NO </option>
</select>
<br/><br/><br/>

<table border="0" style="display:none;width:220px;height:56px;color:white;" id='td1'>

<tr>
<th style="margin-left: 0px;width:100px;">FileName</th><th></th>
<th style="margin-left: 0px;">FileType</th><th></th>
<th style="margin-left: 0px;">FileSize</th><th></th>
</tr>

<%

	try{
		Class.forName ("com.mysql.jdbc.Driver");
	Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/MJCC03_2020","root","root");
        Statement ss=con.createStatement();
        String s2="select * from uploadfile where ownername='"+owname1+"'";
        ResultSet rs=ss.executeQuery(s2);
while(rs.next()){

	String fnme=rs.getString(2);
	String ftype=rs.getString(3);
	String fsze=rs.getString(4);
%>
<tr><td style="margin-left: 0px;width:100px;"><a style="color: yellow" href="uploaddata//EncFile//<%=fnme %>"download><%=fnme %></a></td>
<td></td>
<td style="color:white;margin-left: 0px;"><%=ftype %></td>
<td></td>
<td style="color:white;margin-left: 0px;"><%=fsze %></td></tr>
<td></td>
<% }
}catch(Exception e){
	
	e.printStackTrace();
	
	}%>
	</table>
</center>
</body>
</html>