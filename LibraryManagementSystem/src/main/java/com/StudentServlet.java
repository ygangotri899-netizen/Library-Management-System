package com;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/StudentServlet")
public class StudentServlet extends HttpServlet {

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

    // Handle form actions
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addStudent(request, response);
        } else if ("update".equals(action)) {
            updateStudent(request, response);
        } else if ("delete".equals(action)) {
            deleteStudent(request, response);
        } else {
            request.setAttribute("msg", "Invalid action!");
            request.getRequestDispatcher("add_student.jsp").forward(request, response);
        }
    }

    // ------------------------- ADD STUDENT -------------------------
    private void addStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("student_name");
        String dept = request.getParameter("department");
        String year = request.getParameter("year_of_study");

        if (name.isEmpty() || dept.isEmpty() || year.isEmpty()) {
            request.setAttribute("msg", "Please fill all fields!");
            request.getRequestDispatcher("add_student.jsp").forward(request, response);
            return;
        }

        String sql = "INSERT INTO student (student_name, department, year_of_study) VALUES (?, ?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, name);
            stmt.setString(2, dept);
            stmt.setInt(3, Integer.parseInt(year));

            stmt.executeUpdate();
            request.setAttribute("msg", "Student added successfully!");

        } catch (SQLException e) {
            request.setAttribute("msg", "Error adding student: " + e.getMessage());
        }

        request.getRequestDispatcher("add_student.jsp").forward(request, response);
    }

    // ------------------------- UPDATE STUDENT -------------------------
    private void updateStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("student_id");
        String name = request.getParameter("student_name");
        String dept = request.getParameter("department");
        String year = request.getParameter("year_of_study");

        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "Student ID required for update!");
            request.getRequestDispatcher("update_student.jsp").forward(request, response);
            return;
        }

        String sql = "UPDATE student SET student_name=?, department=?, year_of_study=? WHERE student_id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, name);
            stmt.setString(2, dept);
            stmt.setInt(3, Integer.parseInt(year));
            stmt.setInt(4, Integer.parseInt(id));

            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Student updated successfully!");
            else
                request.setAttribute("msg", "No student found with ID " + id);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error updating student: " + e.getMessage());
        }

        request.getRequestDispatcher("update_student.jsp").forward(request, response);
    }

    // ------------------------- DELETE STUDENT -------------------------
    private void deleteStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("student_id");

        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "Student ID required for deletion!");
            request.getRequestDispatcher("delete_student.jsp").forward(request, response);
            return;
        }

        String sql = "DELETE FROM students WHERE student_id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, Integer.parseInt(id));
            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Student deleted successfully!");
            else
                request.setAttribute("msg", "No student found with ID " + id);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error deleting student: " + e.getMessage());
        }

        request.getRequestDispatcher("delete_student.jsp").forward(request, response);
    }
}