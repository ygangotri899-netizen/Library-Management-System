<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - Library Management System</title>
</head>
<style>
body {
      background: url("images/login2.jpg") no-repeat center center fixed;
      background-size: cover;
      font-family: Arial, sans-serif;
      color: black;
     
}</style>

<body align="
center">
<h1>Login to Library Management System</h1>

<form action="LoginServlet" method="post">
    <label>Username:</label>
    <input type="text" name="username"><br><br>

    <label>Password:</label>
    <input type="password" name="password"><br><br>

    <label>Select Role:</label>
    <select name="role">
        <option value="Admin">Admin</option>
        <option value="Principal">Principal</option>
        <option value="Faculty">Faculty</option>
        <option value="Student">Student</option>
    </select><br><br>

    <input type="submit" value="Login">
</form>

<p><a href="index.jsp">Back to Home</a></p>
</body>
</html>