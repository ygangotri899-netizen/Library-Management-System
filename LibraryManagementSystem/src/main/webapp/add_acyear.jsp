<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Academic Year</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body>

<form action="AcademicYearServlet" method="post">
    <input type="hidden" name="action" value="add">

    <%
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <p style="color:green;"><%= msg %></p>
    <% } %>

    <h1>Add Academic Year</h1>

    Academic Year: <input type="text" name="AC_year"><br><br>

    <button type="submit">Add Academic Year</button>
</form>

<br>
<a href="ACRetrieval.jsp">View Records</a>
<br>
<a href="principal.jsp">Back to Principal</a>

</body>
</div>
</html>