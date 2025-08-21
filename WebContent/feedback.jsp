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
<h1 class="text-center text-info">Feedback Form</h1>


<div class="container">

<form action="feedback_data.jsp" method="post">
<div class="col-12">
<label for="tariner" class="form-label">
Trainer
</label>
<input type="text" placeholder="Trainer" class="form-control" name="trainer">
</div>

<div class="col-12">
<label for="email" class="form-label">
Email
</label>
<input type="text" placeholder="Email" class="form-control" name="email">
</div>

<div class="col-12">
<label for="comment" class="form-label">Comment</label>
<textarea rows="2" cols="2" placeholder="feedback min 50 words" class="form-control" name="comment"></textarea>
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