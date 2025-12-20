<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add student</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body align="center">

<h2>Add student</h2>

<% 
    // Display message if present
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:green;"><%= msg %></p>
<% 
    } 
%>

<form action="StudentServlet" method="post">
    <!-- Hidden action to identify operation -->
    <input type="hidden" name="action" value="add">
    Student_name: <input type="text" name="student_name" required><br><br>
    Department: <input type="department" name="department" required><br><br>
   Year_of_study : <input type="text" name="year_of_study" min="1" required><br><br>
    <input type="submit" value="Add student">
</form><br>
<a href="StudentRetrieval.jsp">View student</a>

<a href="admin.jsp">Back to Admin</a>


</body>
</div>
</html>