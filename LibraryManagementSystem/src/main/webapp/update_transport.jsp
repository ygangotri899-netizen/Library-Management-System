<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Update Transport</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body>

<form action="TransportServlet" method="post">
    <input type="hidden" name="action" value="update">

    <h1>Update Transport</h1>

    <% 
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <p style="color:green;"><%= msg %></p>
    <% } %>

    Transport ID: <input name="id"><br><br>
    Vehicle Type: <input name="vehicle_type"><br><br>
    Vehicle Number: <input name="vehicle_number"><br><br>
    Driver Name: <input name="driver_name"><br><br>

    <button type="submit">Update Transport</button>
</form>
<br>
<a href=TransportRetrieval.jsp>View Details</a>

<a href=admin.jsp>Back to Admin</a>


</body>
</div>
</html>