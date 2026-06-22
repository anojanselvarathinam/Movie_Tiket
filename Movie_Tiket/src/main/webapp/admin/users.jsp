<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, java.nio.file.*, java.nio.charset.StandardCharsets" %>

<!DOCTYPE HTML>
<html>
<head>
    <title>Modern Admin Panel with User List</title>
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
        /* General reset and layout styles */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8f9fa;
            display: flex;
        }

        /* Sidebar (Left Navigation Bar) Styling */
        nav {
            width: 220px;
            background-color: #343a40;
            padding-top: 20px;
            position: fixed;
            height: 100%;
            top: 0;
            left: 0;
            text-align: center;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
        }

        nav a {
            display: block;
            color: #dee2e6;
            padding: 12px 20px;
            text-decoration: none;
            font-weight: 500;
            margin: 8px 15px;
            border-radius: 4px;
            transition: all 0.3s;
            text-align: left;
        }

        nav a:hover {
            background-color: #495057;
            color: #fff;
            transform: translateX(5px);
        }

        /* Main content area */
        .main-content {
            margin-left: 220px;
            padding: 30px;
            width: calc(100% - 220px);
        }

        /* Header styling */
        .page-header {
            padding: 20px 0;
            margin-bottom: 30px;
            border-bottom: 1px solid #e1e5eb;
        }

        .page-header h2 {
            color: #495057;
            font-weight: 600;
            margin: 0;
        }

        /* Card styling */
        .card {
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 30px;
            border: none;
        }

        .card-header {
            background-color: #f8f9fa;
            border-bottom: 1px solid #e1e5eb;
            padding: 15px 20px;
            border-radius: 8px 8px 0 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .card-header h3 {
            margin: 0;
            font-size: 18px;
            color: #495057;
            font-weight: 600;
        }

        .card-body {
            padding: 20px;
        }

        /* Button Styling */
        .btn {
            padding: 8px 15px;
            border-radius: 4px;
            font-weight: 500;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }

        .btn-primary {
            background-color: #4e73df;
            color: white;
            border: none;
        }

        .btn-primary:hover {
            background-color: #3a5ec0;
            color: white;
            transform: translateY(-1px);
        }

        .btn-success {
            background-color: #1cc88a;
            color: white;
            border: none;
        }

        .btn-success:hover {
            background-color: #17a673;
            color: white;
            transform: translateY(-1px);
        }

        .btn-danger {
            background-color: #e74a3b;
            color: white;
            border: none;
        }

        .btn-danger:hover {
            background-color: #be2617;
            color: white;
            transform: translateY(-1px);
        }

        /* Table Styling */
        .table-container {
            overflow-x: auto;
        }

        .dataTables_wrapper {
            padding: 0;
        }

        .dataTables_filter input {
            border: 1px solid #ddd !important;
            border-radius: 4px !important;
            padding: 5px 10px !important;
        }

        .dataTables_length select {
            border: 1px solid #ddd !important;
            border-radius: 4px !important;
            padding: 5px !important;
        }

        table.dataTable {
            width: 100% !important;
            margin: 0 !important;
            border-collapse: collapse !important;
        }

        table.dataTable thead th {
            background-color: #4e73df !important;
            color: white !important;
            padding: 12px 15px !important;
            border: none !important;
            font-weight: 600 !important;
        }

        table.dataTable tbody td {
            padding: 12px 15px !important;
            border-bottom: 1px solid #e1e5eb !important;
            vertical-align: middle !important;
        }

        table.dataTable tbody tr:nth-child(even) {
            background-color: #f9f9f9 !important;
        }

        table.dataTable tbody tr:hover {
            background-color: #f1f1f1 !important;
        }

        /* Action buttons */
        .action-btns .btn {
            padding: 5px 10px;
            margin: 0 3px;
            font-size: 13px;
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            nav {
                width: 70px;
                overflow: hidden;
            }
            nav a {
                padding: 12px 5px;
                text-align: center;
            }
            nav a span {
                display: none;
            }
            .main-content {
                margin-left: 70px;
                width: calc(100% - 70px);
            }
        }
    </style>
</head>
<body>

<!-- Left Navigation Bar -->
<nav>
    <a href="users.jsp"><i class="fa fa-users"></i> <span>Users</span></a>
    <a href="admin.jsp"><i class="fa fa-user-shield"></i> <span>Admin</span></a>
    <a href="movie.jsp"><i class="fa fa-film"></i> <span>Movies</span></a>
    <a href="movie_bookings.jsp"><i class="fa fa-ticket-alt"></i> <span>Bookings</span></a>
    <a href="payment.jsp"><i class="fa fa-credit-card"></i> <span>Payments</span></a>
    <a href="seat_booking.jsp"><i class="fa fa-chair"></i> <span>Seats</span></a>
    <a href="contact.jsp"><i class="fa fa-envelope"></i> <span>Contact</span></a>
</nav>

<!-- Main Content -->
<div class="main-content">
    <div class="page-header">
        <h2>User Management</h2>
    </div>

    <div class="card">
        <div class="card-header">
            <h3>Registered Users</h3>
            <a href="add_user.jsp" class="btn btn-primary">
                <i class="fa fa-plus"></i> Add New User
            </a>
        </div>
        <div class="card-body">
            <div class="table-container">
                <table id="usersTable" class="display" style="width:100%">
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Username</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Registration Date</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        // File path to users.txt file
                        String FILE_PATH = application.getRealPath("/WEB-INF/users.txt");
                        List<String> users = Files.readAllLines(Paths.get(FILE_PATH), StandardCharsets.UTF_8);
                        int counter = 1;

                        // Loop through each user and display in table
                        for (String line : users) {
                            if (line.isEmpty()) continue;
                            String[] user = line.split(",");

                            if (user.length >= 4) {
                    %>
                    <tr>
                        <td><%= counter++ %></td>
                        <td><%= user[0] %></td>
                        <td><%= user[2] %></td>
                        <td><%= user[3] %></td>
                        <td>2023-<%= String.format("%02d", new Random().nextInt(12)+1) %>-<%= String.format("%02d", new Random().nextInt(28)+1) %></td>
                        <td >
                            <div class="badge badge-success">Active </div>
                        </td>
                        <td class="action-btns">
                            <a href="edit.jsp?username=<%= user[0] %>&email=<%= user[2] %>&phone=<%= user[3] %>"
                               class="btn btn-success btn-sm" title="Edit">
                                <i class="fa fa-edit"></i>
                            </a>
                            <a href="delete?username=<%= user[0] %>"
                               class="btn btn-danger btn-sm" title="Delete"
                               onclick="return confirm('Are you sure you want to delete this user?');">
                                <i class="fa fa-trash" aria-hidden="true"></i>
                            </a>
                            <a href="view.jsp?username=<%= user[0] %>"
                               class="btn btn-primary btn-sm" title="View">
                                <i class="fa fa-eye"></i>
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
        $('#usersTable').DataTable({
            "responsive": true,
            "dom": '<"top"lf>rt<"bottom"ip><"clear">',
            "pageLength": 10,
            "language": {
                "search": "_INPUT_",
                "searchPlaceholder": "Search users...",
                "lengthMenu": "Show _MENU_ users per page",
                "zeroRecords": "No users found",
                "info": "Showing _START_ to _END_ of _TOTAL_ users",
                "infoEmpty": "No users available",
                "infoFiltered": "(filtered from _MAX_ total users)",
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