package com.example.movie;

import java.io.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet({"/admin/movie", "/movie"})
class MovieServlet extends HttpServlet {
    private final String FILE_PATH = getServletContext().getRealPath("/WEB-INF/movies.txt"); // Update your path

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<String[]> users = new ArrayList<>();
        try (BufferedReader br = new BufferedReader(new FileReader(FILE_PATH))) {
            String line;
            while ((line = br.readLine()) != null) {
                users.add(line.split(",")); // Assuming CSV format: ID, Name, Email
            }
        }

        request.setAttribute("users", users);
        request.getRequestDispatcher("users.jsp").forward(request, response);
    }
}
