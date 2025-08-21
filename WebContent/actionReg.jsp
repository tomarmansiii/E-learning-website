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
String name=request.getParameter("name");
String email=request.getParameter("email");
String contact=request.getParameter("contact");
String course=request.getParameter("course");
String branch=request.getParameter("branch");
String amount=request.getParameter("amount");
int am = Integer.parseInt(amount);
String address=request.getParameter("address");
String country=request.getParameter("country");
String city=request.getParameter("city");
String zip=request.getParameter("zip");
int z = Integer.parseInt(zip);
int i=0;
try
{
	Connection db = Conn.getCon();
	String q="insert into reg(name,email,contact,course,branch,amount,address,country,city,zip) values(?,?,?,?,?,?,?,?,?,?)";
	PreparedStatement ps= db.prepareStatement(q);
	ps.setString(1, name);
	ps.setString(2, email);
	ps.setString(3, contact);
	ps.setString(4, course);
	ps.setString(5, branch);
	ps.setInt(6, am);
	ps.setString(7, address);
	ps.setString(8, country);
	ps.setString(9, city);
	ps.setInt(10, z);
	i=ps.executeUpdate();
	if(i>0)
	{	
		response.sendRedirect("Online_Reg.jsp?msg=valid");
	}
}
catch(Exception e)
{e.printStackTrace();
}

%>
</body>
</html>