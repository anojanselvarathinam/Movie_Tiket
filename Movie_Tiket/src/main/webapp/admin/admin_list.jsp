<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.nio.file.*, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
  <title>Admin Management</title>
  <link href="../css/bootstrap.min.css" rel='stylesheet' type='text/css' />
  <link href="../css/font-awesome.css" rel="stylesheet">
  <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.11.5/css/jquery.dataTables.css">
  <script src="../js/jquery.min.js"></script>
  <script type="text/javascript" charset="utf8" src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.js"></script>
</head>
<body>
<nav>
  <!-- Your admin navigation -->
</nav>

<div class="main-content">
  <div class="page-header">
    <h2>Admin Accounts</h2>
  </div>

  <%-- Display messages --%>
  <% if (request.getParameter("success") != null) { %>
  <div class="alert alert-success">
    <%= request.getParameter("success").replace("+", " ") %>
  </div>
  <% } %>
  <% if (request.getParameter("error") != null) { %>
  <div class="alert alert-danger">
    <%= request.getParameter("error").replace("+", " ") %>
  </div>
  <% } %>

  <div class="card">
    <div class="card-header">
      <h3>All Admins</h3>
      <a href="add_admin.jsp" class="btn btn-primary">
        <i class="fa fa-plus"></i> Add New Admin
      </a>
    </div>
    <div class="card-body">
      <div class="table-container">
        <table id="adminsTable" class="display" style="width:100%">
          <thead>
          <tr>
            <th>Username</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Role</th>
            <th>Actions</th>
          </tr>
          </thead>
          <tbody>
          <%
            String FILE_PATH = application.getRealPath("/WEB-INF/admin.txt");
            List<String> lines = Files.readAllLines(Paths.get(FILE_PATH));

            for (String line : lines) {
              if (line.isEmpty()) continue;
              String[] parts = line.split(",");
              if (parts.length >= 5) {
          %>
          <tr>
            <td><%= parts[0] %></td>
            <td><%= parts[2] %></td>
            <td><%= parts[3] %></td>
            <td><%= parts[4] %></td>
            <td class="action-btns">
              <a href="${pageContext.request.contextPath}/admin/viewAdmin?username=<%= parts[0] %>"
                 class="btn btn-primary btn-sm" title="View">
                <i class="fa fa-eye"></i>
              </a>
              <a href="${pageContext.request.contextPath}/admin/editAdmin?username=<%= parts[0] %>"
                 class="btn btn-success btn-sm" title="Edit">
                <i class="fa fa-edit"></i>
              </a>
              <a href="${pageContext.request.contextPath}/admin/deleteAdmin?username=<%= parts[0] %>"
                 class="btn btn-danger btn-sm" title="Delete"
                 onclick="return confirm('Are you sure you want to delete this admin?');">
                <i class="fa fa-trash"></i>
              </a>
            </td>
          </tr>
          <%
              }
            }
          %>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>

<script>
  $(document).ready(function() {
    $('#adminsTable').DataTable({
      "responsive": true,
      "pageLength": 10,
      "language": {
        "search": "_INPUT_",
        "searchPlaceholder": "Search admins...",
        "lengthMenu": "Show _MENU_ admins per page",
        "zeroRecords": "No admins found",
        "info": "Showing _START_ to _END_ of _TOTAL_ admins",
        "infoEmpty": "No admins available",
        "infoFiltered": "(filtered from _MAX_ total admins)"
      }
    });
  });
</script>
</body>
</html>