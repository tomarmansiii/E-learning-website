 <%@page import="java.sql.*" %>
<%@page import="conn.Conn" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
<%@ include file="Navbar.jsp" %>
</head>
<body>
<br><br><br><br><br>
<h1 class="text-center text-info">Feedback Details</h1>
<div class="container">
 <div class="col-10">
    <table class="table table-bordered table-hover">
  <thead>
    <tr>
      <th scope="col">id</th>
      <th scope="col">Name</th>
      <th scope="col">Student Id</th>
      <th scope="col">Email</th>
      <th scope="col">Contact</th>
      <th scope="col">Course</th>
      <th scope="col">Centre</th>
      <th scope="col">Start Date</th>
      <th scope="col">End Date</th>
      <th scope="col">Action</th>
    </tr>
  </thead>
  <tbody>
   <%
try{
	
	Connection db= Conn.getCon();
	String q="select * from certificate";

	PreparedStatement ps= db.prepareStatement(q);
	ResultSet rs=ps.executeQuery();
	while(rs.next()){
	%>
	<tr>
	<td><%=rs.getString("id") %></td>
	<td><%=rs.getString("name") %></td>
	<td><%=rs.getString("studentid") %></td>
	<td><%=rs.getString("email") %></td>
	<td><%=rs.getString("contact") %></td>
	<td><%=rs.getString("course") %></td>
	<td><%=rs.getString("centre") %></td>
	<td><%=rs.getString("sdate") %></td>
	<td><%=rs.getString("edate") %></td>
	

	<td>
	<a href="delete_feedback.jsp?id=<%=rs.getString("id") %>"type="button" class="btn btn-warning btn-sm ">Delete</a>
	<a href="feedback_update.jsp?id=<%=rs.getString("id") %>"type="button" class="btn btn-success btn-sm">Update</a>
	</td>

	</tr>
	<%
	}}
	catch(Exception e)
   {
		e.printStackTrace();
   }
%>
	

  </tbody>
 
</table>
    </div>
    </div>
</body>
</html>