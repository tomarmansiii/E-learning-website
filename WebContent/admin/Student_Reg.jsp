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
<nav class="navbar navbar-expand-lg navbar-light bg-info">
  <div class="container-fluid">
    <a class="navbar-brand text-light" href="Admindash.jsp">Admin</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
      
    </button>
     <a class="navbar-brand text-light" href="Logout.jsp">Logout</a>
    </div>
    
    </nav>

<h4 class="text-center"> Online Registration Form</h4>
<div class="container mt-5">
    <div class="row">
    <div class="col-1.5">
    <div class="list-group">
  <a href="Course_Form.jsp" class="list-group-item list-group-item-action active" aria-current="true">
   Java
  </a>
  <a href="Table.jsp" class="list-group-item list-group-item-action">All Data</a>
  <a href="Student_Reg.jsp" class="list-group-item list-group-item-action">Student_Reg</a>
  <a href="Admission.jsp" class="list-group-item list-group-item-action">Admission</a>
   <a href="Admission_List.jsp" class="list-group-item list-group-item-action">Admission_List</a>
  <a href="Teacher_Form.jsp" class="list-group-item list-group-item-action">Teacher</a>
      <a href="feedback_List.jsp" class="list-group-item list-group-item-action">Feedback_List</a>
  

</div>
    </div>
    <div class="col-10">
	

<table class="table table-bordered table-hover">
  <thead>
    <tr>
      <th scope="col">id</th>
      <th scope="col">name</th>
      <th scope="col">email</th>
      <th scope="col">contact</th>
      <th scope="col">course</th>
      <th scope="col">branch</th>
      <th scope="col">address</th>
      <th scope="col">country</th>
      <th scope="col">city</th>
      <th scope="col">zip</th>
      <th scope="col">Action</th>
    </tr>
  </thead>
  <tbody>
   <%
try{
	
	Connection db= Conn.getCon();
	String q="select * from reg";
	PreparedStatement ps= db.prepareStatement(q);
	ResultSet rs=ps.executeQuery();
	while(rs.next()){
	%>
	<tr>
	<td><%=rs.getString("id") %></td>
	<td><%=rs.getString("name") %></td>
	<td><%=rs.getString("email") %></td>
	<td><%=rs.getString("contact") %></td>
	<td><%=rs.getString("course") %></td>
	<td><%=rs.getString("branch") %></td>
	<td><%=rs.getString("address") %></td>
	<td><%=rs.getString("country") %></td>
	<td><%=rs.getString("city") %></td>
	<td><%=rs.getString("zip") %></td>
	<td>
	<a href="Delete_Reg.jsp?id=<%=rs.getString("id") %>"type="button" class="btn btn-warning btn-sm">Delete</a>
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