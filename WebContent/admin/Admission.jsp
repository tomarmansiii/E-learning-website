<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admission Form</title>
<link rel="stylesheet" type="text/css" href="../css/bootstrap.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light bg-info">
  <div class="container-fluid">
    <a class="navbar-brand text-light" href="Admindash.jsp">Admin</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent">
      <span class="navbar-toggler-icon"></span>
    </button>
    <a class="navbar-brand text-light" href="Logout.jsp">Logout</a>
  </div>
</nav>

<div class="container-fluid mt-4">
  <div class="row">
    <div class="col-2">
      <div class="list-group">
        <a href="Course_Form.jsp" class="list-group-item list-group-item-action">Java</a>
        <a href="Table.jsp" class="list-group-item list-group-item-action">All Data</a>
        <a href="Student_Reg.jsp" class="list-group-item list-group-item-action">Student_Reg</a>
        <a href="Admission.jsp" class="list-group-item list-group-item-action active">Admission</a>
        <a href="Admission_List.jsp" class="list-group-item list-group-item-action">Admission_List</a>
        <a href="Teacher_Form.jsp" class="list-group-item list-group-item-action">Teacher_Form</a>
        <a href="Teacher_List.jsp" class="list-group-item list-group-item-action">Teacher_List</a>
        <a href="feedback_List.jsp" class="list-group-item list-group-item-action">Feedback_List</a>
      </div>
    </div>

    <div class="col-10">
      <h1 class="text-center text-info">Admission Form</h1>

      <div class="container">
        <form action="admission_process.jsp" method="post">
          <div class="row">
            <div class="col-6">
              <label class="form-label">Name</label>
              <input type="text" placeholder="Name" class="form-control" name="name" required>
            </div>
            <div class="col-6">
              <label class="form-label">Email</label>
              <input type="email" placeholder="Email" class="form-control" name="email" required>
            </div>
          </div>

          <div class="row">
            <div class="col-6">
              <label class="form-label">Contact</label>
              <input type="text" placeholder="Contact" class="form-control" name="contact" required>
            </div>
            <div class="col-6">
              <label class="form-label">Course</label>
              <select class="form-control" name="course" required>
                <option value="select">Select</option>
                <option value="Core java">Core java</option>
                <option value="Java Expert">Java Expert</option>
                <option value="Mern Stack">Mern Stack</option>
                <option value="Mean Stack">Mean Stack</option>
                <option value="Python">Python</option>
                <option value="Android">Android</option>
              </select>
            </div>
          </div>

          <div class="row">
            <div class="col-3">
              <label class="form-label">Branch</label>
              <select class="form-control" name="branch" required>
                <option value="select">Select</option>
                <option value="Noida U.P">Noida U.P</option>
                <option value="Vikas puri Delhi">Vikas Puri Delhi</option>
                <option value="Laxmi Nagar Delhi">Laxmi Nagar</option>
                <option value="Faridabad Haryana">Faridabad Haryana</option>
              </select>
            </div>

            <div class="col-3">
              <label class="form-label">Amount</label>
              <input type="number" placeholder="amount" class="form-control" name="amount" required>
            </div>

            <div class="col-3">
              <label class="form-label">Total Fees</label>
              <input type="number" placeholder="Total Fees" class="form-control" name="total_fee" required>
            </div>

            <div class="col-3">
              <label class="form-label">Remaining Amount</label>
              <input type="number" placeholder="Remaining amount" class="form-control" name="rem" readonly>
            </div>
          </div>

          <div class="row">
            <div class="col-6">
              <label class="form-label">Address</label>
              <textarea rows="1" class="form-control" name="address" required></textarea>
            </div>
            <div class="col-6">
              <label class="form-label">Password</label>
              <input type="password" placeholder="Password(India#$%789)" class="form-control" name="password" required>
            </div>
          </div>

          <div class="row">
            <div class="col-4">
              <label class="form-label">Country</label>
              <input type="text" placeholder="country....." class="form-control" name="country" required>
            </div>
            <div class="col-4">
              <label class="form-label">City</label>
              <input type="text" placeholder="city......" class="form-control" name="city" required>
            </div>
            <div class="col-4">
              <label class="form-label">ZIP</label>
              <input type="text" placeholder="zip...." class="form-control" name="zip" required>
            </div>
          </div>

          <div class="mt-3">
            <button class="btn btn-success btn-sm w-100">Submit</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
