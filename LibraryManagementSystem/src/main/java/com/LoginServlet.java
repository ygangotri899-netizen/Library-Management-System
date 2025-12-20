package com;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        boolean isValid = false;

        // Role-based authentication check
        if ("Admin".equals(role) && "admin".equals(username) && "admin123".equals(password)) {
            isValid = true;
        } else if ("Principal".equals(role) && "principal".equals(username) && "principal123".equals(password)) {
            isValid = true;
        } else if ("Faculty".equals(role) && "faculty".equals(username) && "faculty123".equals(password)) {
            isValid = true;
        }

        if (isValid) {
            HttpSession session = request.getSession();
            session.setAttribute("username", username);
            session.setAttribute("role", role);

            switch (role) {
                case "Admin":
                    response.sendRedirect("admin.jsp");
                    break;
                case "Principal":
                    response.sendRedirect("principal.jsp");
                    break;
                case "Faculty":
                    response.sendRedirect("faculty.jsp");
                    break;
            }
        } else {
            out.println("<p>Invalid username or password!</p>");
            out.println("<a href='login.jsp'>Try again</a>");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        boolean isValid = false;

        // Role-based authentication check
        if ("Admin".equals(role) && "admin".equals(username) && "admin123".equals(password)) {
            isValid = true;
        } else if ("Principal".equals(role) && "principal".equals(username) && "principal123".equals(password)) {
            isValid = true;
        } else if ("Faculty".equals(role) && "faculty".equals(username) && "faculty123".equals(password)) {
            isValid = true;
        }

        if (isValid) {
            HttpSession session = request.getSession();
            session.setAttribute("username", username);
            session.setAttribute("role", role);

            switch (role) {
                case "Admin":
                    response.sendRedirect("admin.jsp");
                    break;
                case "Principal":
                    response.sendRedirect("principal.jsp");
                    break;
                case "Faculty":
                    response.sendRedirect("faculty.jsp");
                    break;
            }
        } else {
            out.println("<p>Invalid username or password!</p>");
            out.println("<a href='login.jsp'>Try again</a>");
        }
    }
}
