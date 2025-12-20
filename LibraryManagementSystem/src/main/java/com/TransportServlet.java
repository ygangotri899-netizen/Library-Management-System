package com;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/TransportServlet")
public class TransportServlet extends HttpServlet {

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
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addTransport(request, response);
        } else if ("update".equals(action)) {
            updateTransport(request, response);
        } else if ("delete".equals(action)) {
            deleteTransport(request, response);
        } else {
            request.setAttribute("msg", "Invalid action!");
            request.getRequestDispatcher("add_transport.jsp").forward(request, response);
        }
    }

    // ----------------------- ADD TRANSPORT -----------------------
    private void addTransport(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String vehicleType = request.getParameter("vehicle_type");
        String vehicleNumber = request.getParameter("vehicle_number");
        String driverName = request.getParameter("driver_name");

        if (vehicleType == null || vehicleType.trim().isEmpty() ||
            vehicleNumber == null || vehicleNumber.trim().isEmpty() ||
            driverName == null || driverName.trim().isEmpty()) {

            request.setAttribute("msg", "Please fill all fields!");
            request.getRequestDispatcher("add_transport.jsp").forward(request, response);
            return;
        }

        String sql = "INSERT INTO transport (vehicle_type, vehicle_number, driver_name) VALUES (?, ?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, vehicleType);
            stmt.setString(2, vehicleNumber);
            stmt.setString(3, driverName);

            stmt.executeUpdate();
            request.setAttribute("msg", "Transport added successfully!");

        } catch (SQLException e) {
            request.setAttribute("msg", "Error adding transport: " + e.getMessage());
        }

        request.getRequestDispatcher("add_transport.jsp").forward(request, response);
    }

    // ----------------------- UPDATE TRANSPORT -----------------------
    private void updateTransport(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");
        String vehicleType = request.getParameter("vehicle_type");
        String vehicleNumber = request.getParameter("vehicle_number");
        String driverName = request.getParameter("driver_name");

        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "ID is required!");
            request.getRequestDispatcher("update_transport.jsp").forward(request, response);
            return;
        }

        String sql = "UPDATE transport SET vehicle_type=?, vehicle_number=?, driver_name=? WHERE id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, vehicleType);
            stmt.setString(2, vehicleNumber);
            stmt.setString(3, driverName);
            stmt.setInt(4, Integer.parseInt(id));

            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Transport updated successfully!");
            else
                request.setAttribute("msg", "No transport found with ID " + id);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error updating transport: " + e.getMessage());
        }

        request.getRequestDispatcher("update_transport.jsp").forward(request, response);
    }

    // ----------------------- DELETE TRANSPORT -----------------------
    private void deleteTransport(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "ID is required!");
            request.getRequestDispatcher("delete_transport.jsp").forward(request, response);
            return;
        }

        String sql = "DELETE FROM transport WHERE id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, Integer.parseInt(id));
            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Transport deleted successfully!");
            else
                request.setAttribute("msg", "No transport found with ID " + id);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error deleting transport: " + e.getMessage());
        }

        request.getRequestDispatcher("delete_transport.jsp").forward(request, response);
    }
}