<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>E-Learning</title>
<link rel="stylesheet" type="text/css" href="../css/bootstrap.css">
<%@include file="Navbar.jsp" %>
</head>
<body>
<br><br><br><br>
<h1 class="text-center text-info">Online Registration Form</h1>


<div class="container">
<%
String msg = request.getParameter("msg");
if("valid".equals(msg))
{
%>
<h3 class="text-center">We will call you shortly........Thank You</h3>
<%	
}
%>
<form action="actionReg.jsp" method="post">
<div class="row">
<div class="col-6">
<label for="name" class="form-label">
Name
</label>
<input type="text" placeholder="Name" class="form-control" name="name">
</div>

<div class="col-6">
<label for="email" class="form-label">
Email
</label>
<input type="text" placeholder="Email" class="form-control" name="email">
</div>
</div>

<div class="row"><div class="col-6">
<label for="contact" class="form-label">
Contact
</label>
<input type="text" placeholder="Contact" class="form-control" name="contact">
</div>

<div class="col-6">
<label for="course" class="form-label">
Course
</label>
<select class="form-control" name="course">
<option value="select">Select</option>
<option value="Core java">Core java</option>
<option value="Java Expert">Java Expert</option>
<option value="mern stack">Mern Stack</option>
<option value="Mean Stack">Mean Stack</option>
<option value="python">Python</option>
<option value="Android">Android</option>
</select>
</div>


</div>
<div class="row">
<div class="col-6">
<label for="branch" class="form-label">
Branch
</label>
<select class="form-control" name="branch">
<option value="select">Select</option>
<option value="Noida U.P ">Noida U.P </option>
<option value="Vikas puri Delhi">Vikas Puri Delhi</option>
<option value="Laxmi Nagar Delhi">Laxmi Nagar</option>
<option value="Faridabad Haryana">Faridabad Haryana</option>
</select>
</div>

<div class="col-6">
<label for="amount" class="form-label">
Amount
</label>
<input type="text" placeholder="amount" class="form-control" name="amount">
</div>
</div>
<div class="col-14">
<label for="address" class="form-label">Address</label>
<textarea rows="2" cols="2" class="form-control" name="address"></textarea>
</div>



<div class="row">
<div class="col-4">
<label for="country" class="form-label">
Country
</label>
<input type="text" placeholder="country....." class="form-control" name="country">
</div>



<div class="col-4">
<label for="city" class="form-label" >
City
</label>
<input type="text" placeholder="city......" class="form-control" name="city">
</div>

<div class="col-4">
<label for="zip" class="form-label">
ZIP
</label>
<input type="text" placeholder="zip...." class="form-control" name="zip">
</div>
</div>
<div class="mt-3">
<button class="btn btn-success btn-sm w-100">Submit</button>

</div>
</form>
</div>
<br>
<%@include file="Footer.jsp" %>
</body>
</html>