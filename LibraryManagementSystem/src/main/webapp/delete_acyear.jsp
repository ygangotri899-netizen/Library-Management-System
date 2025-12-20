<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Delete Academic Year</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body>

<form action="AcademicYearServlet" method="post">
    <input type="hidden" name="action" value="delete">

    <%
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <p style="color:red;"><%= msg %></p>
    <% } %>

    <h1>Delete Academic Year</h1>

    Academic Year ID: <input type="text" name="AC_id"><br><br>

    <button type="submit">Delete Academic Year</button>
</form>

<br>
<a href="ACRetrieval.jsp">View Records</a>
<br>
<a href="principal.jsp">Back to Principal</a>

</body>
</div>
</html>