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
<h3 class="text-center">Admission List</h3>
<div class="container mt-5">
    <div class="row">
    <div class="col-2">
    <div class="list-group">
  <a href="Course_Form.jsp" class="list-group-item list-group-item-action active" aria-current="true">
   Java
  </a>
  <a href="Table.jsp" class="list-group-item list-group-item-action">All Data</a>
  <a href="Student_Reg.jsp" class="list-group-item list-group-item-action">Student_Reg</a>
  <a href="Admission.jsp" class="list-group-item list-group-item-action">Admission</a>
   <a href="Admission_List.jsp" class="list-group-item list-group-item-action">Admission_List</a>
  <a href="Teacher_Form.jsp" class="list-group-item list-group-item-action">Teacher</a>
    <a href="Teacher_List.jsp" class="list-group-item list-group-item-action">Teacher_List</a>

</div>
    </div>
    
    <div class="col-10">
    <table class="table table-bordered table-hover">
  <thead>
    <tr>
      <th scope="col">id</th>
      <th scope="col">name</th>
      <th scope="col">contact</th>
      <th scope="col">course</th>
      <th scope="col">branch</th>
      <th scope="col">Paid_amount</th>
      <th scope="col">total</th>
      <th scope="col">rem</th>
      <th scope="col">address</th>
      <th scope="col">password</th>
      <th scope="col">country</th>
      <th scope="col">city</th>
      <th scope="col">Action</th>
    </tr>
  </thead>
  <tbody>
   <%
try{
	
	Connection db= Conn.getCon();
	String q="select * from admission";

	PreparedStatement ps= db.prepareStatement(q);
	ResultSet rs=ps.executeQuery();
	while(rs.next()){
	%>
	<tr>
	<td><%=rs.getString("id") %></td>
	<td><%=rs.getString("name") %></td>
	<td><%=rs.getString("contact") %></td>
	<td><%=rs.getString("course") %></td>
	<td><%=rs.getString("branch") %></td>
	<td><%=rs.getString("amount") %></td>
	<td><%=rs.getString("total") %></td>
	<td><%=rs.getString("rem") %></td>
	<td><%=rs.getString("address") %></td>
	<td><%=rs.getString("password") %></td>
	<td><%=rs.getString("country") %></td>
	<td><%=rs.getString("city") %></td>
	<td>
	<a href="Delete_Admission.jsp?id=<%=rs.getString("id") %>"type="button" class="btn btn-warning btn-sm mb-2">Delete</a>
	<a href="Update_Admission.jsp?id=<%=rs.getString("id") %>"type="button" class="btn btn-success btn-sm">Update</a>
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
    </div>


</body>
</html>