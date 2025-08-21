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
String skill= request.getParameter("skill");
String experience= request.getParameter("experience");
String exemp= request.getParameter("exemp");
String email= request.getParameter("email");
String contact= request.getParameter("contact");
String address= request.getParameter("address");
String zip= request.getParameter("zip");
String country= request.getParameter("country");
try{
	Connection db=Conn.getCon();
	String ins="insert into teacher (name, skills,experience, exemp,email, contact,address,zip,country)value(?,?,?,?,?,?,?,?,?)";
	PreparedStatement ps= db.prepareStatement(ins);
	ps.setString(1,name);
	ps.setString(2,skill);
	ps.setString(3,experience);
	ps.setString(4,exemp);
	ps.setString(5,email);
	ps.setString(6,contact);
	ps.setString(7,address);
	ps.setString(8,zip);
	ps.setString(9,country);
	int i=ps.executeUpdate();
	 
if(i>0)
	{
		response.sendRedirect("Teacher_List.jsp");
	}
else
{
out.print("something went wrong");
RequestDispatcher rd=request.getRequestDispatcher("Teacher_Form.jsp");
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