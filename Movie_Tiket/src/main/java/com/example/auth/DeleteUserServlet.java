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

@WebServlet("/admin/delete")
public class DeleteUserServlet extends HttpServlet {
    private String FILE_PATH;

    @Override
    public void init() throws ServletException {
        FILE_PATH = getServletContext().getRealPath("/WEB-INF/users.txt");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");

        if (username == null || username.trim().isEmpty()) {
            response.sendRedirect("users.jsp?error=Invalid+user");
            return;
        }

        List<String> lines = Files.readAllLines(Paths.get(FILE_PATH), StandardCharsets.UTF_8);
        List<String> updatedLines = new ArrayList<>();

        for (String line : lines) {
            if (line.isEmpty()) continue;
            String[] parts = line.split(",");
            if (parts.length >= 4 && !parts[0].equalsIgnoreCase(username)) {
                updatedLines.add(line);
            }
        }

        Files.write(Paths.get(FILE_PATH), updatedLines, StandardCharsets.UTF_8);
        response.sendRedirect("users.jsp?success=User+deleted");
    }
}
