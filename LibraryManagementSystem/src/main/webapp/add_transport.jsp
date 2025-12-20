<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Add Transport</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body>

<form action="TransportServlet" method="post">
    <input type="hidden" name="action" value="add">

    <h1>Add Transport</h1>

    <% 
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <p style="color:green;"><%= msg %></p>
    <% } %>

    Vehicle Type: <input name="vehicle_type"><br><br>
    Vehicle Number: <input name="vehicle_number"><br><br>
    Driver Name: <input name="driver_name"><br><br>

    <button type="submit">Add Transport</button>
</form>
<br>
<a href=TransportRetrieval.jsp>View Details</a>

<a href=admin.jsp>Back to Admin</a>

</body>
</div>
</html>