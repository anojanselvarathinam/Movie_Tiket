<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.io.*, java.nio.file.*, java.nio.charset.StandardCharsets, java.util.*" %>
<%
    String title = request.getParameter("title");
    String filePath = application.getRealPath("/WEB-INF/movies.txt");
    String movieData = null;

    if (title != null) {
        List<String> lines = Files.readAllLines(Paths.get(filePath), StandardCharsets.UTF_8);
        for (String line : lines) {
            if (line.startsWith(title + "|")) {
                movieData = line;
                break;
            }
        }
    }

    if (movieData == null) {
        response.sendRedirect("admin/movies.jsp?error=Movie+not+found");
        return;
    }

    String[] movieDetails = movieData.split("\\|");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Movie</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<h2>Edit Movie</h2>

<% if (request.getParameter("error") != null) { %>
<p style="color: red;"><%= request.getParameter("error") %></p>
<% } %>
<% if (request.getParameter("success") != null) { %>
<p style="color: green;"><%= request.getParameter("success") %></p>
<% } %>

<form action="edit_movie" method="post">
    <input type="hidden" name="oldTitle" value="<%= movieDetails[0] %>">

    <label>Movie Title:</label>
    <input type="text" name="newTitle" value="<%= movieDetails[0] %>" required>

    <label>Duration:</label>
    <input type="text" name="duration" value="<%= movieDetails[1] %>" required>

    <label>Release Date:</label>
    <input type="text" name="releaseDate" value="<%= movieDetails[2] %>" required>

    <label>Location:</label>
    <input type="text" name="location" value="<%= movieDetails[3] %>" required>

    <label>Description:</label>
    <textarea name="description" required><%= movieDetails[4] %></textarea>

    <label>Cast:</label>
    <textarea name="cast" required><%= movieDetails[5] %></textarea>

    <label>Poster URL:</label>
    <input type="text" name="poster" value="<%= movieDetails[6] %>" required>

    <button type="submit">Update Movie</button>
</form>

<a href="movies.jsp">Back to Movies</a>
</body>
</html>
