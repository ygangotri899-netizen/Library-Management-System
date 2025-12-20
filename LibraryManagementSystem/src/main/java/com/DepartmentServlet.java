package com;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DepartmentServlet")
public class DepartmentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private String jdbcURL = "jdbc:mysql://localhost:3306/library_db";
    private String jdbcUsername = "root";
    private String jdbcPassword = "root";

    // Redirect GET to add page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("add_department.jsp").forward(request, response);
    }

    // Handle POST actions
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addDepartment(request, response);
        } else if ("update".equals(action)) {
            updateDepartment(request, response);
        } else if ("delete".equals(action)) {
            deleteDepartment(request, response);
        } else {
            request.setAttribute("msg", "Invalid action");
            request.getRequestDispatcher("add_department.jsp").forward(request, response);
        }
    }

    // Get DB connection
    private Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) { e.printStackTrace(); }
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    // ---------------------- ADD ------------------------
    private void addDepartment(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String department = request.getParameter("d_name");
        String faculty = request.getParameter("no_of_faculty");

        if (department.isEmpty() || faculty.isEmpty()) {
            request.setAttribute("msg", "Please fill all fields!");
            request.getRequestDispatcher("add_department.jsp").forward(request, response);
            return;
        }

        String sql = "INSERT INTO Department (d_name, No_of_faculty) VALUES (?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, department);
            stmt.setInt(2, Integer.parseInt(faculty));
            stmt.executeUpdate();

            request.setAttribute("msg", "Department added successfully!");

        } catch (SQLException e) {
            request.setAttribute("msg", "Error adding department: " + e.getMessage());
        }

        request.getRequestDispatcher("add_department.jsp").forward(request, response);
    }

    // ---------------------- UPDATE ------------------------
    private void updateDepartment(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");
        String department = request.getParameter("d_name");
        String faculty = request.getParameter("no_of_faculty");

        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "Department ID required for update!");
            request.getRequestDispatcher("update_department.jsp").forward(request, response);
            return;
        }

        String sql = "UPDATE Department SET d_name=?, No_of_faculty=? WHERE d_id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, department);
            stmt.setString(2, faculty);
            stmt.setInt(3, Integer.parseInt(id));

            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Department updated successfully!");
            else
                request.setAttribute("msg", "No department found with ID " + id);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error updating department: " + e.getMessage());
        }

        request.getRequestDispatcher("update_department.jsp").forward(request, response);
    }

    // ---------------------- DELETE ------------------------
    private void deleteDepartment(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("d_id");

        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "Department ID required for deletion!");
            request.getRequestDispatcher("delete_department.jsp").forward(request, response);
            return;
        }

        String sql = "DELETE FROM Department WHERE d_id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, Integer.parseInt(id));
            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Department deleted successfully!");
            else
                request.setAttribute("msg", "No department found with ID " + id);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error deleting department: " + e.getMessage());
        }

        request.getRequestDispatcher("delete_department.jsp").forward(request, response);
    }
}