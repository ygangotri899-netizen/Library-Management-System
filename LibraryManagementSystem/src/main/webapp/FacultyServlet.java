package com;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/FacilityServlet")
public class FacultyServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database connection info
    private String jdbcURL = "jdbc:mysql://localhost:3306/library_db";
    private String jdbcUsername = "root";
    private String jdbcPassword = "root";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Default: forward to Add Faculty page
        request.getRequestDispatcher("add_faculty.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addFaculty(request, response);
        } else if ("update".equals(action)) {
            updateFaculty(request, response);
        } else if ("delete".equals(action)) {
            deleteFaculty(request, response);
        } else {
            request.setAttribute("msg", "Invalid action");
            request.getRequestDispatcher("add_faculty.jsp").forward(request, response);
        }
    }

    // --- Database Connection ---
    private Connection getConnection() throws SQLException {
        try { Class.forName("com.mysql.cj.jdbc.Driver"); } 
        catch (ClassNotFoundException e) { e.printStackTrace(); }
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    // --- Add Faculty ---
    private void addFaculty(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String department = request.getParameter("department");

        if (name.isEmpty() || email.isEmpty() || department.isEmpty()) {
            request.setAttribute("msg", "Please fill all fields");
            request.getRequestDispatcher("add_faculty.jsp").forward(request, response);
            return;
        }

        String sql = "INSERT INTO faculty (name, email, department) VALUES (?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, name);
            stmt.setString(2, email);
            stmt.setString(3, department);
            stmt.executeUpdate();

            request.setAttribute("msg", "Faculty added successfully!");
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("msg", "Error adding faculty: " + e.getMessage());
        }
        request.getRequestDispatcher("add_faculty.jsp").forward(request, response);
    }

    // --- Update Faculty ---
    private void updateFaculty(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String department = request.getParameter("department");

        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "Faculty ID required for update");
            request.getRequestDispatcher("update_faculty.jsp").forward(request, response);
            return;
        }

        String sql = "UPDATE faculty SET name=?, email=?, department=? WHERE id=?";
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, name);
            stmt.setString(2, email);
            stmt.setString(3, department);
            stmt.setInt(4, Integer.parseInt(id));

            int rows = stmt.executeUpdate();
            if (rows > 0)
                request.setAttribute("msg", "Faculty updated successfully!");
            else
                request.setAttribute("msg", "No faculty found with ID " + id);

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("msg", "Error updating faculty: " + e.getMessage());
        }
        request.getRequestDispatcher("update_faculty.jsp").forward(request, response);
    }

    // --- Delete Faculty ---
    private void deleteFaculty(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String id = request.getParameter("id");

        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "Faculty ID required for deletion");
            request.getRequestDispatcher("delete_faculty.jsp").forward(request, response);
            return;
        }

        String sql = "DELETE FROM faculty WHERE id=?";
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, Integer.parseInt(id));
            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Faculty deleted successfully!");
            else
                request.setAttribute("msg", "No faculty found with ID " + id);

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("msg", "Error deleting faculty: " + e.getMessage());
        }
        request.getRequestDispatcher("delete_faculty.jsp").forward(request, response);
    }
}