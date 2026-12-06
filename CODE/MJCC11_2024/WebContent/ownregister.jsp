<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>ownregister</title>
</head>
<script type="text/javascript">
function valid(val)
{
if((form1.Name.value== "")||(form1.password.value== "")||(form1.RetypePassword.value== "")||(form1.gender.value== "")||(form1.address.value== ""))
	{
	alert("All Fields are mandatory");
	return false;
	}
		
if((form1.Name.value.length)<6||(form1.Name.value.length)>10)
{
alert("OWNER Name must be greater than 6 and less than 10");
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
<center>
<div style="margin-top:150px;">
<h1 style="color:red;">Create an Account as Data Owner</h1>

    <form  action="OwnerRegister" method="post" name="form1" onsubmit="return valid(this.value)" >
    <table border="0" style="width:200px;"><tr><td><h3 style="color: cyan">OWNERNAME</h3></td>
    <td><input type="text" placeholder="Ownername" name="Name"></td></tr>
      <tr><td><h3 style="color: cyan">PASSWORD<h3></td><td><input type="password" placeholder="Password" name="password"></td></tr>
      <tr><td><h3 style="color: cyan">RETYPE PASSWORD<h3></td><td> <input type="password" placeholder="Confirm Password" name="RetypePassword"></td></tr>
    <!--   <input type="email" placeholder="Email Address" name="Email"> -->
      <tr><td><h3 style="color: cyan">GENDER<h3></td><td> <input type="text" placeholder="Gender" name="gender"></td></tr>
      <!-- <input type="text" placeholder="Date-Month-Year" name="dob"> -->
     <tr><td><h3 style="color: cyan">ADDRESS<h3></td><td> <input type="text" placeholder="Address" name="address"></td></tr>
     <tr><td></td><td> <input type="submit" value="Register" name="submit"></td></tr>
      </table>
    </form>
    </div>
    </center>
</body>
</html>