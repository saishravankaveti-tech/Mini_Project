<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>userlogin</title>
<% 
       HttpSession s=request.getSession(false);        
       String pk=(String)s.getAttribute("pkey");
       System.out.println("pk : "+pk);
       String sk=(String)s.getAttribute("skey");
       System.out.println("sk : "+sk);
        %>
<!-- <script type="text/javascript">
function fun(val)
{
	var e1=document.getElementById("pk1").value;
	  if(e1!="null")
	  {
      alert("PublicKey:"+e1);
      }
	  
    var e2=document.getElementById("sk1").value;
     if(e2!="null")
     {
    	 alert("SecretKey:"+e2);
     }
		
return true;
}
</script> -->
</head>
<!-- onload="return fun(this.value)" -->
<body  style="background-image:url(images/blackboard.png)">
<br/><br/><br/><br/><br/><br/>
<h3 style="margin-left:1020px;"><a style="color: white" href="userhome.jsp">BACK</a></h3>
        
<br/>

<input type="hidden" id="pk1" value="<%=pk %>">
<input type="hidden" id="sk1" value="<%=sk%>">

 <br/>
 <center>
<h2 style="color: tomato">Login Page</h2>

    <form action="UserLogin" method="post">
    <table cellspacing="30">
  
      <td><input type="text" placeholder="UserName" name="usname"></td></tr>
      <!-- <tr></tr><tr></tr><tr></tr><tr></tr> -->
      <tr><td><input type="password" placeholder="Password" name="passwd1"></td></tr>
      
      <tr><td> <input type="password" placeholder="PublicKey" name="passwd2"></td></tr>
     
       <tr><td align="center"> <input type="submit" value="Login"></td></tr>
       </table>
    </form>
    </center>
</body>
</html>