<%@page import="java.sql.*" %>
<%@page import="conn.Conn" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="../css/bootstrap.css">
</head>
<body>
<%
String id= request.getParameter("id");

try
{
	Connection db=Conn.getCon();
	String q="select * from course where id='"+id+"'";
	PreparedStatement ps= db.prepareStatement(q);
	ResultSet set=ps.executeQuery();
	
	while(set.next())
	{
		%>
<div class="container">
<h1 class="text-center">Update Form</h1>
<form action="processUpdate.jsp">

<div class="mb-3">
	<input type="hidden" name="id" class="form-control" value="<%= set.getString("id") %>">
</div>
<div class="mb-3">
<label for="course" class="form-label">
Course Title
</label>
<select class="form-control" name="course" value="<%= set.getString("courseTitle") %>">
<option value="select">Select</option>
<option value="Core java">Core java</option>
<option value="Java Expert">Java Expert</option>
<option value="mern stack">Mern Stack</option>
<option value="Mean Stack">Mean Stack</option>
<option value="python">Python</option>
<option value="Android">Android</option>
</select>
</div>

<div class="mb-3">
<label for="description" class="form-label">
Description
</label>
<textarea rows="2" cols="2" class="form-control" name="description"  value="<%= set.getString("description") %>">
</textarea>
</div>

<div class="mb-3">
<label for="month" class="form-label">
Month
</label>
<select class="form-control" name="month">
<option value="select">Select</option>
<option value="6 months">6 months</option>
<option value="4 months">4 months</option>
<option value="2 months">2 months</option>
<option value="8 months">8 months</option>
<option value="5 months">5 months</option>
</select>
</div>

<div class="mb-3">
<label for="fees" class="form-label">Fees</label>
<input type="text" name="fees" palceholder="Fees" class="form-control" name="fees">
</div>


<div class="mb-3">
<label for="project" class="form-label">
Project
</label>
<select class="form-control" name="project">
<option value="mini project">Mini project</option>
<option value="major project">Major project</option>
</select>
</div>

<div class="mb-3">
<label for="trainer" class="form-label">
Trainer
</label>
<select class="form-control" name="trainer">
<option value="Deepak Gupta">Deepak Gupta</option>
<option value="Aman">Aman</option>
<option value="Suresh">Suresh</option>
<option value="Ankit Sharma">Ankit Sharma</option>
</select>
</div>
<div class="mb-3">
<button class="btn btn-success btn-sm w-100">Update</button>

</div>
</form>
</div>
		<%
		
	}
}
catch(Exception e)
{
e.printStackTrace();	
}
%>
</body>
</html>
