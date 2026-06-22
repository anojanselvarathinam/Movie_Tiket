<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Contact Submission</title>
    <style>
        .form-group { margin-bottom: 15px; }
        label { display: inline-block; width: 100px; }
        input, textarea { width: 300px; padding: 5px; }
        textarea { height: 100px; }
    </style>
</head>
<body>
<h1>Edit Contact Submission</h1>
<form method="post" action="edit-contact">
    <input type="hidden" name="id" value="${contact.id}">

    <div class="form-group">
        <label for="name">Name:</label>
        <input type="text" id="name" name="name" value="${contact.name}" required>
    </div>

    <div class="form-group">
        <label for="email">Email:</label>
        <input type="email" id="email" name="email" value="${contact.email}" required>
    </div>

    <div class="form-group">
        <label for="phone">Phone:</label>
        <input type="tel" id="phone" name="phone" value="${contact.phone}">
    </div>

    <div class="form-group">
        <label for="message">Message:</label>
        <textarea id="message" name="message" required>${contact.message}</textarea>
    </div>

    <div class="form-group">
        <button type="submit">Update Contact</button>
        <a href="contacts.jsp">Cancel</a>
    </div>
</form>
</body>
</html>