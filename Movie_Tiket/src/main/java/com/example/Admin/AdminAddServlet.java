package com.example.Admin;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.nio.file.*;
import java.util.List;

@WebServlet("/admin/addAdmin")
public class AdminAddServlet extends HttpServlet {
    private String FILE_PATH;

    @Override
    public void init() throws ServletException {
        FILE_PATH = getServletContext().getRealPath("/WEB-INF/admin.txt");
        File file = new File(FILE_PATH);

        try {
            file.getParentFile().mkdirs();
            if (!file.exists()) {
                boolean created = file.createNewFile();
                System.out.println("Admin file created: " + created);
            }
            if (!file.canWrite()) {
                throw new ServletException("No write permissions for admin.txt");
            }
        } catch (IOException e) {
            throw new ServletException("Error creating admin.txt", e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        // Validate all fields
        if (username == null || email == null || phone == null || password == null || role == null ||
                username.trim().isEmpty() || email.trim().isEmpty() || phone.trim().isEmpty() || password.trim().isEmpty()) {
            response.sendRedirect("add_admin.jsp?error=Empty+fields");
            return;
        }

        // Sanitize inputs
        username = username.trim();
        email = email.trim();
        phone = phone.trim();
        password = password.trim();
        role = role.trim();

        try {
            List<String> lines = Files.readAllLines(Paths.get(FILE_PATH));

            // Check if admin already exists
            for (String line : lines) {
                if (line.isEmpty()) continue;
                String[] parts = line.split(",");
                if (parts.length >= 1 && parts[0].equalsIgnoreCase(username)) {
                    response.sendRedirect("add_admin.jsp?error=Admin+already+exists");
                    return;
                }
            }

            // Append new admin
            try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, true))) {
                String adminEntry = String.join(",", username, password, email, phone, role);
                writer.write(adminEntry);
                writer.newLine();
            }

            response.sendRedirect("admin_list.jsp?success=Admin+added+successfully");
        } catch (IOException e) {
            response.sendRedirect("add_admin.jsp?error=Failed+to+add+admin");
        }
    }
}