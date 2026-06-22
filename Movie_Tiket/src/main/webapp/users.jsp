<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, java.nio.file.*, java.nio.charset.StandardCharsets" %>

<html>
<head>
    <title>User List</title>
</head>
<body>
<h2>User List</h2>

<table border="1">
    <tr>
        <th>Username</th>
        <th>Email</th>
        <th>Phone</th>
        <th>Actions</th>
    </tr>

    <%
        String FILE_PATH = application.getRealPath("/WEB-INF/users.txt");
        List<String> users = Files.readAllLines(Paths.get(FILE_PATH), StandardCharsets.UTF_8);

        for (String line : users) {
            if (line.isEmpty()) continue;
            String[] user = line.split(",");

            if (user.length >= 4) {
    %>
    <tr>
        <td><%= user[0] %></td>
        <td><%= user[2] %></td>
        <td><%= user[3] %></td>
        <td>
            <a href="edit.jsp?username=<%= user[0] %>&email=<%= user[2] %>&phone=<%= user[3] %>">Edit</a> |
            <a href="delete?username=<%= user[0] %>">Delete</a>
        </td>
    </tr>
    <%
            }
        }
    %>
</table>
</body>
</html>
