<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<title>Update Academic Year</title>
</head>
<body>

<form action="AcademicYearServlet" method="post">
    <input type="hidden" name="action" value="update">

    <%
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <p style="color:green;"><%= msg %></p>
    <% } %>

    <h1>Update Academic Year</h1>

    Academic Year ID: <input type="text" name="AC_id"><br><br>
    Academic Year: <input type="text" name="AC_year"><br><br>

    <button type="submit">Update Academic Year</button>
</form>

<br>
<a href="ACRetrieval.jsp">View Records</a>
<br>
<a href="principal.jsp">Back to Principal</a>

</body>
</div>
</html>