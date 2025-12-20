<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
    <title>User student</title>
</head>
<body align="center">
    <h2>Student Details</h2>
    <table border="1"  align="center">
        <tr>
            <th>Student ID</th>
            <th>Student Name</th>
            <th>Department</th>            
            <th>Year Of Study</th>
        </tr>

        <%
            String jdbcURL = "jdbc:mysql://localhost:3306/library_db";
            String dbUser = "root";
            String dbPassword = "root";

            Connection conn = null;
            PreparedStatement stmt = null;
            ResultSet rs = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);
                String sql = "SELECT student_id,student_name,Department , year_of_study FROM student";
                stmt = conn.prepareStatement(sql);
                rs = stmt.executeQuery();

                while (rs.next()) {
                    int sid = rs.getInt("student_id");
                    String sname = rs.getString("student_name");
                    String department = rs.getString("department");
                    String yofstudy = rs.getString("year_of_study");

        %>
                  <tr>
                        <td><%= sid %></td>
                        <td><%= sname %></td>
                        <td><%= department%></td>
                          <td><%= yofstudy %></td>
                                            </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='4'>Error: " + e.getMessage() + "</td></tr>");
            } finally {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            }
        %>
    </table>
    <br>
    <a href="admin.jsp">Back to Admin</a>
    
</body>
</div>
</html>