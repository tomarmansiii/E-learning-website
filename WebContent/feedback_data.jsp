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
String trainer= request.getParameter("trainer");
String email= request.getParameter("email");
String comment= request.getParameter("comment");

try{
	Connection db=Conn.getCon();
	String ins="insert into feedback (trainer, email,comment)value(?,?,?)";
	PreparedStatement ps= db.prepareStatement(ins);
	ps.setString(1,trainer);
	ps.setString(2,email);
	ps.setString(3,comment); 
	
	int i=ps.executeUpdate();
	 
if(i>0)
	{
		response.sendRedirect("index_home.jsp");
	}
else
{
out.print("something went wrong");
RequestDispatcher rd=request.getRequestDispatcher("feedback.jsp");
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