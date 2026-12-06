<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>userregister</title>
</head>
<script type="text/javascript">
function validfun(val)
{
if((form1.Name.value== "")||(form1.password.value== "")||(form1.RetypePassword.value== "")||(form1.gender.value== "")||(form1.address.value== ""))
	{
	alert("All Fields are mandatory");
	return false;
	}
		
if((form1.Name.value.length)<6||(form1.Name.value.length)>10)
{
alert("User Name must be greater than 6 and less than 10");
form1.Name.focus();
return false;
}

if((form1.password.value)!=(form1.RetypePassword.value))
{
	alert("Passworda and CPassword must match");
	form1.RetypePassword.focus();
	return false;
	}





/* if(!(form1.mail.value).contains("@"))
	{
	alert("Improper Mail id ");
	form1.mail.focus();
	return false;	
	}
if(!(form1.mail.value).contains("."))
{
alert("Improper Mail id ");
form1.mail.focus();
return false;	
}


if (form1.mbl.value.length<10 || form1.mbl.value.length>10) 
{
	alert('Phone no only 10 digits allowed.');
	form1.mbl.focus();
return false;
}
 

 if((form1.mbl.value.length())!=10)
	{	
	alert("Phone NO. not valid ");
	form1.mbl.focus();
	return false;	
	} */

return true;
}
</script>
<body style="background-image:url(images/blackboard.png)">
<br/>
<br/>
<br/>
<br/>
<br/>
<br/>
<center>
<h2 style="color:tomato;">Create Your Account</h2>
<br/>
<form  action="UserRegister" method="post" name="form1" onsubmit="return validfun(this.value)" >
<table>
    <tr><td>
      <tr><td><h3 style="color: white">Username:</h3></td><td><input type="text" name="Name"></td></tr>
      
      <tr><td><h3 style="color: white">Password:</h3></td><td><input type="password"  name="password"></td></tr>
      
      <tr><td><h3  style="color: white"> Confirm Password:</h3></td><td><input type="password"  name="RetypePassword"></td></tr>
   
       <tr><td><h3  style="color: white">Gender:</h3></td><td><input type="text" name="gender"></td></tr>
   
     <tr><td><h3  style="color: white">Address:</h3></td><td> <input type="text"  name="address"></td></tr>
     
      <tr><td></td><td><input type="submit" value="Register" name="submit"></td></tr>
      </table>
    </form>
    </center>
</body>
</html>