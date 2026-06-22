<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, java.nio.file.*, java.nio.charset.StandardCharsets" %>

<html>
<head>
  <title>Movie List</title>
</head>
<body>
<h2>Movie List</h2>
<a href="add_movie.jsp">Add New Movie</a>
<table border="1">
  <tr>
    <th>Title</th>
    <th>Duration</th>
    <th>Release Date</th>
    <th>Location</th>
    <th>Description</th>
    <th>Cast</th>
    <th>Poster</th>
    <th>Actions</th>
  </tr>

  <%
    String FILE_PATH = application.getRealPath("/WEB-INF/movies.txt");
    List<String> movies = Files.readAllLines(Paths.get(FILE_PATH), StandardCharsets.UTF_8);

    for (String line : movies) {
      if (line.isEmpty()) continue;
      String[] movie = line.split("\\|");

      if (movie.length >= 7) {
  %>
  <tr>
    <td><%= movie[0] %></td>
    <td><%= movie[1] %></td>
    <td><%= movie[2] %></td>
    <td><%= movie[3] %></td>
    <td><%= movie[4] %></td>
    <td><%= movie[5] %></td>
    <td><img src="<%= movie[6] %>" alt="Poster" width="80"></td>
    <td>
      <a href="edit_movie.jsp?title=<%= movie[0] %>">Edit</a> |
      <a href="delete_movie?title=<%= movie[0] %>">Delete</a> |
      <a href="movie_booking.jsp?title=<%= movie[0] %>">
        <button>Book Now</button>
      </a>
    </td>
  </tr>
  <%
      }
    }
  %>
</table>
</body>
</html>
