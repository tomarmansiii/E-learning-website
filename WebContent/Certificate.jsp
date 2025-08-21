<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Teacher_Form</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<%@include file="Navbar.jsp" %>
</head>
<body>
<br><br><br><br>
<div class="container">
<div class="col-10">
				<h1 class="text-center text-info">Apply Certificate</h1>
				
				
				<div class="container">
				<form action="Certificate_Data.jsp" method="post">
				<div class="row">
				<div class="col-6">
				<label for="name" class="form-label">
				Name
				</label>
				<input type="text" placeholder="Name" class="form-control" name="name">
				</div>
				
				<div class="col-6">
				<label for="studentid" class="form-label">
			Student ID
				</label>
				<input type="text" placeholder="Student ID" class="form-control" name="studentid">
				</div>
				</div>
				
				
				<div class="row">
				
				<div class="col-6">
				<label for="email" class="form-label">Email</label>
				<input type="text" placeholder="Email" class="form-control" name="email">
				</div>
				<div class="col-6">
				<div class="mb-3">
				<label for="contact" class="form-label">
				Contact
				</label>
				<input type="text" placeholder="Contact" class="form-control" name="contact">
				</div>
				</div>
				</div>
				<div class="row">
				<div class="col-6">
				<label for="course" class="form-label">
				Course
				</label>
				<select class="form-control" name="course">
				<option value="select">Select</option>
				<option value="Java Fullstack">Java Fullstack</option>
				<option value="MERN Fullstack">MERN Fullstack</option>
				<option value="MEAN Fullstack">MEAN Fullstack</option>
				<option value="C/C++">C/C++</option>
				<option value="DSA">DSA</option>
				</select>
				</div>
				
				
				
				
				<div class="col-6">
				<label for="course" class="form-label">
				Centre
				</label>
				<select class="form-control" name="centre">
				<option value="select">Select</option>
				<option value="Noida Sec-16">Noida Sec-16</option>
				<option value="Noida Sec-63">Noida Sec-63</option>
				<option value="Faridabad">Faridabad</option>
				<option value="Gurugram">Gurugram</option>
				</select>
				</div>
				</div>
				
				<div class="row">
				<div class="col-6 mb-3">
				<label for="address" class="form-label">
				Start Date
				</label>
				<input type="date" placeholder="Start Date" class="form-control" name="sdate">
				</div>
				
				<div class="col-6 mb-3">
				<label for="zip" class="form-label">
				End Date
				</label>
				<input type="date" placeholder="End date" class="form-control" name="edate">
				</div>
				<br>
				</div>
				<div class="mb-3">
				<button class="btn btn-success btn-sm w-100">Add</button>
				
				</div>
				</form>
				</div>
</div></div>
<%@include file="Footer.jsp" %>
</body>
</html>