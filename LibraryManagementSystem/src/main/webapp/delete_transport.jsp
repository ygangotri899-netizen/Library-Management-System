<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>delete transport</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body align="center">

<h2>delete transport</h2>

<% 
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:red;"><%= msg %></p>
<% } %>

<form action="TransportServlet" method="post">
    <input type="hidden" name="action" value="delete">

    Faculty ID to Delete: <input type="number" name="id" required><br><br>
    <input type="submit" value="delete transport">
</form>

<br> <a href="transportRetrieval.jsp">View transport</a>

<a href="admin.jsp">Back to Admin</a>

</body>
</div>
</html>