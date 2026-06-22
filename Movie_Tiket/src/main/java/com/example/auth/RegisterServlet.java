package com.example.auth;

import java.io.*;
import java.nio.file.*;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private String FILE_PATH;

    @Override
    public void init() throws ServletException {
        FILE_PATH = getServletContext().getRealPath("/WEB-INF/users.txt");
        File file = new File(FILE_PATH);

        try {
            // Create parent directories if they don't exist
            file.getParentFile().mkdirs();
            if (!file.exists()) {
                boolean created = file.createNewFile();
                System.out.println("Users file created: " + created);
            }
            if (!file.canWrite()) {
                throw new ServletException("No write permissions for users.txt");
            }
        } catch (IOException e) {
            throw new ServletException("Error creating users.txt", e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String phoneno = request.getParameter("pno");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Validate all fields
        if (username == null || phoneno == null || email == null || password == null ||
                username.trim().isEmpty() || phoneno.trim().isEmpty() || email.trim().isEmpty() || password.trim().isEmpty()) {
            response.sendRedirect("register.jsp?error=Empty+fields");
            return;
        }

        // Sanitize inputs (basic example)
        username = username.trim();
        phoneno = phoneno.trim();
        email = email.trim();
        password = password.trim();

        // Read existing users
        try {
            List<String> lines = Files.readAllLines(Paths.get(FILE_PATH));
            for (String line : lines) {
                if (line.isEmpty()) continue; // Skip empty lines

                String[] parts = line.split(",");
                if (parts.length >= 1 && parts[0].equalsIgnoreCase(username)) {
                    response.sendRedirect("signin.jsp?error=User+already+exists");
                    return;
                }
                // You might also want to check for duplicate email or phone number
            }

            // Append new user to file with all information
            try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, true))) {
                writer.write(String.join(",", username, password, email, phoneno));
                writer.newLine();
                // writer.flush() is automatically called when closing the try-with-resources block
            }

            response.sendRedirect("signin.jsp?success=Registered+successfully");
        } catch (IOException e) {
            response.sendRedirect("signin.jsp?error=Registration+failed");
        }
    }
}