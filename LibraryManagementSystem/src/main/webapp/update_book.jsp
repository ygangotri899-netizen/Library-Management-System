<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
    <title>update book</title>
</head>
<body align="center">

<h2>update book</h2>

<% 
    // Display message if present
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:green;"><%= msg %></p>
<% } %>

<form action="BookServlet" method="post">
    <!-- Hidden action field to indicate update operation -->
    <input type="hidden" name="action" value="update">

    Faculty ID to update: <input type="number" name="id" required><br><br>
    ID: <input type="text" name="id" required><br><br>
    Title: <input type="title" name="title" required><br><br>
    Author: <input type="author" name="quthor" required><br><br>
	Quantity: <input type="text" name="quqntity" required><br><br>
    <input type="submit" value="update Book">
</form>


<br> <a href="BookRetrieval.jsp">View Books</a>

<a href="admin.jsp">Back to Admin</a>

</body>
</div>
</html>