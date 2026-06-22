package com.example.Admin;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.nio.file.*;
import java.util.*;

@WebServlet("/admin/editAdmin")
public class AdminEditServlet extends HttpServlet {
    private String FILE_PATH;

    @Override
    public void init() throws ServletException {
        FILE_PATH = getServletContext().getRealPath("/WEB-INF/admin.txt");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");

        try {
            List<String> lines = Files.readAllLines(Paths.get(FILE_PATH));
            for (String line : lines) {
                if (line.startsWith(username + ",")) {
                    String[] parts = line.split(",");
                    if (parts.length >= 5) {
                        request.setAttribute("username", parts[0]);
                        request.setAttribute("email", parts[2]);
                        request.setAttribute("phone", parts[3]);
                        request.setAttribute("role", parts[4]);
                        break;
                    }
                }
            }

            RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/edit_admin.jsp");
            dispatcher.forward(request, response);
        } catch (IOException e) {
            response.sendRedirect("admin_list.jsp?error=Failed+to+load+admin");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String role = request.getParameter("role");

        try {
            List<String> lines = Files.readAllLines(Paths.get(FILE_PATH));
            List<String> updatedLines = new ArrayList<>();

            for (String line : lines) {
                if (line.startsWith(username + ",")) {
                    String[] parts = line.split(",");
                    if (parts.length >= 5) {
                        // Keep original password, update other fields
                        String updatedLine = String.join(",",
                                username,
                                parts[1], // original password
                                email,
                                phone,
                                role
                        );
                        updatedLines.add(updatedLine);
                    }
                } else {
                    updatedLines.add(line);
                }
            }

            Files.write(Paths.get(FILE_PATH), updatedLines);
            response.sendRedirect("admin_list.jsp?success=Admin+updated+successfully");
        } catch (IOException e) {
            response.sendRedirect("edit_admin.jsp?username=" + username + "&error=Failed+to+update+admin");
        }
    }
}