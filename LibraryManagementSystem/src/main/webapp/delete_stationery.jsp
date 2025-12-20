<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>delete stationery</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body align="center">

<h2>delete stationery</h2>

<% 
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:red;"><%= msg %></p>
<% } %>

<form action="StationeryServlet" method="post">
    <input type="hidden" name="action" value="delete">

    stationery ID to Delete: <input type="number" name="id" required><br><br>
    <input type="submit" value="delete stationery">
</form>

<br> <a href="StationeryRetrieval.jsp">View stationery</a>

<a href="admin.jsp">Back to Admin</a>

</body>
</div>
</html>