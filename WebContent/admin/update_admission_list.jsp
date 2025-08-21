 <%@page import="java.sql.*" %>
<%@page import="conn.Conn" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
String id=request.getParameter("id");
String name=request.getParameter("name");
String email=request.getParameter("email");
String contact=request.getParameter("contact");
String course=request.getParameter("course");
String branch=request.getParameter("branch");
String amount=request.getParameter("amount");
int am = Integer.parseInt(amount);
String total=request.getParameter("total");
int totalfee = Integer.parseInt(total);
int rem = totalfee-am;
String address=request.getParameter("address");
String password=request.getParameter("password");
String country=request.getParameter("country");
String city=request.getParameter("city");
String zip=request.getParameter("zip");
int z = Integer.parseInt(zip);
int i=0;


try
{
	Connection db = Conn.getCon();
	String q="update admission set name=?,email=?,contact=?,course=?,branch=?,amount=?,total=?,rem=?,address=?,password=?,country=?,city=?,zip=? where id=?";
	PreparedStatement ps= db.prepareStatement(q);
	ps.setString(1, name);
	ps.setString(2, email);
	ps.setString(3, contact);
	ps.setString(4, course);
	ps.setString(5, branch);
	ps.setInt(6, am);
	ps.setInt(7,totalfee);
	ps.setInt(8,rem);
	ps.setString(9, address);
	ps.setString(10,password);
	ps.setString(11, country);
	ps.setString(12, city);
	ps.setInt(13, z);
	ps.setString(14, id);
	i=ps.executeUpdate();
	if(i>0)
	{	
		response.sendRedirect("Admission_List.jsp");
	}
	else
	{
		response.sendRedirect("Update_Admission.jsp");
	}
}
catch(Exception e)
{e.printStackTrace();
}

%>
</body>
</html>