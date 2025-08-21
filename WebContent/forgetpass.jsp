
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<%@page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%><html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<%@include file="Navbar.jsp"%>
</head>
<body><br><br> <br><br><br>
<div  class="container mb-4">
<div class="row offset-3">
<div class="col-10 me-4">
<div class="card w-75">
  <div class="card-body">
    <h5 class="card-title text-center">Reset Password</h5>
    <div class="card-body">
    <form action="Forget.jsp" method="post"><!-- loginAction -->
  <div class="mb-3">
    <label for="exampleInputEmail1" class="form-label">Email address</label>
    <input type="email" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" 
    placeholder="Email....." name="email">
  
  </div>
  <div class="mb-3">
    <label for="exampl" class="form-label">New Password</label>
    <input type="password" class="form-control" id="exampl" placeholder="Password......" 
    name="newpass">
  </div>
  
  <div class="mb-3">
    <label for="exampleInputPassword1" class="form-label">Confirm Password</label>
    <input type="password" class="form-control" id="exampleInputPassword1" placeholder="Password......" 
    name="conpass">
  </div>
  
  <button type="submit" class="btn btn-primary">Password Reset</button>
</form>
    </div>
    
  </div>
</div>
</div>
</div>


</div>
<%@include file="Footer.jsp" %>
</body>
</html>