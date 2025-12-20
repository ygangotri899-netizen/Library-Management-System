<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
    <title>Update Faculty</title>
</head>
<body align="center">

<h2>Update Faculty</h2>

<% 
    // Display message if present
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:green;"><%= msg %></p>
<% } %>

<form action="FacilityServlet" method="post">
    <!-- Hidden action field to indicate update operation -->
    <input type="hidden" name="action" value="update">

    Faculty ID to Update: <input type="number" name="id" required><br><br>
    New Name: <input type="text" name="name" required><br><br>
    New Email: <input type="email" name="email" required><br><br>
    New Department: <input type="text" name="department" required><br><br>

    <input type="submit" value="Update Faculty">
</form>


<br> <a href="DataRetrieval.jsp">View Records</a>

<a href="admin.jsp">Back to Admin</a>

</body>
</div>
</html>