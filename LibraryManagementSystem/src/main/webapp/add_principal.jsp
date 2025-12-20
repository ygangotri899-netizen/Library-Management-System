<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add principal</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body align="center">

<h2>Add principal Item</h2>

<%
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:green;"><%= msg %></p>
<%
    }
%>

<form action="PrincipalServlet" method="post">

    <input type="hidden" name="action" value="add">

    Name: <input type="text" name="name" required><br><br>
    Email: <input type="text" name="email" required><br><br>
    Department: <input type="text" name="department"><br><br>

    <input type="submit" value="Add principal">
</form>

<br>
<a href="PrincipalRetrieval.jsp">View principal Records</a><br><br>
<a href="admin.jsp">Back to principal</a>

</body>
</div>
</html>