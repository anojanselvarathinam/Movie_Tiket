package com.example.movie;

import java.io.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/delete_movie")
public class DeleteMovieServlet extends HttpServlet {
    private String FILE_PATH;

    @Override
    public void init() throws ServletException {
        FILE_PATH = getServletContext().getRealPath("/WEB-INF/movies.txt");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String title = request.getParameter("title");

        if (title == null || title.trim().isEmpty()) {
            response.sendRedirect("admin/movies.jsp?error=Invalid+movie");
            return;
        }

        List<String> lines = Files.readAllLines(Paths.get(FILE_PATH), StandardCharsets.UTF_8);
        List<String> updatedLines = new ArrayList<>();

        for (String line : lines) {
            if (!line.startsWith(title + "|")) {
                updatedLines.add(line);
            }
        }

        Files.write(Paths.get(FILE_PATH), updatedLines, StandardCharsets.UTF_8);
        response.sendRedirect("admin/movies.jsp?success=Movie+deleted");
    }
}
