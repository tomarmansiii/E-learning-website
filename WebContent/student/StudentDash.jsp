<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<%@include file="StudentNav.jsp" %>
</head>
<body>
<%
String email=(String)session.getAttribute("user").toString();
%>
<h4 style="text-align:center;">Welcome
<%=email %>
</h4>
</body>
</html>