<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Delete Course</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body>

<form action="CourseServlet" method="post">
    <input type="hidden" name="action" value="delete">

    <% 
        // Display message if present
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <p style="color:green;"><%= msg %></p>
    <% 
        } 
    %>

    <h1>Delete Course</h1>

    Course ID to Delete: <input type="text" name="course_id"><br><br>
    

    <button type="submit">Delete Course</button>
</form>

<br>
<a href="CourseRetrieval.jsp">View Records</a>


<a href="principal.jsp">Back to Principal</a>

</body>
</div>
</html>