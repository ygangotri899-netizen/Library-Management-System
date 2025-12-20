package com;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/StationeryServlet")
public class StationeryServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private String jdbcURL = "jdbc:mysql://localhost:3306/library_db";
    private String jdbcUsername = "root";
    private String jdbcPassword = "root";

    // Database Connection
    private Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addStationery(request, response);
        } else if ("update".equals(action)) {
            updateStationery(request, response);
        } else if ("delete".equals(action)) {
            deleteStationery(request, response);
        } else {
            request.setAttribute("msg", "Invalid action!");
            request.getRequestDispatcher("add_stationery.jsp").forward(request, response);
        }
    }

    // Handle form requests
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addStationery(request, response);
        } else if ("update".equals(action)) {
            updateStationery(request, response);
        } else if ("delete".equals(action)) {
            deleteStationery(request, response);
        } else {
            request.setAttribute("msg", "Invalid action!");
            request.getRequestDispatcher("add_stationery.jsp").forward(request, response);
        }
    }

    // ------------------------- ADD STATIONERY -------------------------
    private void addStationery(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String iname = request.getParameter("item_name");
        String quantity = request.getParameter("quantity");
        String price = request.getParameter("price");

        // Validate inputs that EXIST
        if (iname == null || iname.isEmpty() ||
            quantity == null || quantity.isEmpty() ||
            price == null || price.isEmpty()) {

            request.setAttribute("msg", "Please fill all fields!");
            request.getRequestDispatcher("add_stationery.jsp").forward(request, response);
            return;
        }

        String sql = "INSERT INTO stationery (item_name, quantity, price) VALUES (?, ?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, iname);
            stmt.setString(2, quantity);
            stmt.setString(3, price);

            stmt.executeUpdate();

            request.setAttribute("msg", "Stationery added successfully!");

        } catch (SQLException e) {
            request.setAttribute("msg", "Error adding Stationery: " + e.getMessage());
        }

        request.getRequestDispatcher("add_stationery.jsp").forward(request, response);
    }

    // ------------------------- UPDATE STATIONERY -------------------------
    private void updateStationery(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    	String id = request.getParameter("id");
        String iname = request.getParameter("item_name");
        String quantity = request.getParameter("quantity");
        String price = request.getParameter("price");

        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "Stationery ID required for update!");
            request.getRequestDispatcher("update_stationery.jsp").forward(request, response);
            return;
        }

        String sql = "UPDATE stationery SET item_name=?, quantity=?, price=? WHERE id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

        	stmt.setString(1, iname);
            stmt.setString(2, quantity);
            stmt.setString(3,price);

            stmt.setInt(4, Integer.parseInt(id));


            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Stationery updated successfully!");
            else
                request.setAttribute("msg", "No Stationery found with ID " + id);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error updating Stationery: " + e.getMessage());
        }

        request.getRequestDispatcher("update_stationery.jsp").forward(request, response);
    }

    // ------------------------- DELETE STATIONERY -------------------------
    private void deleteStationery(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "Stationery ID required for deletion!");
            request.getRequestDispatcher("delete_stationery.jsp").forward(request, response);
            return;
        }

        String sql = "DELETE FROM stationery WHERE id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, Integer.parseInt(id));
            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Stationery deleted successfully!");
            else
                request.setAttribute("msg", "No stationery found with ID " + id);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error deleting stationery: " + e.getMessage());
        }

        request.getRequestDispatcher("delete_stationery.jsp").forward(request, response);
    }
}