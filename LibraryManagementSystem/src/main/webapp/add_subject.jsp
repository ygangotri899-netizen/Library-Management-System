<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add subject</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body>

<form action="SubjectServlet" method="post">
    <input type="hidden" name="action" value="add">

    <% 
        // Display message if present
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <p style="color:green;"><%= msg %></p>
    <% 
        } 
    %>

    <h1>Add subject</h1>

     
    Subject Name: <input type="text" name="subject_name"><br><br>
   department id : <input type="text" name="department_id"><br><br>
  			

    <button type="submit">Add subject</button>
</form>

<br>
<a href="SubjectRetrieval.jsp">View records</a>


<a href="principal.jsp">Back to Principal</a>

</body>
</div>
</html>