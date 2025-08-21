<%@page import="java.sql.*" %>
<%@page import="conn.Conn" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String name=request.getParameter("name");
String email=request.getParameter("email");
String contact=request.getParameter("contact");
String course=request.getParameter("course");
String branch=request.getParameter("branch");

int amount = 0;
int total_fee = 0;
int zip = 0;
try {
    amount = Integer.parseInt(request.getParameter("amount"));
    total_fee = Integer.parseInt(request.getParameter("total_fee"));
    zip = Integer.parseInt(request.getParameter("zip"));
} catch(Exception ex) {
    out.println("Invalid number input: " + ex.getMessage());
    return;
}

int rem = total_fee - amount;
String address=request.getParameter("address");
String password=request.getParameter("password");
String country=request.getParameter("country");
String city=request.getParameter("city");

try (Connection db = Conn.getCon();
     PreparedStatement ps = db.prepareStatement(
         "INSERT INTO admission(name,email,contact,course,branch,amount,total,rem,address,password,country,city,zip) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)")) {

    ps.setString(1, name);
    ps.setString(2, email);
    ps.setString(3, contact);
    ps.setString(4, course);
    ps.setString(5, branch);
    ps.setInt(6, amount);
    ps.setInt(7,total_fee);
    ps.setInt(8,rem);
    ps.setString(9, address);
    ps.setString(10,password);
    ps.setString(11, country);
    ps.setString(12, city);
    ps.setInt(13, zip);

    int i = ps.executeUpdate();
    response.sendRedirect("Admission_List.jsp");
} catch(Exception e) {
    out.println("Database error: " + e.getMessage());
    e.printStackTrace();
}
%>
