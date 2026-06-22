<%--
  Created by IntelliJ IDEA.
  User: Paranika
  Date: 3/26/2025
  Time: 11:40 PM
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>My Profile | BookMyShowz</title>
  <link rel="stylesheet" type="text/css" href="assets/css/as-alert-message.min.css">
  <link rel="stylesheet" type="text/css"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.14.0/css/all.min.css">
  <link rel="stylesheet" type="text/css" href="assets/css/style-starter.css">
  <link rel="stylesheet" type="text/css" href="assets/css/profile.css">
</head>

<body>
<header id="site-header" class="w3l-header fixed-top">
  <nav class="navbar navbar-expand-lg navbar-light fill px-lg-0 py-0 px-3">
    <div class="container">
      <h1><a class="navbar-brand" href="index.jsp"><span class=""
                                                         aria-hidden="true"></span>
        BookMyShowz </a></h1>
      <div class="collapse navbar-collapse" id="navbarSupportedContent">
        <ul class="navbar-nav ml-auto">
          <li class="nav-item">
            <a class="nav-link" href="index.jsp">Home</a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="movies.jsp">Movies</a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="bookings.jsp">My Bookings</a>
          </li>
        </ul>
      </div>
      <div class="Login_SignUp" id="login_s">
        <a class="nav-link active" href="profile.jsp"><i class="fa fa-user-circle-o"></i></a>
      </div>
      <!-- toggle switch for light and dark theme -->
      <div class="mobile-position">
        <nav class="navigation">
          <div class="theme-switch-wrapper">
            <label class="theme-switch" for="checkbox">
              <input type="checkbox" id="checkbox">
              <div class="mode-container">
                <i class="gg-sun"></i>
                <i class="gg-moon"></i>
              </div>
            </label>
          </div>
        </nav>
      </div>
    </div>
  </nav>
</header>

<div class="profile-container">
  <div class="profile-header">
    <div class="profile-avatar">
      <img src="assets/images/default-avatar.png" alt="User Avatar" id="userAvatar">
      <button class="edit-avatar-btn" onclick="document.getElementById('avatarUpload').click()">
        <i class="fas fa-camera"></i>
      </button>
      <input type="file" id="avatarUpload" accept="image/*" style="display: none;">
    </div>
    <h2 id="usernameDisplay">${sessionScope.user.username}</h2>
    <p class="member-since">Member since: ${sessionScope.user.joinDate}</p>
  </div>

  <div class="profile-details">
    <div class="detail-card">
      <h3><i class="fas fa-user"></i> Personal Information</h3>
      <div class="detail-row">
        <span class="detail-label">Username:</span>
        <span class="detail-value" id="usernameDetail">${sessionScope.user.username}</span>
      </div>
      <div class="detail-row">
        <span class="detail-label">Email:</span>
        <span class="detail-value" id="emailDetail">${sessionScope.user.email}</span>
      </div>
      <div class="detail-row">
        <span class="detail-label">Phone:</span>
        <span class="detail-value" id="phoneDetail">${sessionScope.user.phoneNumber}</span>
      </div>
      <button class="edit-btn" onclick="toggleEditMode('personal')">Edit</button>
    </div>

    <div class="detail-card">
      <h3><i class="fas fa-lock"></i> Security</h3>
      <div class="detail-row">
        <span class="detail-label">Password:</span>
        <span class="detail-value">********</span>
      </div>
      <button class="edit-btn" onclick="toggleEditMode('password')">Change Password</button>
    </div>

    <div class="detail-card stats-card">
      <h3><i class="fas fa-ticket-alt"></i> Booking Stats</h3>
      <div class="stats-grid">
        <div class="stat-item">
          <div class="stat-value">12</div>
          <div class="stat-label">Total Bookings</div>
        </div>
        <div class="stat-item">
          <div class="stat-value">5</div>
          <div class="stat-label">Upcoming</div>
        </div>
        <div class="stat-item">
          <div class="stat-value">7</div>
          <div class="stat-label">Completed</div>
        </div>
      </div>
      <a href="404.jsp" class="view-all-btn">View All Bookings</a>
    </div>
  </div>

  <!-- Edit Personal Info Modal -->
  <div id="editPersonalModal" class="modal">
    <div class="modal-content">
      <span class="close-btn" onclick="closeModal('editPersonalModal')">&times;</span>
      <h3>Edit Personal Information</h3>
      <form id="editPersonalForm" action="404.jsp" method="post">
        <div class="form-group">
          <label for="editUsername">Username</label>
          <input type="text" id="editUsername" value="${sessionScope.user.username}">
        </div>
        <div class="form-group">
          <label for="editEmail">Email</label>
          <input type="email" id="editEmail" value="${sessionScope.user.email}">
        </div>
        <div class="form-group">
          <label for="editPhone">Phone Number</label>
          <input type="text" id="editPhone" value="${sessionScope.user.phoneNumber}">
        </div>
        <div class="form-actions">
          <button type="button" class="cancel-btn" onclick="closeModal('editPersonalModal')">Cancel</button>
          <button type="submit" class="save-btn">Save Changes</button>
        </div>
      </form>
    </div>
  </div>

  <!-- Change Password Modal -->
  <div id="changePasswordModal" class="modal">
    <div class="modal-content">
      <span class="close-btn" onclick="closeModal('changePasswordModal')">&times;</span>
      <h3>Change Password</h3>
      <form id="changePasswordForm" action="404.jsp" method="post">
        <div class="form-group">
          <label for="currentPassword">Current Password</label>
          <input type="password" id="currentPassword">
        </div>
        <div class="form-group">
          <label for="newPassword">New Password</label>
          <input type="password" id="newPassword">
        </div>
        <div class="form-group">
          <label for="confirmPassword">Confirm New Password</label>
          <input type="password" id="confirmPassword">
        </div>
        <div class="form-actions">
          <button type="button" class="cancel-btn" onclick="closeModal('changePasswordModal')">Cancel</button>
          <button type="submit" class="save-btn">Update Password</button>
        </div>
      </form>
    </div>
  </div>
</div>

<script src="assets/js/jquery-3.3.1.min.js"></script>
<script src="assets/js/bootstrap.min.js"></script>
<script src="assets/js/theme-change.js"></script>
<script>
  // Modal functions
  function toggleEditMode(type) {
    if (type === 'personal') {
      document.getElementById('editPersonalModal').style.display = 'block';
    } else if (type === 'password') {
      document.getElementById('changePasswordModal').style.display = 'block';
    }
  }

  function closeModal(modalId) {
    document.getElementById(modalId).style.display = 'none';
  }

  // Close modal when clicking outside
  window.onclick = function(event) {
    if (event.target.className === 'modal') {
      event.target.style.display = 'none';
    }
  }

  // Avatar upload preview
  document.getElementById('avatarUpload').addEventListener('change', function(event) {
    const file = event.target.files[0];
    if (file) {
      const reader = new FileReader();
      reader.onload = function(e) {
        document.getElementById('userAvatar').src = e.target.result;
        // Here you would typically upload the image to the server
      }
      reader.readAsDataURL(file);
    }
  });

</script>
</body>
</html>