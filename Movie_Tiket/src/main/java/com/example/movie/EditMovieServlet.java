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

@WebServlet("/admin/edit_movie")
public class EditMovieServlet extends HttpServlet {
    private String FILE_PATH;

    @Override
    public void init() throws ServletException {
        FILE_PATH = getServletContext().getRealPath("/WEB-INF/movies.txt");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String oldTitle = request.getParameter("oldTitle");
        String newTitle = request.getParameter("newTitle").trim();
        String duration = request.getParameter("duration").trim();
        String releaseDate = request.getParameter("releaseDate").trim();
        String location = request.getParameter("location").trim();
        String description = request.getParameter("description").trim();
        String cast = request.getParameter("cast").trim();
        String poster = request.getParameter("poster").trim();

        if (newTitle.isEmpty() || duration.isEmpty() || releaseDate.isEmpty() || location.isEmpty() ||
                description.isEmpty() || cast.isEmpty() || poster.isEmpty()) {
            response.sendRedirect("admin/edit_movie.jsp?error=Empty+fields&title=" + oldTitle);
            return;
        }

        List<String> lines = Files.readAllLines(Paths.get(FILE_PATH), StandardCharsets.UTF_8);
        List<String> updatedLines = new ArrayList<>();

        boolean updated = false;
        for (String line : lines) {
            String[] movieData = line.split("\\|");
            if (movieData[0].equalsIgnoreCase(oldTitle)) {
                updatedLines.add(String.join("|", newTitle, duration, releaseDate, location, description, cast, poster));
                updated = true;
            } else {
                updatedLines.add(line);
            }
        }

        if (updated) {
            Files.write(Paths.get(FILE_PATH), updatedLines, StandardCharsets.UTF_8);
            response.sendRedirect("admin/movies.jsp?success=Movie+updated");
        } else {
            response.sendRedirect("admin/edit_movie.jsp?error=Movie+not+found&title=" + oldTitle);
        }
    }
}
