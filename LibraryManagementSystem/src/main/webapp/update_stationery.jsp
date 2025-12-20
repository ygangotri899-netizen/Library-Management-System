<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Update Stationery</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body>

<form action="StationeryServlet" method="post">
    <input type="hidden" name="action" value="update">

    <h1>Update Stationery</h1>

    <% 
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <p style="color:green;"><%= msg %></p>
    <% } %>
Item ID: <input type="number" name="id" required><br><br>
    New Item Name: <input type="text" name="item_name" required><br><br>
    New Quantity: <input type="number" name="quantity" required><br><br>
    New Price: <input type="text" name="price"><br><br>
   

    <button type="submit">Update stationery</button>
</form>
<br>
<a href=StationeryRetrieval.jsp>View stationery</a>

<a href=admin.jsp>Back to Admin</a>


</body>
</div>
</html>