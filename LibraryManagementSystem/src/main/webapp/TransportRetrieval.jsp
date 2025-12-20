<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
    <title>Transport List</title>
</head>
<body align="center">
    <h2>Transport Details</h2>
    <table border="1" align="center">
        <tr>
            <th>ID</th>
            <th>Vehicle Type</th>
            <th>Vehicle Number</th>
            <th>Driver Name</th>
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

                // FIXED SQL
                String sql = "SELECT id, vehicle_type, vehicle_number, driver_name FROM transport";
                stmt = conn.prepareStatement(sql);
                rs = stmt.executeQuery();

                while (rs.next()) {
                    int id = rs.getInt("id");
                    String vtype = rs.getString("vehicle_type");
                    String vnum = rs.getString("vehicle_number");
                    String dname = rs.getString("driver_name");
        %>

        <tr>
            <td><%= id %></td>
            <td><%= vtype %></td>
            <td><%= vnum %></td>
            <td><%= dname %></td>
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