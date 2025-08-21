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
try
{
	Connection db=Conn.getCon();
	String del="delete from admission where id='"+id+"'";
	PreparedStatement ps= db.prepareStatement(del);	
	int i=ps.executeUpdate();
	if(i>0)
	{
		response.sendRedirect("Admission_List.jsp");
	}
	else
	{
		out.print("Error");
		RequestDispatcher rd=request.getRequestDispatcher("Delete_Course.jsp");
		rd.include(request,response);
	}
}
catch(Exception e)
{e.printStackTrace();}
%>
</body>
</html>
