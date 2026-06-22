<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Booking</title>
    <link href="css/bootstrap.min.css" rel='stylesheet' type='text/css' />
    <link href="css/font-awesome.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <div class="row">
        <div class="col-md-8 offset-md-2">
            <div class="card">
                <div class="card-header">
                    <h3>Edit Booking #<%= request.getParameter("id") %></h3>
                </div>
                <div class="card-body">
                    <form action="editBooking" method="post">
                        <input type="hidden" name="id" value="<%= request.getParameter("id") %>">

                        <div class="form-group">
                            <label for="movieTitle">Movie Title</label>
                            <input type="text" class="form-control" id="movieTitle" name="movieTitle"
                                   value="<%= request.getParameter("movie") %>" required>
                        </div>

                        <div class="form-group">
                            <label for="selectedDate">Date</label>
                            <input type="date" class="form-control" id="selectedDate" name="selectedDate"
                                   value="<%= request.getParameter("date") %>" required>
                        </div>

                        <div class="form-group">
                            <label for="selectedScreen">Screen</label>
                            <select class="form-control" id="selectedScreen" name="selectedScreen" required>
                                <option value="Screen 1" <%= "Screen 1".equals(request.getParameter("screen")) ? "selected" : "" %>>Screen 1</option>
                                <option value="Screen 2" <%= "Screen 2".equals(request.getParameter("screen")) ? "selected" : "" %>>Screen 2</option>
                                <option value="Screen 3" <%= "Screen 3".equals(request.getParameter("screen")) ? "selected" : "" %>>Screen 3</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="selectedTime">Show Time</label>
                            <select class="form-control" id="selectedTime" name="selectedTime" required>
                                <option value="10:00 AM" <%= "10:00 AM".equals(request.getParameter("time")) ? "selected" : "" %>>10:00 AM</option>
                                <option value="1:30 PM" <%= "1:30 PM".equals(request.getParameter("time")) ? "selected" : "" %>>1:30 PM</option>
                                <option value="5:00 PM" <%= "5:00 PM".equals(request.getParameter("time")) ? "selected" : "" %>>5:00 PM</option>
                                <option value="8:30 PM" <%= "8:30 PM".equals(request.getParameter("time")) ? "selected" : "" %>>8:30 PM</option>
                            </select>
                        </div>

                        <div class="form-group text-center">
                            <button type="submit" class="btn btn-success mr-2">
                                <i class="fa fa-save"></i> Update Booking
                            </button>
                            <a href="movie_bookings.jsp" class="btn btn-secondary">
                                <i class="fa fa-times"></i> Cancel
                            </a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>