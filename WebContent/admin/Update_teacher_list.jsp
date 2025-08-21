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
String skills=request.getParameter("skills");
String experience=request.getParameter("experience");
String exemp=request.getParameter("exemp");
String email=request.getParameter("email");
String contact=request.getParameter("contact");
String address=request.getParameter("address");
String zip=request.getParameter("zip");
String country=request.getParameter("country");

int i=0;


try
{
	Connection db = Conn.getCon();
	String q="update teacher set name=?,skills=?,experience=?,exemp=?,email=?,contact=?,address=?,zip=?,country=? where id=?";
	PreparedStatement ps= db.prepareStatement(q);
	ps.setString(1, name);
	ps.setString(2, skills);
	ps.setString(3, experience);
	ps.setString(4, exemp);
	ps.setString(5, email);
	ps.setString(6, contact);
	ps.setString(7, address);
	ps.setString(8,zip);
	ps.setString(9,country);
	ps.setString(10, id);
	i=ps.executeUpdate();
	if(i>0)
	{	
		response.sendRedirect("Teacher_List.jsp");
	}
	else
	{
		response.sendRedirect("Teacher_List.jsp");
	}
}
catch(Exception e)
{e.printStackTrace();
}

%>
</body>
</html>