<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Stationery</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body align="center">

<h2>Add Stationery Item</h2>

<%
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:green;"><%= msg %></p>
<%
    }
%>

<form action="StationeryServlet" method="post">

    <input type="hidden" name="action" value="add">

    Item Name: <input type="text" name="item_name" required><br><br>
    Quantity: <input type="number" name="quantity" required><br><br>
    Price: <input type="text" name="price"><br><br>

    <input type="submit" value="Add Stationery">
</form>

<br>
<a href="StationeryRetrieval.jsp">View Stationery Records</a><br><br>
<a href="admin.jsp">Back to Admin</a>

</body>
</div>
</html>