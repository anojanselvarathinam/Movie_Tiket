<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, java.nio.file.*, java.nio.charset.StandardCharsets" %>

<!DOCTYPE HTML>
<html>
<head>
    <title>Contact Form Submissions</title>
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

        nav a.active {
            background-color: #4e73df;
            color: white;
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

        /* Badge styling */
        .badge {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .badge-success {
            background-color: #1cc88a;
            color: white;
        }

        .badge-warning {
            background-color: #f6c23e;
            color: #2c3e50;
        }

        /* Action buttons */
        .action-btns .btn {
            padding: 5px 10px;
            margin: 0 3px;
            font-size: 13px;
        }

        /* Message content styling */
        .message-content {
            max-width: 200px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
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
    <a href="contact.jsp" class="active"><i class="fa fa-envelope"></i> <span>Contact</span></a>
</nav>

<!-- Main Content -->
<div class="main-content">
    <div class="page-header">
        <h2>Contact Form Submissions</h2>
    </div>

    <div class="card">
        <div class="card-header">
            <h3>All Messages</h3>
            <div>
                <a href="export_contacts.jsp" class="btn btn-success">
                    <i class="fa fa-download"></i> Export to CSV
                </a>
            </div>
        </div>
        <div class="card-body">
            <div class="table-container">
                <table id="contactsTable" class="display" style="width:100%">
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>First Name</th>
                        <th>Last Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Message</th>
                        <th>Date</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        // Sample data - in a real application this would come from your database or file
                        String[][] sampleContacts = {
                                {"1", "John", "Smith", "john.smith@example.com", "+1 555-123-4567", "I'm having trouble logging into my account. Can you help?", "2023-10-15 09:23", "Responded"},
                                {"2", "Sarah", "Johnson", "sarahj@business.com", "+1 555-987-6543", "I would like to inquire about bulk ticket purchases for our company event.", "2023-10-14 14:45", "Responded"},
                                {"3", "Michael", "Brown", "michael.b@email.com", "+1 555-456-7890", "The payment system seems to be not working properly when I try to book tickets.", "2023-10-13 11:12", "Pending"},
                                {"4", "Emily", "Davis", "emily.davis@company.org", "+1 555-789-1234", "Feedback about the new movie selection - great choices this month!", "2023-10-12 16:30", "Pending"},
                                {"5", "Robert", "Wilson", "robertw@mail.net", "+1 555-321-6547", "Question about the loyalty program benefits and how to redeem points.", "2023-10-11 10:15", "Responded"},
                        };

                        for (String[] contact : sampleContacts) {
                            String statusClass = contact[7].equals("Responded") ? "badge-success" : "badge-warning";
                    %>
                    <tr>
                        <td><%= contact[0] %></td>
                        <td><%= contact[1] %></td>
                        <td><%= contact[2] %></td>
                        <td><%= contact[3] %></td>
                        <td><%= contact[4] %></td>
                        <td class="message-content" title="<%= contact[5] %>"><%= contact[5] %></td>
                        <td><%= contact[6] %></td>
                        <td><div class="badge <%= statusClass %>"><%= contact[7] %></div></td>
                        <td class="action-btns">
                            <a href="view_contact.jsp?id=<%= contact[0] %>"
                               class="btn btn-primary btn-sm" title="View Details">
                                <i class="fa fa-eye"></i>
                            </a>
                            <a href="respond_contact.jsp?id=<%= contact[0] %>"
                               class="btn btn-success btn-sm" title="Respond">
                                <i class="fa fa-reply"></i>
                            </a>
                            <a href="delete_contact.jsp?id=<%= contact[0] %>"
                               class="btn btn-danger btn-sm" title="Delete"
                               onclick="return confirm('Are you sure you want to delete this contact submission?');">
                                <i class="fa fa-trash"></i>
                            </a>
                        </td>
                    </tr>
                    <%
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
        $('#contactsTable').DataTable({
            "responsive": true,
            "dom": '<"top"lf>rt<"bottom"ip><"clear">',
            "pageLength": 10,
            "order": [[0, "desc"]], // Sort by ID descending (newest first)
            "language": {
                "search": "_INPUT_",
                "searchPlaceholder": "Search contacts...",
                "lengthMenu": "Show _MENU_ contacts per page",
                "zeroRecords": "No contacts found",
                "info": "Showing _START_ to _END_ of _TOTAL_ contacts",
                "infoEmpty": "No contacts available",
                "infoFiltered": "(filtered from _MAX_ total contacts)",
                "paginate": {
                    "first": "First",
                    "last": "Last",
                    "next": "Next",
                    "previous": "Previous"
                }
            },
            "columnDefs": [
                { "targets": [5], "width": "200px" } // Set fixed width for message column
            ]
        });
    });
</script>

</body>
</html>