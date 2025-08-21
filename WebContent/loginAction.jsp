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
String email=request.getParameter("email");
String pass=request.getParameter("pass");

if(email.equals("admin@gmail.com") && pass.equals("12345"))
{
	session = request.getSession();
	session.setAttribute("email",email);
	response.sendRedirect("admin/Admindash.jsp");
}
int i=0;

try
{
	Connection db = Conn.getCon();
	String q ="select * from admission where email=? and password=?";
	PreparedStatement ps= db.prepareStatement(q);
	ps.setString(1,email);
	ps.setString(2,pass);
	ResultSet rs=ps.executeQuery();
	if(rs.next())
	{
		session = request.getSession();
		session.setAttribute("user",email);
		response.sendRedirect("student/StudentDash.jsp");
	}
	
	else
	{
		response.sendRedirect("Login.jsp");
	}
}
catch(Exception e)
{
	e.printStackTrace();
}

%>

</body>
</html>