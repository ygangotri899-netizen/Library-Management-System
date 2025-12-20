<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>add book</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body align="center">

<h2>add book</h2>

<% 
    // Display message if present
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:green;"><%= msg %></p>
<% 
    } 
%>

<form action="BookServlet" method="post">
    <!-- Hidden action to identify operation -->
    <input type="hidden" name="action" value="add">
    Title: <input type="title" name="title" required><br><br>
    Author: <input type="text" name="author" required><br><br>
    Quantity: <input type="text" name="quantity" required><br><br>
    <input type="submit" value="Add book">
</form><br>
<a href="BookRetrieval.jsp">View Books</a>

<a href="admin.jsp">Back to Admin</a>


</body>
</div>
</html>