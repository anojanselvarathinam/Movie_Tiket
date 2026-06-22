package com.example.Admin;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.nio.file.*;
import java.util.*;

@WebServlet("/admin/viewAdmin")
public class AdminViewServlet extends HttpServlet {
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

            RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/view_admin.jsp");
            dispatcher.forward(request, response);
        } catch (IOException e) {
            response.sendRedirect("admin_list.jsp?error=Failed+to+load+admin");
        }
    }
}