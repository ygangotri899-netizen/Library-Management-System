<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Department</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body>

<form action="DepartmentServlet" method="post">
    <input type="hidden" name="action" value="add">

    <%
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <p style="color:green;"><%= msg %></p>
    <% } %>

    <h1>Add Department</h1>

    Department Name: <input type="text" name="d_name"><br><br>
    No Of Faculty: <input type="text" name="no_of_faculty"><br><br>

    <button type="submit">Add Department</button>
</form>

<br>
<a href="DepartmentRetrieval.jsp">View Records</a><br>

<a href="principal.jsp">Back to Principal</a>

</body>
</div>
</html>