<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<html>

<head>
    <title>View My Attendance</title>
    <link rel="stylesheet" type="text/css" href="Style.css">
</head>

<body>
<div class="container">
    <h2>View My Attendance</h2>

    <form action="view_my_attendance.jsp" method="get">
        Enter Student ID:
        <input type="text" name="student_id" required>
        <input type="submit" value="View Attendance">
    </form>

<%
    String id = request.getParameter("student_id");

    if (id != null && !id.trim().isEmpty()) {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/library_db", "root", "root");

        PreparedStatement ps = conn.prepareStatement(
            "SELECT student_id, currentdate, status FROM attendance WHERE student_id=? ORDER BY currentdate DESC"
        );
        ps.setInt(1, Integer.parseInt(id));

        ResultSet rs = ps.executeQuery();

        boolean found = false;
%>

        <table border="1" cellpadding="10" cellspacing="0">
            <tr>
                <th>Student ID</th>
                <th>Date</th>
                <th>Status</th>
            </tr>

<%
        while (rs.next()) {
            found = true;
%>
            <tr>
                <td><%= rs.getInt("student_id") %></td>
                <td><%= rs.getDate("currentdate") %></td>
                <td><%= rs.getString("status") %></td>
            </tr>
<%
        }

        if (!found) {
%>
            </table>
            <p style="color:red;">No Attendance Records Found for this Student</p>
<%
        } else {
%>
            </table>
<%
        }

        conn.close();
    }
%>

<a href="student.jsp">Back to student</a>
</div>
</body>
</html>