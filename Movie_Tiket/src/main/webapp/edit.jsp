<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Edit User</title>
</head>
<body>
<h2>Edit User</h2>
<form action="edit" method="post">
    <input type="hidden" name="oldUsername" value="<%= request.getParameter("username") %>">

    <label>Username:</label>
    <input type="text" name="newUsername" value="<%= request.getParameter("username") %>" required><br>

    <label>Email:</label>
    <input type="email" name="email" value="<%= request.getParameter("email") %>" required><br>

    <label>Phone:</label>
    <input type="text" name="phone" value="<%= request.getParameter("phone") %>" required pattern="07[0-9]{8}"><br>

    <button type="submit">Update</button>
</form>
</body>
</html>
