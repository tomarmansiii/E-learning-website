<%@page import="java.sql.*" %>
<%@page import="conn.Conn" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<html>
<head>
<meta charset="UTF-8">
<title>All Courses</title>
<link rel="stylesheet" type="text/css" href="../css/bootstrap.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light bg-info">
  <div class="container-fluid">
    <a class="navbar-brand text-light" href="AdminDash.jsp">Admin</a>
    <a class="navbar-brand text-light" href="Logout.jsp">Logout</a>
  </div>
</nav>

<div class="mt-5 container-fluid">
  <div class="row">
    <div class="col-2">
      <div class="list-group">
        <a href="Course_Form.jsp" class="list-group-item list-group-item-action active">Java</a>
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
      <h1 class="text-center text-info mb-4">All Courses</h1>
      <table class="table table-bordered table-hover">
        <thead>
          <tr>
            <th>Id</th>
            <th>Title</th>
            <th>Description</th>
            <th>Duration</th>
            <th>Fees</th>
            <th>Project</th>
            <th>Trainer</th>
          </tr>
        </thead>
        <tbody>
          <%
            try (Connection db = Conn.getCon();
                 PreparedStatement ps = db.prepareStatement("SELECT * FROM course");
                 ResultSet rs = ps.executeQuery()) {

                if(!rs.isBeforeFirst()) {
                    out.println("<tr><td colspan='7' class='text-center text-danger'>No Courses Available</td></tr>");
                }

                while(rs.next()) {
          %>
          <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("course title") %></td>
            <td><%= rs.getString("description") %></td>
            <td><%= rs.getString("month") %></td>
            <td><%= rs.getString("fees") %></td>
            <td><%= rs.getString("project") %></td>
            <td><%= rs.getString("trainer") %></td>
          </tr>
          <%
                }
            } catch(Exception e) {
                out.println("<tr><td colspan='7' class='text-center text-danger'>Error: " + e.getMessage() + "</td></tr>");
                e.printStackTrace();
            }
          %>
        </tbody>
      </table>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>



