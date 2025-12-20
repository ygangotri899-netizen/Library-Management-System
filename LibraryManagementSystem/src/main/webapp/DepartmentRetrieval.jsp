<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
    <title>User List</title>
</head>
<body align="center">
    <h2>View Details</h2>
    <table border="1"  align="center">
        <tr>
            <th>D ID</th>
            <th>D NAME</th>
            <th>NO OF FACULTIES</th>            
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
                String sql = "SELECT d_id, d_name,no_of_faculty FROM department";
                stmt = conn.prepareStatement(sql);
                rs = stmt.executeQuery();

                while (rs.next()) {
                    int did = rs.getInt("d_id");
                    String dname = rs.getString("d_name");
                    String nofaculty = rs.getString("no_of_faculty");
                    

        %>
                    <tr>
                        <td><%= did %></td>
                        <td><%= dname %></td>
                        <td><%= nofaculty %></td>
                         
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
    <a href="principaljsp">Back to Principal</a>
    
</body>
</div>
</html>