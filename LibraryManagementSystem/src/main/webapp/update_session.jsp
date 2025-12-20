<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Update Session</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body>

<form action="SessionServlet" method="post">
    <input type="hidden" name="action" value="update">

    <%
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <p style="color:green;"><%= msg %></p>
    <% } %>

    <h1>Update Session</h1>

    Session ID (required): <input type="text" name="session_id"><br><br>
    New Start Time: <input type="text" name="startTime"><br><br>
    New End Time: <input type="text" name="EndTime"><br><br>

    <button type="submit">Update Session</button>
</form>
<a href="SessionRetrieval.jsp">View Records</a>

<br>
<a href="principal.jsp">Back to Principal</a>

</body>
</div>
</html>