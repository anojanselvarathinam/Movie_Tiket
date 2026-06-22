package com.example.Admin;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.nio.file.*;
import java.util.*;

@WebServlet("/admin/login")
public class AdminLoginServlet extends HttpServlet {
    private String FILE_PATH;

    @Override
    public void init() throws ServletException {
        FILE_PATH = getServletContext().getRealPath("/WEB-INF/admin.txt");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Validate inputs
        if (email == null || password == null || email.trim().isEmpty() || password.trim().isEmpty()) {
            response.sendRedirect("login.jsp?error=Email+and+password+are+required");
            return;
        }

        email = email.trim().toLowerCase(); // Normalize email case
        password = password.trim();

        try {
            List<String> lines = Files.readAllLines(Paths.get(FILE_PATH));
            boolean authenticated = false;
            String username = "";
            String role = "";

            for (String line : lines) {
                String[] parts = line.split(",");
                if (parts.length >= 5 && parts[2].equalsIgnoreCase(email)) {
                    if (parts[1].equals(password)) {
                        authenticated = true;
                        username = parts[0];
                        role = parts[4];
                        break;
                    } else {
                        // Email exists but password is wrong
                        response.sendRedirect("login.jsp?error=Invalid+password&email=" + email);
                        return;
                    }
                }
            }

            if (authenticated) {
                HttpSession session = request.getSession();
                session.setAttribute("adminUsername", username);
                session.setAttribute("adminEmail", email);
                session.setAttribute("adminRole", role);
                session.setMaxInactiveInterval(30 * 60); // 30 minutes

                // Set cookie for remember me
                if (request.getParameter("remember") != null) {
                    Cookie emailCookie = new Cookie("adminEmail", email);
                    emailCookie.setMaxAge(7 * 24 * 60 * 60); // 1 week
                    emailCookie.setHttpOnly(true);
                    emailCookie.setSecure(true); // For HTTPS only
                    response.addCookie(emailCookie);
                }

                response.sendRedirect("admin_dashboard.jsp");
            } else {
                response.sendRedirect("login.jsp?error=Email+not+registered");
            }
        } catch (IOException e) {
            response.sendRedirect("login.jsp?error=Login+failed");
        }
    }
}