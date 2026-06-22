<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <title>Add New Admin</title>
  <link href="../css/bootstrap.min.css" rel='stylesheet' type='text/css' />
</head>
<body>
<nav>
  <!-- Your admin navigation -->
</nav>

<div class="main-content">
  <div class="page-header">
    <h2>Add New Admin</h2>
  </div>

  <% if (request.getParameter("error") != null) { %>
  <div class="alert alert-danger">
    <%= request.getParameter("error").replace("+", " ") %>
  </div>
  <% } %>

  <div class="card">
    <div class="card-body">
      <form action="${pageContext.request.contextPath}/admin/addAdmin" method="post">
        <div class="form-group">
          <label for="username">Username</label>
          <input type="text" class="form-control" id="username" name="username" required>
        </div>

        <div class="form-group">
          <label for="email">Email</label>
          <input type="email" class="form-control" id="email" name="email" required>
        </div>

        <div class="form-group">
          <label for="phone">Phone Number</label>
          <input type="tel" class="form-control" id="phone" name="phone" required>
        </div>

        <div class="form-group">
          <label for="password">Password</label>
          <input type="password" class="form-control" id="password" name="password" required>
        </div>

        <div class="form-group">
          <label for="role">Role</label>
          <select class="form-control" id="role" name="role" required>
            <option value="superadmin">Super Admin</option>
            <option value="admin">Admin</option>
            <option value="moderator">Moderator</option>
          </select>
        </div>

        <div class="form-group text-center">
          <button type="submit" class="btn btn-success mr-2">
            <i class="fa fa-save"></i> Create Admin
          </button>
          <a href="admin_list.jsp" class="btn btn-secondary">
            <i class="fa fa-times"></i> Cancel
          </a>
        </div>
      </form>
    </div>
  </div>
</div>
</body>
</html>