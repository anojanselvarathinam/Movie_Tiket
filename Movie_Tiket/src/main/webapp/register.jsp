<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Register</title>
</head>
<body>
<h2>Register</h2>
<form action="register" method="post">
    Username: <input type="text" name="username" required><br>
    Password: <input type="password" name="password" required><br>
    <input type="submit" value="Register">
</form>
<% if (request.getParameter("error") != null) { %>
<p style="color:red"><%= request.getParameter("error") %></p>
<% } %>
</body>
</html>
