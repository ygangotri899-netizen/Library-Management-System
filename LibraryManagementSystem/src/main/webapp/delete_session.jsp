<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Delete Session</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body>

<form action="SessionServlet" method="post">
    <input type="hidden" name="action" value="delete">

    <%
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <p style="color:red;"><%= msg %></p>
    <% } %>

    <h1>Delete Session</h1>

    Session ID: <input type="text" name="session_id"><br><br>

    <button type="submit">Delete Session</button>
</form>
<a href="SessionRetrieval.jsp">View Records</a>


<br>
<a href="principal.jsp">Back to Principal</a>

</body>
</div>
</html>