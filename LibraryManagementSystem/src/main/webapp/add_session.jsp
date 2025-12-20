<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Session</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body>

<form action="SessionServlet" method="post">
    <input type="hidden" name="action" value="add">

    <%
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <p style="color:green;"><%= msg %></p>
    <% } %>

    <h1>Add Session</h1>

    Session ID: <input type="text" name="session_id"><br><br>
    Start Time: <input type="text" name="startTime"><br><br>
    End Time: <input type="text" name="EndTime"><br><br>

    <button type="submit">Add Session</button>
</form>
<a href="SessionRetrieval.jsp">View Records</a>

<br>
<a href="principal.jsp">Back to Principal</a>

</body>
</div>
</html>