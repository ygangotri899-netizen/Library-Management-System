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
            <th>Sub ID</th>
            <th>Subject Name</th>
            <th>Dep ID</th>            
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
                String sql = "SELECT subject_id, subject_name, department_id FROM subject";
                stmt = conn.prepareStatement(sql);
                rs = stmt.executeQuery();

                while (rs.next()) {
                    int sid = rs.getInt("subject_id");
                    String sname = rs.getString("subject_name");
                    String did = rs.getString("department_id");
                    

        %>
                    <tr>
                        <td><%= sid %></td>
                        <td><%= sname %></td>
                        <td><%= did %></td>
                        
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