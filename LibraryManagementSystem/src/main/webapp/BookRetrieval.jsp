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
            <th>ID</th>
            <th>Title</th>
            <th>Author</th>            
            <th>Quantity</th>
        </tr>

        <%
            String jdbcURL = "jdbc:mysql://localhost:3306/books";
            String dbUser = "root";
            String dbPassword = "root";

            Connection conn = null;
            PreparedStatement stmt = null;
            ResultSet rs = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);
                String sql = "SELECT id, title,author, quantity FROM books";
                stmt = conn.prepareStatement(sql);
                rs = stmt.executeQuery();

                while (rs.next()) {
                    int id = rs.getInt("id");
                    String title = rs.getString("title");
                    String author = rs.getString("author");
                    String quantity = rs.getString("quantity");

        %>
                    <tr>
                        <td><%= id %></td>
                        <td><%= title %></td>
                        <td><%= author %></td>
                          <td><%= quantity %></td>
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