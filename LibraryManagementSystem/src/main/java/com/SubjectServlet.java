package com;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SubjectServlet")
public class SubjectServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private String jdbcURL = "jdbc:mysql://localhost:3306/library_db";
    private String jdbcUsername = "root";
    private String jdbcPassword = "root";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("add_subject.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addSubject(request, response);
        } else if ("update".equals(action)) {
            updateSubject(request, response);
        } else if ("delete".equals(action)) {
            deleteSubject(request, response);
        } else {
            request.setAttribute("msg", "Invalid action");
            request.getRequestDispatcher("add_subject.jsp").forward(request, response);
        }
    }

    private Connection getConnection() throws SQLException {
        try { Class.forName("com.mysql.cj.jdbc.Driver"); } 
        catch (ClassNotFoundException e) { e.printStackTrace(); }
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    // ---------------------- ADD ------------------------
    private void addSubject(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("subject_name");
        String deptId = request.getParameter("department_id");

        if (name.isEmpty() || deptId.isEmpty()) {
            request.setAttribute("msg", "Please fill all fields!");
            request.getRequestDispatcher("add_subject.jsp").forward(request, response);
            return;
        }

        String sql = "INSERT INTO Subject (subject_name, department_id) VALUES (?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, name);
            stmt.setInt(2, Integer.parseInt(deptId));
            stmt.executeUpdate();

            request.setAttribute("msg", "Subject added successfully!");

        } catch (SQLException e) {
            request.setAttribute("msg", "Error adding subject: " + e.getMessage());
        }

        request.getRequestDispatcher("add_subject.jsp").forward(request, response);
    }

    // ---------------------- UPDATE ------------------------
    private void updateSubject(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("subject_id");
        String name = request.getParameter("subject_name");
        String deptId = request.getParameter("department_id");
        



        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "Subject ID required for update!");
            request.getRequestDispatcher("update_subject.jsp").forward(request, response);
            return;
        }

        String sql = "UPDATE Subject SET subject_name=?, department_id=? WHERE subject_id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, name);
            stmt.setInt(2, Integer.parseInt(deptId));
            stmt.setInt(3, Integer.parseInt(id));

            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Subject updated successfully!");
            else
                request.setAttribute("msg", "No subject found with ID " + id);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error updating subject: " + e.getMessage());
        }

        request.getRequestDispatcher("update_subject.jsp").forward(request, response);
    }

    // ---------------------- DELETE ------------------------
    private void deleteSubject(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("subject_id");
        

        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "Subject ID required for deletion!");
            request.getRequestDispatcher("delete_subject.jsp").forward(request, response);
            return;
        }

        String sql = "DELETE FROM Subject WHERE subject_id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, Integer.parseInt(id));
            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Subject deleted successfully!");
            else
                request.setAttribute("msg", "No subject found with ID " + id);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error deleting subject: " + e.getMessage());
        }

        request.getRequestDispatcher("delete_subject.jsp").forward(request, response);
    }
}