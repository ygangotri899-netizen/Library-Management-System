<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Update Course</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body>

<form action="CourseServlet" method="post">
    <input type="hidden" name="action" value="update">

    <% 
        // Display message if present
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <p style="color:green;"><%= msg %></p>
    <% 
        } 
    %>

    <h1>Update Course</h1>

    Course ID to Update: <input type="text" name="course_id"><br><br>
    New Course Name: <input type="text" name="course_name"><br><br>
     NewDuration: <input type="text" name="duration"><br><br>
    

    <button type="submit">Update Course</button>
</form>

<br>
<a href="CourseRetrieval.jsp">View Records</a>


<a href="principal.jsp">Back to Principal</a>

</body>
</div>
</html>