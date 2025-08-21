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
String newpass=request.getParameter("newpass");
String conpass=request.getParameter("conpass");

	if(newpass.equals(conpass))
	{
		try
		{
			Connection db = Conn.getCon();
			String q = "UPDATE admission SET password=? WHERE email=?";
			PreparedStatement ps= db.prepareStatement(q);
			ps.setString(1,newpass);
			ps.setString(2,	email);
			int i=ps.executeUpdate();
			if(i>0)
			{
				session = request.getSession();
				session.setAttribute("user",email);
				response.sendRedirect("passsuccess.jsp");
			}
			
			else
			{
				response.sendRedirect("forgetpass.jsp");
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
	}



%>

</body>
</html>