<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
    <title>Delete student</title>
</head>
<body align="center">

<h2>Delete student</h2>

<% 
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:red;"><%= msg %></p>
<% } %>

<form action="StudentServlet" method="post">
    <input type="hidden" name="action" value="delete">

    Student Id to Delete: <input type="number" name="student_id" required><br><br>
    <input type="submit" value="Delete student">
</form>

<br> <a href="StudentRetrieval.jsp">View Records</a>

<a href="admin.jsp">Back to Admin</a>

</body>
</div>
</html>