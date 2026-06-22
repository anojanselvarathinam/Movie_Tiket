<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Add Movie</title>
</head>
<body>
<h2>Add Movie</h2>
<form action="add_movie" method="post">
    <label>Title:</label>
    <input type="text" name="title" required><br>

    <label>Duration:</label>
    <input type="text" name="duration" required><br>

    <label>Release Date:</label>
    <input type="text" name="releaseDate" required><br>

    <label>Location:</label>
    <input type="text" name="location" required><br>

    <label>Description:</label>
    <textarea name="description" required></textarea><br>

    <label>Cast:</label>
    <textarea name="cast" required></textarea><br>

    <label>Poster URL:</label>
    <input type="text" name="poster" required><br>

    <button type="submit">Add Movie</button>
</form>
</body>
</html>
