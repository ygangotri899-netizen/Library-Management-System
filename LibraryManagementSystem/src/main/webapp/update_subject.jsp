<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<title>Update Student</title>
</head>
<body align="center">

<h2>Update Student</h2>

<%
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:blue;"><%= msg %></p>
<%
    }
%>

<form action="SubjectServlet" method="post">
    <input type="hidden" name="action" value="update">

    Subject ID: <input type="number" name="subject_id" required><br><br>
    Subject Name: <input type="text" name="subject_name" required><br><br>
    Department id: <input type="text" name="department_id" required><br><br>
     
    
     <input type="submit" value="Update Subject">
</form><br>

<a href="SubjectRetrieval.jsp">View Records</a><br><br>
<a href="Principal.jsp">Back to Principal</a>

</body>
</div>
</html>