<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Key Renival Page</title>
</head>
<body style="margin-top:120px;">
<%String keyvalue=request.getQueryString();
keyvalue=keyvalue.substring(4,keyvalue.length());
%>
<center>
<table><tr><td style="font-size: 22px;">Decryption key :</td><td>
<input type="text"  style="font-size: 17px;font-family:elevation;width:150px;text-align: center;" value="<%=keyvalue %>">
</td></tr>
</table>
<br/>
<br/>
<form action="Orginal" method="post">
<table><tr><td>
<p style="font-size: 21px;font-family:elevation;">Submit Key To Get Original File:<input type="text"  style="font-size: 17px;font-family:elevation;width:150px;text-align: center;" name="dkey">
</p></td><td><input type="submit" value="Submit"></td></tr></table>
</form>
</center>
</body>
</html>