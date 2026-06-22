package com.example.auth;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/edit")
public class EditUserServlet extends HttpServlet {
    private String FILE_PATH;

    @Override
    public void init() throws ServletException {
        FILE_PATH = getServletContext().getRealPath("/WEB-INF/users.txt");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String oldUsername = request.getParameter("oldUsername");
        String newUsername = request.getParameter("newUsername");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        if (newUsername == null || email == null || phone == null ||
                newUsername.trim().isEmpty() || email.trim().isEmpty() || phone.trim().isEmpty()) {
            response.sendRedirect("users.jsp?error=Invalid+input");
            return;
        }

        List<String> lines = Files.readAllLines(Paths.get(FILE_PATH), StandardCharsets.UTF_8);
        List<String> updatedLines = new ArrayList<>();

        for (String line : lines) {
            if (line.isEmpty()) continue;
            String[] parts = line.split(",");
            if (parts.length >= 4 && parts[0].equalsIgnoreCase(oldUsername)) {
                updatedLines.add(newUsername + "," + parts[1] + "," + email + "," + phone);
            } else {
                updatedLines.add(line);
            }
        }

        Files.write(Paths.get(FILE_PATH), updatedLines, StandardCharsets.UTF_8);
        response.sendRedirect("users.jsp?success=User+updated");
    }
}
