<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
    <title>Delete Faculty</title>
</head>
<body align="center">

<h2>Delete Faculty</h2>

<% 
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:red;"><%= msg %></p>
<% } %>

<form action="FacilityServlet" method="post">
    <input type="hidden" name="action" value="delete">

    Faculty ID to Delete: <input type="number" name="id" required><br><br>
    <input type="submit" value="Delete Faculty">
</form>

<br> <a href="DataRetrieval.jsp">View Records</a>

<a href="admin.jsp">Back to Admin</a>

</body>
</div>
</html>