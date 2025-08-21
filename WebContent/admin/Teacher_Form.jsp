<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Teacher_Form</title>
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



<div class="container">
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
        <a href="feedback_List.jsp" class="list-group-item list-group-item-action">Feedback_List</a>
    

</div>
    </div>

<div class="col-10">
				<h1 class="text-center text-info">Teacher Details</h1>
				
				
				<div class="container">
				<form action="Teacher_Data.jsp" method="post">
				<div class="row">
				<div class="col-6">
				<label for="name" class="form-label">
				Name
				</label>
				<input type="text" placeholder="Name" class="form-control" name="name">
				</div>
				
				<div class="col-6">
				<label for="skill" class="form-label">
				Skills
				</label>
				<input type="text" placeholder="Skills" class="form-control" name="skill">
				</div>
				</div>
				
				
				<div class="row">
				<div class="col-6">
				<label for="experience" class="form-label">
				Experience
				</label>
				<select class="form-control" name="experience">
				<option value="select">Select</option>
				<option value="Fresher">Fresher</option>
				<option value="1-2 Years">1-2 Years</option>
				<option value="3-4 Years">3-4 Years</option>
				<option value="5-6 Years">5-6 Years</option>
				<option value="9-10 Years">9-10 Years</option>
				</select>
				</div>
				
				<div class="col-6">
				<label for="exemp" class="form-label">Ex-Employee</label>
				<input type="text" placeholder="Ex-Employee" class="form-control" name="exemp">
				</div>
				</div>
				
				
				<div class="mb-3">
				<label for="email" class="form-label">
				E-Mail
				</label>
				<input type="text" placeholder="Email" class="form-control" name="email">
				</div>
				
				<div class="mb-3">
				<label for="contact" class="form-label">
				Contact
				</label>
				<input type="text" placeholder="Contact" class="form-control" name="contact">
				</div>
				<div class="row">
				<div class="col-4 mb-3">
				<label for="address" class="form-label">
				Address
				</label>
				<textarea type="text" placeholder="address" class="form-control" name="address"></textarea>
				</div>
				
				<div class="col-4 mb-1">
				<label for="zip" class="form-label">
				Zip code
				</label>
				<input type="text" placeholder="Zip" class="form-control" name="zip">
				</div>
				
				<div class="col-4 ">
				<label for="address" class="form-label">
				Country
				</label>
				<input type="text" placeholder="country" class="form-control" name="country">
				</div>
				
				</div>
				<div class="mb-3">
				<button class="btn btn-success btn-sm w-100">Add</button>
				
				</div>
				</form>
				</div>
</div>
</div>
</div>
</body>
</html>