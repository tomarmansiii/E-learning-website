 <%@page import="java.sql.*" %>
<%@page import="conn.Conn" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Update Form</title>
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


<div class="container-fluid mt-4">
    <div class="row">
    <div class="col-2">
    <div class="list-group">
  <a href="Course_Form.jsp" class="list-group-item list-group-item-action " aria-current="true">
   Java
  </a>
  <a type="button" href="Table.jsp" class="list-group-item list-group-item-action">All Data</a>
  <a type="button" href="Student_Reg.jsp" class="list-group-item list-group-item-action">Student_Reg</a>
  <a href="Admission.jsp" class="list-group-item list-group-item-action">Admission</a>
   <a href="Admission_List.jsp" class="list-group-item list-group-item-action">Admission_List</a>
  <a type="button" href="Teacher_Form.jsp" class="list-group-item list-group-item-action">Teacher_Form</a>
  <a href="Teacher_List.jsp" class="list-group-item list-group-item-action">Teacher_List</a>
  <a href="feedback_List.jsp" class="list-group-item list-group-item-action">Teacher_List</a>
</div>
</div>

<%
try
{
String id=request.getParameter("id");
Connection db=Conn.getCon();
String q="select * from admission where id='"+id+"'";
PreparedStatement ps= db.prepareStatement(q);
ResultSet set=ps.executeQuery();
while(set.next())
{

%>   
   
    
    <div class="col-10">
    <h1 class="text-center text-info">Update Form</h1>
<div class="container">

<form action="update_admission_list.jsp" method="post">
<div class="row">

<div class="col-4">
<label for="name" class="form-label">
id
</label>
<input type="text" placeholder="id" class="form-control" name="id" readonly="readonly" value=<%=set.getString("id") %>>
</div>

<div class="col-4">
<label for="name" class="form-label">
Name
</label>
<input type="text" placeholder="Name" class="form-control" name="name" value=<%=set.getString("name") %>>
</div>

<div class="col-4">
<label for="email" class="form-label">
Email
</label>
<input type="text" placeholder="Email" class="form-control" name="email" value=<%=set.getString("email") %>>
</div>
</div>

<div class="row">
<div class="col-6">
<label for="contact" class="form-label">
Contact
</label>
<input type="text" placeholder="Contact" class="form-control" name="contact" value=<%=set.getString("contact") %>>
</div>

<div class="col-6">
<label for="course" class="form-label">
Course
</label>
<select class="form-control" name="course" value=<%=set.getString("course") %>>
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
<div class="col-3">
<label for="branch" class="form-label">
Branch
</label>
<select class="form-control" name="branch" value=<%=set.getString("branch") %>>
<option value="select">Select</option>
<option value="Noida U.P">Noida U.P</option>
<option value="Vikas puri Delhi">Vikas Puri Delhi</option>
<option value="Laxmi Nagar Delhi">Laxmi Nagar</option>
<option value="Faridabad Haryana">Faridabad Haryana</option>
</select>
</div>

<div class="col-3">
<label for="amount" class="form-label">
Amount
</label>
<input type="text" placeholder="amount" class="form-control" name="amount" value=<%=set.getString("amount") %>>
</div>

<div class="col-3">
<label for="amount" class="form-label">
Total Fees
</label>
<input type="text" placeholder="Total Fees" class="form-control" name="total" value=<%=set.getString("total") %>>
</div>

<div class="col-3">
<label for="amount" class="form-label">
Remaining Amount
</label>
<input type="text" placeholder="Remaining amount" class="form-control" name="rem" value=<%=set.getString("rem") %>>
</div>
</div>


<div class="row">
<div class="col-6">
<label for="address" class="form-label">Address</label>
<textarea rows="1" cols="1" class="form-control" name="address" value=<%=set.getString("address") %>></textarea>
</div>

<div class="col-6">
<label for="password" class="form-label">
Password
</label>
<input type="password" placeholder="Password(India#$%789)" class="form-control" name="password" class="form-control" value=<%=set.getString("password") %>>
</div>

</div>




<div class="row">
<div class="col-4">
<label for="country" class="form-label">
Country
</label>
<input type="text" placeholder="country....." class="form-control" name="country" value=<%=set.getString("country") %>>
</div>

<div class="col-4">
<label for="city" class="form-label" >
City
</label>
<input type="text" placeholder="city......" class="form-control" name="city" value=<%=set.getString("city") %>>
</div>

<div class="col-4">
<label for="zip" class="form-label">
ZIP
</label>
<input type="text" placeholder="zip...." class="form-control" name="zip" value=<%=set.getString("zip") %>>
</div>
</div>
<div class="mt-3">

<button class="btn btn-success btn-sm w-100">Update</button>

</div>
</form>
</div>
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