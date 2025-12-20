<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
    <title>Search Student</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<body>
<div class="container">
    <h2>Search Student</h2>

    <form action="Search_Student.jsp" method="get">
        Enter ID:
        <input type="text" name="student_id">
        <input type="submit" value="Search">
    </form>


<%
    String id = request.getParameter("student_id");

    if (id != null) {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/library_db", "root", "root");

        PreparedStatement ps =
                conn.prepareStatement("SELECT * FROM student WHERE student_id=?");
        ps.setInt(1, Integer.parseInt(id));

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
%>
            <p><b>ID:</b> <%= rs.getInt("student_id") %></p>
            <p><b>Name:</b> <%= rs.getString("student_name") %></p>
<%
        } else {
%>
            <p style="color:red;">Record Not Found</p>
<%
        }
        conn.close();
    }
%>
</div>
</body>
</html>