<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>delete book</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body align="center">

<h2>delete book</h2>

<% 
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:red;"><%= msg %></p>
<% } %>

<form action="BookServlet" method="post">
    <input type="hidden" name="action" value="delete">

    Book ID to Delete: <input type="number" name="id" required><br><br>
    <input type="submit" value="delete Book">
</form>

<br> <a href="BookRetrieval.jsp">View Books</a>

<a href="admin.jsp">Back to Admin</a>

</body>
</div>
</html>