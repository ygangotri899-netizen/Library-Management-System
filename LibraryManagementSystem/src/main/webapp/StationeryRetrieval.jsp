<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="Style.css">
<div class="container">
    <title>stationery List</title>
</head>
<body align="center">
    <h2>stationery Details</h2>
    <table border="1"  align="center">
        <tr>
            <th>ID</th>
            <th>Item Name</th>
            <th>Quantity</th>            
            <th>Price</th>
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
                String sql = "SELECT id  ,item_name, quantity, price FROM stationery";
                stmt = conn.prepareStatement(sql);
                rs = stmt.executeQuery();

                while (rs.next()) {
                    int id = rs.getInt("id");
                    String iname = rs.getString("item_name");
                    String quantity = rs.getString("quantity");
                    String price = rs.getString("price");

        %>
                    <tr>
                        <td><%= id %></td>
                        <td><%= iname %></td>
                        <td><%= quantity %></td>
                          <td><%= price %></td>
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