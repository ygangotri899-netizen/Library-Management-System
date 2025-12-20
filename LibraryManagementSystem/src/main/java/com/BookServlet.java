package com;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/BookServlet")
public class BookServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private String jdbcURL = "jdbc:mysql://localhost:3306/books";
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

    // Handle form requests
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addBook(request, response);
        } else if ("update".equals(action)) {
            updateBook(request, response);
        } else if ("delete".equals(action)) {
            deleteBook(request, response);
        } else {
            request.setAttribute("msg", "Invalid action!");
            request.getRequestDispatcher("add_book.jsp").forward(request, response);
        }
    }

    // ------------------------- ADD BOOK -------------------------
    private void addBook(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String quantity = request.getParameter("quantity");

        if (title.isEmpty() || author.isEmpty() || quantity.isEmpty()) {
            request.setAttribute("msg", "Please fill all fields!");
            request.getRequestDispatcher("add_book.jsp").forward(request, response);
            return;
        }

        String sql = "INSERT INTO books (title, author, quantity) VALUES (?, ?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, title);
            stmt.setString(2, author);
            stmt.setInt(3, Integer.parseInt(quantity));

            stmt.executeUpdate();
            request.setAttribute("msg", "Book added successfully!");

        } catch (SQLException e) {
            request.setAttribute("msg", "Error adding book: " + e.getMessage());
        }

        request.getRequestDispatcher("add_book.jsp").forward(request, response);
    }

    // ------------------------- UPDATE BOOK -------------------------
    private void updateBook(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");
        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String quantity = request.getParameter("quantity");

        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "Book ID required for update!");
            request.getRequestDispatcher("update_book.jsp").forward(request, response);
            return;
        }

        String sql = "UPDATE books SET title=?, author=?, quantity=? WHERE id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, title);
            stmt.setString(2, author);
            stmt.setInt(3, Integer.parseInt(quantity));
            stmt.setInt(4, Integer.parseInt(id));

            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Book updated successfully!");
            else
                request.setAttribute("msg", "No book found with ID " + id);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error updating book: " + e.getMessage());
        }

        request.getRequestDispatcher("update_book.jsp").forward(request, response);
    }

    // ------------------------- DELETE BOOK -------------------------
    private void deleteBook(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        if (id == null || id.isEmpty()) {
            request.setAttribute("msg", "Book ID required for deletion!");
            request.getRequestDispatcher("delete_book.jsp").forward(request, response);
            return;
        }

        String sql = "DELETE FROM books WHERE id=?";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, Integer.parseInt(id));
            int rows = stmt.executeUpdate();

            if (rows > 0)
                request.setAttribute("msg", "Book deleted successfully!");
            else
                request.setAttribute("msg", "No book found with ID " + id);

        } catch (SQLException e) {
            request.setAttribute("msg", "Error deleting book: " + e.getMessage());
        }

        request.getRequestDispatcher("delete_book.jsp").forward(request, response);
    }
}