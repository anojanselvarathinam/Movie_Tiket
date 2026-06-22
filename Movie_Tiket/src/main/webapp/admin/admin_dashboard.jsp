<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <title>Admin Dashboard</title>
  <link href="../css/bootstrap.min.css" rel='stylesheet' type='text/css' />
  <link href="../css/font-awesome.css" rel="stylesheet">
</head>
<body>
<nav>
  <a href="admin_dashboard.jsp" class="active"><i class="fa fa-tachometer-alt"></i> <span>Dashboard</span></a>
  <a href="admin_list.jsp"><i class="fa fa-user-shield"></i> <span>Admins</span></a>
  <a href="../users.jsp"><i class="fa fa-users"></i> <span>Users</span></a>
  <a href="../movie.jsp"><i class="fa fa-film"></i> <span>Movies</span></a>
  <a href="logout" class="logout"><i class="fa fa-sign-out-alt"></i> <span>Logout</span></a>
</nav>

<div class="main-content">
  <div class="page-header">
    <h2>Admin Dashboard</h2>
    <div class="pull-right">
      Welcome, <strong>${sessionScope.adminEmail}</strong>
      <span class="badge badge-primary">${sessionScope.adminRole}</span>
      <a href="logout" class="btn btn-sm btn-outline-danger ml-2">
        <i class="fa fa-sign-out-alt"></i> Logout
      </a>
    </div>
  </div>

  <div class="card">
    <div class="card-header">
      <h3>Quick Stats</h3>
    </div>
    <div class="card-body">
      <div class="row">
        <div class="col-md-3">
          <div class="card text-white bg-primary mb-3">
            <div class="card-body">
              <h5 class="card-title">Total Admins</h5>
              <p class="card-text">5</p>
            </div>
          </div>
        </div>
        <div class="col-md-3">
          <div class="card text-white bg-success mb-3">
            <div class="card-body">
              <h5 class="card-title">Active Users</h5>
              <p class="card-text">120</p>
            </div>
          </div>
        </div>
        <div class="col-md-3">
          <div class="card text-white bg-info mb-3">
            <div class="card-body">
              <h5 class="card-title">Movies</h5>
              <p class="card-text">45</p>
            </div>
          </div>
        </div>
        <div class="col-md-3">
          <div class="card text-white bg-warning mb-3">
            <div class="card-body">
              <h5 class="card-title">Bookings</h5>
              <p class="card-text">320</p>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <div class="card mt-4">
    <div class="card-header">
      <h3>Recent Activity</h3>
    </div>
    <div class="card-body">
      <ul class="list-group">
        <li class="list-group-item">New booking for "Avengers"</li>
        <li class="list-group-item">User "john_doe" registered</li>
        <li class="list-group-item">Movie "Black Panther" added</li>
      </ul>
    </div>
  </div>
</div>

<style>
  /* Your existing admin styles */
  .logout:hover {
    background-color: #e74a3b !important;
  }
</style>
</body>
</html>