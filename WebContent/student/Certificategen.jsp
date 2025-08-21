 <%@page import="java.sql.*" %>
<%@page import="conn.Conn" %>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="../css/bootstrap.css">
<%@include file="StudentNav.jsp" %>
</head>
<body>
<div class="container">
<br><br>
<div class="card bg-secondary" style="width: 70rem;">

  <div class="card-body">

  <h1 class=" text-center text-black mb="100">DUCAT</h1>
   <%
   String email=(String)session.getAttribute("user").toString();
try{
	
	Connection db= Conn.getCon();
	String q="select * from certificate where email='"+email+"'";
	PreparedStatement ps= db.prepareStatement(q);
	ResultSet rs=ps.executeQuery();
	while(rs.next()){
	%>
	 <h2 class=" text-center text-white">Certificate</h2>
    <p class="text-center text-white "> Certificate of Course Completion</p>
    <h2 class=" text-center text-white" ><%=rs.getString("name") %></h2>
    <h2 class=" text-center text-white"><%=rs.getString("studentid") %></h2>
     <h2 class=" text-center text-white"><%=rs.getString("course") %></h2>
    <h4 class=" text-center text-white">Congratulation you have successfully completed the course</h4><br><br><br>
    <h4 class=" text-white ">Deepak Gupta</h4>
      <img class="rounded mx-auto d-block" src="../img/ducateducation_logo.jpg" width="80px" height="80px" alt="" />
       <h4 class=" text-white text-right">Date</h4>
  </div>
  
</div>
	</div>
	
	<%
	}
}

catch(Exception e)
{e.printStackTrace();}
%>
   

</body>
</html>