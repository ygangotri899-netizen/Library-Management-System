<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
    <title>Update student</title>
</head>
<body align="center">

<h2>Update student</h2>

<% 
    // Display message if present
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:green;"><%= msg %></p>
<% } %>

<form action="StudentServlet" method="post">
    <!-- Hidden action field to indicate update operation -->
    <input type="hidden" name="action" value="update">

    Faculty ID to Update: <input type="number" name="id" required><br><br>
     Student_id: <input type="text" name="student_id" required><br><br>
     Student_name: <input type="text" name="student_name" required><br><br>
    Department: <input type="text" name="department" required><br><br>
    Year_of_study: <input type="text" name="year_of_study" min="1"required><br><br>

    <input type="submit" value="Update student">
</form>


<br> <a href="StudentRetrieval.jsp">View Records</a>

<a href="admin.jsp">Back to Admin</a>

</body>
</div>
</html>