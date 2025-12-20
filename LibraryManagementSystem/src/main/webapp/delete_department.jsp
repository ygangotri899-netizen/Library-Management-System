<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
    <title>delete department</title>
</head>
<body align="center">

<h2>delete department</h2>

<% 
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:red;"><%= msg %></p>
<% } %>

<form action="DepartmentServlet" method="post">
    <input type="hidden" name="action" value="delete">

    department ID to Delete: <input type="number" name="d_id" required><br><br>
    <input type="submit" value="delete department">
</form>

<br> <a href="DepartmentRetrieval.jsp">View records</a>

<a href="principal.jsp">Back to principal</a>

</body>
</div>
</html>