<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>E-Learning</title>
<link rel="stylesheet" type="text/css" href="../css/bootstrap.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light bg-info">
  <div class="container-fluid">
    <a class="navbar-brand text-light" href="AdminDash.jsp">Admin</a>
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
        <a href="Course_Form.jsp" class="list-group-item list-group-item-action active">Java</a>
        <a href="Table.jsp" class="list-group-item list-group-item-action">All Data</a>
        <a href="Student_Reg.jsp" class="list-group-item list-group-item-action">Student_Reg</a>
        <a href="Admission.jsp" class="list-group-item list-group-item-action">Admission</a>
        <a href="Admission_List.jsp" class="list-group-item list-group-item-action">Admission_List</a>
        <a href="Teacher_Form.jsp" class="list-group-item list-group-item-action">Teacher_Form</a>
        <a href="Teacher_List.jsp" class="list-group-item list-group-item-action">Teacher_List</a>
      </div>
    </div>

    <div class="col-10">
      <h2 class="text-center text-info">Add Course</h2>

      <form action="CourseData.jsp" method="post">
        <div class="row">
          <div class="col-6">
            <label for="course" class="form-label">Course Title</label>
            <select class="form-control" name="course" required>
              <option value="">Select</option>
              <option value="Core java">Core java</option>
              <option value="Java Expert">Java Expert</option>
              <option value="Mern Stack">Mern Stack</option>
              <option value="Mean Stack">Mean Stack</option>
              <option value="Python">Python</option>
              <option value="Android">Android</option>
            </select>
          </div>

          <div class="col-6">
            <label for="description" class="form-label">Description</label>
            <textarea rows="2" cols="2" class="form-control" name="description" required></textarea>
          </div>
        </div>

        <div class="row mt-3">
          <div class="col-6">
            <label for="month" class="form-label">Duration (Month)</label>
            <select class="form-control" name="month" required>
              <option value="">Select</option>
              <option value="6 months">6 months</option>
              <option value="4 months">4 months</option>
              <option value="2 months">2 months</option>
              <option value="8 months">8 months</option>
              <option value="5 months">5 months</option>
            </select>
          </div>

          <div class="col-6">
            <label for="fees" class="form-label">Fees</label>
            <input type="number" name="fees" placeholder="Fees" class="form-control" required>
          </div>
        </div>

        <div class="row mt-3">
          <div class="col-6">
            <label for="project" class="form-label">Project</label>
            <select class="form-control" name="project" required>
              <option value="">Select</option>
              <option value="Mini project">Mini project</option>
              <option value="Major project">Major project</option>
            </select>
          </div>

          <div class="col-6">
            <label for="trainer" class="form-label">Trainer</label>
            <select class="form-control" name="trainer" required>
              <option value="">Select</option>
              <option value="Deepak Gupta">Deepak Gupta</option>
              <option value="Aman">Aman</option>
              <option value="Suresh">Suresh</option>
              <option value="Ankit Sharma">Ankit Sharma</option>
            </select>
          </div>
        </div>

        <div class="mt-3">
          <button class="btn btn-success btn-sm w-100" type="submit">Add Course</button>
        </div>
      </form>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
