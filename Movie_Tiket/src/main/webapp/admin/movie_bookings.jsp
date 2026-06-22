<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, java.nio.file.*, java.nio.charset.StandardCharsets" %>
<%@ page import="java.io.IOException" %>

<!DOCTYPE HTML>
<html>
<head>
    <title>Movie Booking Admin Panel</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="keywords" content="Modern Responsive web template, Bootstrap Web Templates" />
    <script type="application/x-javascript">
        addEventListener("load", function() { setTimeout(hideURLbar, 0); }, false);
        function hideURLbar(){ window.scrollTo(0,1); }
    </script>

    <!-- Bootstrap Core CSS -->
    <link href="css/bootstrap.min.css" rel='stylesheet' type='text/css' />
    <!-- Custom CSS -->
    <link href="css/style.css" rel='stylesheet' type='text/css' />
    <link href="css/font-awesome.css" rel="stylesheet">

    <!-- jQuery -->
    <script src="js/jquery.min.js"></script>
    <!-- Bootstrap Core JavaScript -->
    <script src="js/bootstrap.min.js"></script>
    <!-- DataTables CSS -->
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.11.5/css/jquery.dataTables.css">
    <!-- DataTables JS -->
    <script type="text/javascript" charset="utf8" src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.js"></script>

    <style>
        /* Your existing styles here */
        /* ... */
    </style>
</head>
<body>

<!-- Left Navigation Bar -->
<nav>
    <a href="users.jsp"><i class="fa fa-users"></i> <span>Users</span></a>
    <a href="admin.jsp"><i class="fa fa-user-shield"></i> <span>Admin</span></a>
    <a href="movie.jsp"><i class="fa fa-film"></i> <span>Movies</span></a>
    <a href="movie_bookings.jsp" class="active"><i class="fa fa-ticket-alt"></i> <span>Bookings</span></a>
    <a href="payment.jsp"><i class="fa fa-credit-card"></i> <span>Payments</span></a>
    <a href="seat_booking.jsp"><i class="fa fa-chair"></i> <span>Seats</span></a>
    <a href="contact.jsp"><i class="fa fa-envelope"></i> <span>Contact</span></a>
</nav>

<!-- Main Content -->
<div class="main-content">
    <div class="page-header">
        <h2>Movie Bookings Management</h2>
    </div>

    <div class="card">
        <div class="card-header">
            <h3>All Bookings</h3>
            <a href="add_booking.jsp" class="btn btn-primary">
                <i class="fa fa-plus"></i> Add New Booking
            </a>
        </div>
        <div class="card-body">
            <div class="table-container">
                <table id="bookingsTable" class="display" style="width:100%">
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Movie Title</th>
                        <th>Date</th>
                        <th>Screen</th>
                        <th>Time</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        // File path to bookings.txt file
                        String FILE_PATH = application.getRealPath("/WEB-INF/bookings.txt");
                        List<String> bookings = new ArrayList<>();

                        try {
                            bookings = Files.readAllLines(Paths.get(FILE_PATH), StandardCharsets.UTF_8);
                        } catch (IOException e) {
                            e.printStackTrace();
                        }

                        int counter = 1;

                        // Loop through each booking and display in table
                        for (String line : bookings) {
                            if (line.isEmpty()) continue;
                            String[] booking = line.split("\\|");

                            if (booking.length >= 4) {
                    %>
                    <tr>
                        <td><%= counter++ %></td>
                        <td><%= booking[0] %></td>
                        <td><%= booking[1] %></td>
                        <td><%= booking[2] %></td>
                        <td><%= booking[3] %></td>
                        <td>
                            <span class="badge badge-success">Confirmed</span>
                        </td>
                        <td class="action-btns">
                            <a href="view_booking.jsp?id=<%= counter-1 %>&movie=<%= booking[0] %>&date=<%= booking[1] %>&screen=<%= booking[2] %>&time=<%= booking[3] %>"
                               class="btn btn-primary btn-sm" title="View">
                                <i class="fa fa-eye"></i>
                            </a>
                            <a href="edit_booking.jsp?id=<%= counter-1 %>&movie=<%= booking[0] %>&date=<%= booking[1] %>&screen=<%= booking[2] %>&time=<%= booking[3] %>"
                               class="btn btn-success btn-sm" title="Edit">
                                <i class="fa fa-edit"></i>
                            </a>
                            <a href="deleteBooking?id=<%= counter-1 %>"
                               class="btn btn-danger btn-sm" title="Delete"
                               onclick="return confirm('Are you sure you want to delete this booking?');">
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
        $('#bookingsTable').DataTable({
            "responsive": true,
            "dom": '<"top"lf>rt<"bottom"ip><"clear">',
            "pageLength": 10,
            "language": {
                "search": "_INPUT_",
                "searchPlaceholder": "Search bookings...",
                "lengthMenu": "Show _MENU_ bookings per page",
                "zeroRecords": "No bookings found",
                "info": "Showing _START_ to _END_ of _TOTAL_ bookings",
                "infoEmpty": "No bookings available",
                "infoFiltered": "(filtered from _MAX_ total bookings)",
                "paginate": {
                    "first": "First",
                    "last": "Last",
                    "next": "Next",
                    "previous": "Previous"
                }
            }
        });
    });
</script>

</body>
</html>