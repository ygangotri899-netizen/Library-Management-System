<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<title>Update department</title>
</head>
<body>

<form action="DepartmentServlet" method="post">
    <input type="hidden" name="action" value="update">

    <h1>Update Department</h1>

    <% 
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <p style="color:green;"><%= msg %></p>
    <% } %>
   Did: <input type="number" name="d_id" required><br><br>
    DName: <input type="text" name="d_name" required><br><br>
    No of Faculty: <input type="text" name="no_of_faculty" required><br><br>
    
   

    <button type="submit">Update department</button>
</form>
<br>
<a href=DepartmentRetrieval.jsp>View records</a>

<a href=principal.jsp>Back to principal</a>


</body>
</div>
</html>