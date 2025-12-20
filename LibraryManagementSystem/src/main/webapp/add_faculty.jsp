<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Faculty</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body align="center">

<h2>Add Faculty</h2>

<% 
    // Display message if present
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:green;"><%= msg %></p>
<% 
    } 
%>

<form action="FacilityServlet" method="post">
    <!-- Hidden action to identify operation -->
    <input type="hidden" name="action" value="add">
    Name: <input type="text" name="name" required><br><br>
    Email: <input type="email" name="email" required><br><br>
    Department: <input type="text" name="department" required><br><br>
    <input type="submit" value="Add Faculty">
</form><br>
<a href="DataRetrieval.jsp">View Records</a>

<a href="admin.jsp">Back to Admin</a>


</body>
</div>
</html>