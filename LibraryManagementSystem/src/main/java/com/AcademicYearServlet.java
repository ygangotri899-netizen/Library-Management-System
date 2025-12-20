package com;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AcademicYearServlet")
public class AcademicYearServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private String jdbcURL = "jdbc:mysql://localhost:3306/library_db";
    private String jdbcUsername = "root";
    private String jdbcPassword = "root";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("add_academicyear.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addAcademicYear(request, response);
        } else if ("update".equals(action)) {
            updateAcademicYear(request, response);
        } else if ("delete".equals(action)) {
            deleteAcademicYear(request, response);
        } else {
            request.setAttribute("msg", "Invalid action");
            request.getRequestDispatcher("add_acyear.jsp").forward(request, response);
        }
    }

    private Connection getConnection() throws SQLException {
        try { Class.forName("com.mysql.cj.jdbc.Driver"); } 
        catch (ClassNotFoundException e) { e.printStackTrace(); }
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    // ---------------------- ADD ------------------------
    private void addAcademicYear(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String year = request.getParameter("AC_year");

        if (year.isEmpty()) {
            request.setAttribute("msg", "Please enter the academic year!");
            request.getRequestDispatcher("add_acyear.jsp").forward(request, response);
            return;
        }

        String sql = "INSERT INTO AcademicYear (AC_year) VALUES (?)";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, Integer.parseInt(year));
            stmt.executeUpdate();

            request.setAttribute("msg", "Academic Year added successfully!");

        } catch (SQLException e) {
            request.setAttribute("msg", "Error adding Academic Year: " + e.getMessage());
        }

        request.getRequestDispatcher("add_acyear.jsp").forward(request, response);
    }

    // ---------------------- UPDATE ------------------------
    private void updateAcademicYear(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("AC_id");
        String year = request.getParameter("AC_year");

        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "Academic Year ID required for update!");
            request.getRequestDispatcher("update_acyear.jsp").forward(request, response);
            return;
        }

        String sql = "UPDATE AcademicYear SET AC_year=? WHERE AC_id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, Integer.parseInt(year));
            stmt.setInt(2, Integer.parseInt(id));

            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Academic Year updated successfully!");
            else
                request.setAttribute("msg", "No Academic Year found with ID " + id);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error updating Academic Year: " + e.getMessage());
        }

        request.getRequestDispatcher("update_acyear.jsp").forward(request, response);
    }

    // ---------------------- DELETE ------------------------
    private void deleteAcademicYear(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("AC_id");

        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "Academic Year ID required for deletion!");
            request.getRequestDispatcher("delete_acyear.jsp").forward(request, response);
            return;
        }

        String sql = "DELETE FROM AcademicYear WHERE AC_id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, Integer.parseInt(id));
            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Academic Year deleted successfully!");
            else
                request.setAttribute("msg", "No Academic Year found with ID " + id);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error deleting Academic Year: " + e.getMessage());
        }

        request.getRequestDispatcher("delete_acyear.jsp").forward(request, response);
    }
}