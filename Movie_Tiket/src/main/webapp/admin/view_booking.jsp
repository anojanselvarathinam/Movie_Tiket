<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <title>View Booking Details</title>
  <link href="css/bootstrap.min.css" rel='stylesheet' type='text/css' />
  <link href="css/font-awesome.css" rel="stylesheet">
  <style>
    .booking-details {
      background: #fff;
      padding: 30px;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.05);
    }
    .detail-item {
      margin-bottom: 15px;
      padding-bottom: 15px;
      border-bottom: 1px solid #eee;
    }
    .detail-label {
      font-weight: 600;
      color: #555;
    }
    .detail-value {
      color: #333;
    }
  </style>
</head>
<body>
<div class="container mt-5">
  <div class="row">
    <div class="col-md-8 offset-md-2">
      <div class="booking-details">
        <h2 class="text-center mb-4">Booking Details</h2>

        <div class="detail-item">
          <div class="detail-label">Booking ID:</div>
          <div class="detail-value"><%= request.getParameter("id") %></div>
        </div>

        <div class="detail-item">
          <div class="detail-label">Movie Title:</div>
          <div class="detail-value"><%= request.getParameter("movie") %></div>
        </div>

        <div class="detail-item">
          <div class="detail-label">Screening Date:</div>
          <div class="detail-value"><%= request.getParameter("date") %></div>
        </div>

        <div class="detail-item">
          <div class="detail-label">Screen:</div>
          <div class="detail-value"><%= request.getParameter("screen") %></div>
        </div>

        <div class="detail-item">
          <div class="detail-label">Show Time:</div>
          <div class="detail-value"><%= request.getParameter("time") %></div>
        </div>

        <div class="detail-item">
          <div class="detail-label">Status:</div>
          <div class="detail-value"><span class="badge badge-success">Confirmed</span></div>
        </div>

        <div class="text-center mt-4">
          <a href="movie_bookings.jsp" class="btn btn-primary">
            <i class="fa fa-arrow-left"></i> Back to Bookings
          </a>
        </div>
      </div>
    </div>
  </div>
</div>
</body>
</html>