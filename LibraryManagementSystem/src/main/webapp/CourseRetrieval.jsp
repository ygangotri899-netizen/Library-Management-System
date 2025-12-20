<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>User List</title>
</head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
<body align="center">
    <h2>View Details</h2>
    <table border="1"  align="center">
        <tr>
            <th> CID</th>
            <th>Course Name</th>
            <th>Duration</th>            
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
                String sql = "SELECT course_id, course_name, duration FROM course";
                stmt = conn.prepareStatement(sql);
                rs = stmt.executeQuery();

                while (rs.next()) {
                    int cid = rs.getInt("course_id");
                    String cname = rs.getString("course_name");
                    String duration = rs.getString("duration");

        %>
                    <tr>
                        <td><%= cid %></td>
                        <td><%= cname %></td>
                        <td><%= duration %></td>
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
    <a href="principal.jsp">Back to Principal</a>
    
</body>
</div>
</html>