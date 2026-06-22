<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <title>Admin Login</title>
  <link href="../css/bootstrap.min.css" rel='stylesheet' type='text/css' />
  <style>
    body {
      background-color: #f8f9fa;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
    }
    .login-container {
      width: 100%;
      max-width: 400px;
      padding: 2rem;
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 0 20px rgba(0,0,0,0.1);
    }
    .login-header {
      text-align: center;
      margin-bottom: 2rem;
    }
    .login-header img {
      height: 60px;
      margin-bottom: 1rem;
    }
    .form-floating {
      margin-bottom: 1.5rem;
    }
    .btn-login {
      width: 100%;
      padding: 0.75rem;
      font-size: 1.1rem;
    }
    .forgot-password {
      text-align: right;
      margin-top: 0.5rem;
    }
  </style>
</head>
<body>
<div class="login-container">
  <div class="login-header">
    <img src="../images/logo.png" alt="Company Logo">
    <h2>Admin Portal</h2>
    <p class="text-muted">Please sign in to continue</p>
  </div>

  <%-- Display error messages --%>
  <% if (request.getParameter("error") != null) { %>
  <div class="alert alert-danger alert-dismissible fade show">
    <%= request.getParameter("error").replace("+", " ") %>
    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
  </div>
  <% } %>

  <form action="${pageContext.request.contextPath}/admin/login" method="post">
    <div class="form-floating">
      <input type="email" class="form-control" id="email" name="email"
             placeholder="name@example.com"
             value="${cookie.adminEmail.value}"
             required autofocus>
      <label for="email">Email address</label>
    </div>

    <div class="form-floating">
      <input type="password" class="form-control" id="password"
             name="password" placeholder="Password" required>
      <label for="password">Password</label>
    </div>

    <div class="d-flex justify-content-between align-items-center mb-4">
      <div class="form-check">
        <input class="form-check-input" type="checkbox" id="remember" name="remember"
        ${cookie.adminEmail != null ? 'checked' : ''}>
        <label class="form-check-label" for="remember">Remember me</label>
      </div>
      <div class="forgot-password">
        <a href="forgot_password.jsp">Forgot password?</a>
      </div>
    </div>

    <button class="btn btn-primary btn-login" type="submit">Sign in</button>
  </form>
</div>

<!-- Bootstrap JS -->
<script src="../js/bootstrap.bundle.min.js"></script>
</body>
</html>