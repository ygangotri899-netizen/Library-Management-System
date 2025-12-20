<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<title>Update principal</title>
</head>
<body>

<form action="PrincipalServlet" method="post">
    <input type="hidden" name="action" value="update">

    <h1>Update principal</h1>

    <% 
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <p style="color:green;"><%= msg %></p>
    <% } %>
Item ID: <input type="number" name="id" required><br><br>
    Name: <input type="text" name="name" required><br><br>
    Email: <input type="text" name="email" required><br><br>
    Department: <input type="text" name="department"><br><br>
   

    <button type="submit">Update principal</button>
</form>
<br>
<a href=PrincipalRetrieval.jsp>View principal</a>

<a href=admin.jsp>Back to principal</a>


</body>
</div>
</html>