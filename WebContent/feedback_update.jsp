 <%@page import="java.sql.*" %>
<%@page import="conn.Conn" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Update Form</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<%@include file="Navbar.jsp" %>
</head>
<body>
<%
try
{
String id=request.getParameter("id");
Connection db=Conn.getCon();
String q="select * from feedback where id='"+id+"'";
PreparedStatement ps= db.prepareStatement(q);
ResultSet set=ps.executeQuery();
while(set.next())
{

%>   <br><br><br><br><br>
   
    <div class="container">
    <div class="col-10">
    <h1 class="text-center text-info">Update Form</h1>
<div class="container">

<form action="feedback_List.jsp" method="post">


<div class="col-12">
<label for="name" class="form-label">
id
</label>
<input type="text" placeholder="id" class="form-control" name="id" readonly="readonly" value=<%=set.getString("id") %>>
</div>

<div class="col-12">
<label for="name" class="form-label">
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
</div>

<div class="col-12">
<label for="comment" class="form-label">
Comment
</label>
<textarea type="text" placeholder="Comment" class="form-control" name="comment"></textarea>
</div>


<div class="mt-3">

<button class="btn btn-success btn-sm w-100">Update</button>

</div>
</form>

    <%
}}
catch(Exception e)
{
e.printStackTrace();	
}
    %>
</div>
</div>
</div>

</body>
</html>