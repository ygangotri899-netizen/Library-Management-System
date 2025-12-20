package com;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/CourseServlet")
public class CourseServlet extends HttpServlet {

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

    // Handle GET
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addCourse(request, response);
        } else if ("update".equals(action)) {
            updateCourse(request, response);
        } else if ("delete".equals(action)) {
            deleteCourse(request, response);
        } else {
            request.setAttribute("msg", "Invalid action!");
            request.getRequestDispatcher("add_course.jsp").forward(request, response);
        }
    }

    // Handle POST
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addCourse(request, response);
        } else if ("update".equals(action)) {
            updateCourse(request, response);
        } else if ("delete".equals(action)) {
            deleteCourse(request, response);
        } else {
            request.setAttribute("msg", "Invalid action!");
            request.getRequestDispatcher("add_course.jsp").forward(request, response);
        }
    }

    // ------------------------- ADD COURSE -------------------------
    private void addCourse(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String cid = request.getParameter("course_id");
        String cname = request.getParameter("course_name");
        String duration = request.getParameter("duration");

        if (cid == null || cid.isEmpty() || cname.isEmpty() || duration.isEmpty()) {
            request.setAttribute("msg", "Please fill all fields!");
            request.getRequestDispatcher("add_course.jsp").forward(request, response);
            return;
        }

        String sql = "INSERT INTO course (course_id, course_name, duration) VALUES (?, ?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, Integer.parseInt(cid));
            stmt.setString(2, cname);
            stmt.setString(3, duration);

            stmt.executeUpdate();
            request.setAttribute("msg", "Course added successfully!");

        } catch (SQLException e) {
            request.setAttribute("msg", "Error adding course: " + e.getMessage());
        }

        request.getRequestDispatcher("add_course.jsp").forward(request, response);
    }

    // ------------------------- UPDATE COURSE -------------------------
    private void updateCourse(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String cid = request.getParameter("course_id");
        String cname = request.getParameter("course_name");
        String duration = request.getParameter("duration");

        if (cid == null || cid.isEmpty()) {
            request.setAttribute("msg", "Course ID required for update!");
            request.getRequestDispatcher("update_course.jsp").forward(request, response);
            return;
        }

        String sql = "UPDATE course SET course_name=?, duration=? WHERE course_id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, cname);
            stmt.setString(2, duration);
            stmt.setInt(3, Integer.parseInt(cid));

            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Course updated successfully!");
            else
                request.setAttribute("msg", "No course found with ID " + cid);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error updating course: " + e.getMessage());
        }

        request.getRequestDispatcher("update_course.jsp").forward(request, response);
    }

    // ------------------------- DELETE COURSE -------------------------
    private void deleteCourse(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String cid = request.getParameter("course_id");

        if (cid == null || cid.isEmpty()) {
            request.setAttribute("msg", "Course ID required for deletion!");
            request.getRequestDispatcher("delete_course.jsp").forward(request, response);
            return;
        }

        String sql = "DELETE FROM course WHERE course_id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, Integer.parseInt(cid));
            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Course deleted successfully!");
            else
                request.setAttribute("msg", "No course found with ID " + cid);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error deleting course: " + e.getMessage());
        }

        request.getRequestDispatcher("delete_course.jsp").forward(request, response);
    }
}