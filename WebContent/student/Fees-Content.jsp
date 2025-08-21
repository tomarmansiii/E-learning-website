 <%@page import="java.sql.*" %>
<%@page import="conn.Conn" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
<%@include file="StudentNav.jsp" %>
</head>
<body>
<div class="container">
<table class="table table-bordered mt-4">
  <thead class="text-center">
    <tr>
      <th scope="col">Name</th>
      <th scope="col">Branch</th>
      <th scope="col">Course</th>
      <th scope="col">Total_Fees</th>
      <th scope="col">Remaining</th>
    </tr>
  </thead>
<%
String email=(String)session.getAttribute("user").toString();
try{
	Connection db=Conn.getCon();
	String q= "select * from admission where email='"+email+"'";
	PreparedStatement ps= db.prepareStatement(q);
	ResultSet set = ps.executeQuery();
	while(set.next())
	{
		
	%>
	
  <tbody>
    <tr>
      <th scope="row"><%=set.getString("name") %></th>
      <th scope="row"><%=set.getString("branch") %></th>
      <th scope="row"><%=set.getString("course") %></th>
      <th scope="row"><%=set.getString("total") %></th>
      <th scope="row"><%=set.getString("rem") %></th>
            

    </tr>
   
  
	<%
	}
}
catch(Exception e)
{
e.printStackTrace();	
}
%>
</tbody>
</table>
</div> 
</body>
</html>