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
String name= request.getParameter("name");
String studentid= request.getParameter("studentid");
String email= request.getParameter("email");
String contact= request.getParameter("contact");
String course= request.getParameter("course");
String centre= request.getParameter("centre");
String sdate= request.getParameter("sdate");
String edate= request.getParameter("edate");

try{
	Connection db=Conn.getCon();
	String ins="insert into certificate (name, studentid,email, contact,course, centre,sdate,edate)value(?,?,?,?,?,?,?,?)";
	PreparedStatement ps= db.prepareStatement(ins);
	ps.setString(1,name);
	ps.setString(2,studentid);
	ps.setString(3,email);
	ps.setString(4,contact);
	ps.setString(5,course);
	ps.setString(6,centre);
	ps.setString(7,sdate);
	ps.setString(8,edate);
	int i=ps.executeUpdate();
	 
if(i>0)
	{
		response.sendRedirect("certificate_submit.jsp");
	}
else
{
out.print("something went wrong");
RequestDispatcher rd=request.getRequestDispatcher("Certificate.jsp");
rd.include(request,response);
}
}
catch(Exception e)
{
e.printStackTrace();	
}
%>
</body>
</html>