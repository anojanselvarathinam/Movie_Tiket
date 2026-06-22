<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <title>Edit Admin</title>
  <link href="../css/bootstrap.min.css" rel='stylesheet' type='text/css' />
</head>
<body>
<nav>
  <!-- Your admin navigation -->
</nav>

<div class="main-content">
  <div class="page-header">
    <h2>Edit Admin: ${username}</h2>
  </div>

  <% if (request.getParameter("error") != null) { %>
  <div class="alert alert-danger">
    <%= request.getParameter("error").replace("+", " ") %>
  </div>
  <% } %>

  <div class="card">
    <div class="card-body">
      <form action="${pageContext.request.contextPath}/admin/editAdmin" method="post">
        <input type="hidden" name="username" value="${username}">

        <div class="form-group">
          <label>Username</label>
          <input type="text" class="form-control" value="${username}" readonly>
        </div>

        <div class="form-group">
          <label for="email">Email</label>
          <input type="email" class="form-control" id="email" name="email" value="${email}" required>
        </div>

        <div class="form-group">
          <label for="phone">Phone Number</label>
          <input type="tel" class="form-control" id="phone" name="phone" value="${phone}" required>
        </div>

        <div class="form-group">
          <label for="role">Role</label>
          <select class="form-control" id="role" name="role" required>
            <option value="superadmin" ${role == 'superadmin' ? 'selected' : ''}>Super Admin</option>
            <option value="admin" ${role == 'admin' ? 'selected' : ''}>Admin</option>
            <option value="moderator" ${role == 'moderator' ? 'selected' : ''}>Moderator</option>
          </select>
        </div>

        <div class="form-group text-center">
          <button type="submit" class="btn btn-success mr-2">
            <i class="fa fa-save"></i> Update Admin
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