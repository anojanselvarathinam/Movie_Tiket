package com.example.movies;

import java.io.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/add_movie")
public class AddMovieServlet extends HttpServlet {
    private String FILE_PATH;

    @Override
    public void init() throws ServletException {
        FILE_PATH = getServletContext().getRealPath("/WEB-INF/movies.txt");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String title = request.getParameter("title").trim();
        String duration = request.getParameter("duration").trim();
        String releaseDate = request.getParameter("releaseDate").trim();
        String location = request.getParameter("location").trim();
        String description = request.getParameter("description").trim();
        String cast = request.getParameter("cast").trim();
        String poster = request.getParameter("poster").trim();

        if (title.isEmpty() || duration.isEmpty() || releaseDate.isEmpty() || location.isEmpty() || description.isEmpty() || cast.isEmpty() || poster.isEmpty()) {
            response.sendRedirect("add_movie.jsp?error=Empty+fields");
            return;
        }

        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, true))) {
            writer.write(String.join("|", title, duration, releaseDate, location, description, cast, poster));
            writer.newLine();
        }

        response.sendRedirect("movies.jsp?success=Movie+added");
    }
}

