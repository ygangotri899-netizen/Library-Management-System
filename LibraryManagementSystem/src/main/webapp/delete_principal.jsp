<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
    <title>delete principal</title>
</head>
<body align="center">

<h2>delete principal</h2>

<% 
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:red;"><%= msg %></p>
<% } %>

<form action="PrincipalServlet" method="post">
    <input type="hidden" name="action" value="delete">

    principal ID to Delete: <input type="number" name="id" required><br><br>
    <input type="submit" value="delete principal">
</form>

<br> <a href="PrincipalRetrieval.jsp">View principal</a>

<a href="admin.jsp">Back to principal</a>

</body>
</div>
</html>