package com;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SessionServlet")
public class SessionServlet extends HttpServlet {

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
            addSession(request, response);
        } else if ("update".equals(action)) {
            updateSession(request, response);
        } else if ("delete".equals(action)) {
            deleteSession(request, response);
        } else {
            request.setAttribute("msg", "Invalid action!");
            request.getRequestDispatcher("add_session.jsp").forward(request, response);
        }
    }

    // Handle POST
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addSession(request, response);
        } else if ("update".equals(action)) {
            updateSession(request, response);
        } else if ("delete".equals(action)) {
            deleteSession(request, response);
        } else {
            request.setAttribute("msg", "Invalid action!");
            request.getRequestDispatcher("add_session.jsp").forward(request, response);
        }
    }

    // ------------------------- ADD SESSION -------------------------
    private void addSession(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String sid = request.getParameter("session_id");
        String stime = request.getParameter("startTime");
        String etime = request.getParameter("EndTime");

        if (sid == null || sid.isEmpty() || stime == null || stime.isEmpty()
                || etime == null || etime.isEmpty()) {
            request.setAttribute("msg", "Please fill all fields!");
            request.getRequestDispatcher("add_session.jsp").forward(request, response);
            return;
        }

        String sql = "INSERT INTO sessions (session_id, StartTime, EndTime) VALUES (?, ?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, Integer.parseInt(sid));
            stmt.setString(2, stime);
            stmt.setString(3, etime);

            stmt.executeUpdate();
            request.setAttribute("msg", "Session added successfully!");

        } catch (SQLException e) {
            request.setAttribute("msg", "Error adding session: " + e.getMessage());
        }

        request.getRequestDispatcher("add_session.jsp").forward(request, response);
    }

    // ------------------------- UPDATE SESSION -------------------------
    private void updateSession(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String sid = request.getParameter("session_id");
        String stime = request.getParameter("startTime");
        String etime = request.getParameter("EndTime");

        if (sid == null || sid.isEmpty()) {
            request.setAttribute("msg", "Session ID required for update!");
            request.getRequestDispatcher("update_session.jsp").forward(request, response);
            return;
        }

        String sql = "UPDATE sessions SET StartTime=?, EndTime=? WHERE session_id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, stime);
            stmt.setString(2, etime);
            stmt.setInt(3, Integer.parseInt(sid));

            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Session updated successfully!");
            else
                request.setAttribute("msg", "No session found with ID " + sid);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error updating session: " + e.getMessage());
        }

        request.getRequestDispatcher("update_session.jsp").forward(request, response);
    }

    // ------------------------- DELETE SESSION -------------------------
    private void deleteSession(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String sid = request.getParameter("session_id");

        if (sid == null || sid.isEmpty()) {
            request.setAttribute("msg", "Session ID required for deletion!");
            request.getRequestDispatcher("delete_session.jsp").forward(request, response);
            return;
        }

        String sql = "DELETE FROM sessions WHERE session_id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, Integer.parseInt(sid));
            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Session deleted successfully!");
            else
                request.setAttribute("msg", "No session found with ID " + sid);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error deleting session: " + e.getMessage());
        }

        request.getRequestDispatcher("delete_session.jsp").forward(request, response);
    }
}