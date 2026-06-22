package com.example.auth;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final String FILE_PATH = "/WEB-INF/users.txt";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get form inputs
        String emailInput = request.getParameter("email");
        String passwordInput = request.getParameter("password");

        // Validate inputs
        if (emailInput == null || passwordInput == null ||
                emailInput.trim().isEmpty() || passwordInput.trim().isEmpty()) {
            response.sendRedirect("signin.jsp?error=Missing+credentials");
            return;
        }

        emailInput = emailInput.trim();
        passwordInput = passwordInput.trim();

        // Get real path of users.txt
        String realPath = getServletContext().getRealPath(FILE_PATH);
        if (realPath == null) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "User data file not found.");
            return;
        }

        Path filePath = Paths.get(realPath);
        if (!Files.exists(filePath)) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "User file does not exist.");
            return;
        }

        try {
            List<String> lines = Files.readAllLines(filePath, StandardCharsets.UTF_8);
            boolean authenticated = false;

            for (String line : lines) {
                String[] parts = line.trim().split(",");
                if (parts.length == 4) {
                    String username = parts[0].trim();
                    String password = parts[1].trim();
                    String email = parts[2].trim();
                    String phone = parts[3].trim();

                    // Check if email and password match
                    if (email.equalsIgnoreCase(emailInput) && password.equals(passwordInput)) {
                        // Login success: create session and store all details
                        HttpSession session = request.getSession();
                        session.setAttribute("username", username);
                        session.setAttribute("password", password); // optional, usually not stored
                        session.setAttribute("email", email);
                        session.setAttribute("phone", phone);

                        response.sendRedirect("home.jsp");
                        authenticated = true;
                        break;
                    }
                }
            }

            if (!authenticated) {
                response.sendRedirect("signin.jsp?error=Invalid+login");
            }
        } catch (IOException e) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error reading user data.");
        }
    }
}
