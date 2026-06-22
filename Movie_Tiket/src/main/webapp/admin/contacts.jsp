<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.nio.file.*, java.util.*" %>
<%@ page import="java.io.IOException" %>
<!DOCTYPE html>
<html>
<head>
    <title>Contact Messages Admin</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <!-- Bootstrap Core CSS -->
    <link href="../css/bootstrap.min.css" rel='stylesheet' type='text/css' />
    <!-- Custom CSS -->
    <link href="../css/style.css" rel='stylesheet' type='text/css' />
    <link href="../css/font-awesome.css" rel="stylesheet">
    <!-- DataTables CSS -->
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.11.5/css/jquery.dataTables.css">
    <style>
        /* Your existing admin styles */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8f9fa;
            display: flex;
        }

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

        nav a.active {
            background-color: #4e73df;
            color: white;
        }

        nav a:hover {
            background-color: #495057;
            color: #fff;
            transform: translateX(5px);
        }

        .main-content {
            margin-left: 220px;
            padding: 30px;
            width: calc(100% - 220px);
        }

        .alert {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 4px;
        }

        .alert-success {
            background-color: #d4edda;
            color: #155724;
        }

        .alert-danger {
            background-color: #f8d7da;
            color: #721c24;
        }

        .action-btns .btn {
            padding: 5px 10px;
            margin: 0 3px;
            font-size: 13px;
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
    <a href="contacts.jsp" class="active"><i class="fa fa-envelope"></i> <span>Contacts</span></a>
</nav>

<!-- Main Content -->
<div class="main-content">
    <div class="page-header">
        <h2>Contact Messages Management</h2>
    </div>

    <%-- Display success/error messages --%>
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
            <h3>All Contact Messages</h3>
        </div>
        <div class="card-body">
            <div class="table-container">
                <table id="contactsTable" class="display" style="width:100%">
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Subject</th>
                        <th>Date Received</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        String FILE_PATH = application.getRealPath("/WEB-INF/contacts.txt");
                        List<String> lines = Collections.emptyList();

                        try {
                            lines = Files.readAllLines(Paths.get(FILE_PATH));
                            boolean skipHeader = true;

                            for (String line : lines) {
                                if (skipHeader) {
                                    skipHeader = false;
                                    continue;
                                }
                                String[] parts = line.split(",");
                                if (parts.length >= 6) {
                    %>
                    <tr>
                        <td><%= parts[0] %></td>
                        <td><%= parts[1] + " " + parts[2] %></td>
                        <td><%= parts[3] %></td>
                        <td><%= parts[4].isEmpty() ? "No Subject" : parts[4] %></td>
                        <td><%= new java.util.Date().toString() %></td>
                        <td class="action-btns">
                            <a href="${pageContext.request.contextPath}/admin/viewContact?id=<%= parts[0] %>"
                               class="btn btn-primary btn-sm" title="View">
                                <i class="fa fa-eye"></i>
                            </a>
                            <a href="${pageContext.request.contextPath}/admin/editContact?id=<%= parts[0] %>"
                               class="btn btn-success btn-sm" title="Edit">
                                <i class="fa fa-edit"></i>
                            </a>
                            <a href="${pageContext.request.contextPath}/admin/deleteContact?id=<%= parts[0] %>"
                               class="btn btn-danger btn-sm" title="Delete"
                               onclick="return confirm('Are you sure you want to delete this contact message?');">
                                <i class="fa fa-trash"></i>
                            </a>
                        </td>
                    </tr>
                    <%
                            }
                        }
                    } catch (IOException e) {
                        // Handle file read error
                    %>
                    <tr>
                        <td colspan="6" class="text-center text-danger">Error loading contact messages</td>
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

<!-- jQuery -->
<script src="../js/jquery.min.js"></script>
<!-- DataTables JS -->
<script type="text/javascript" charset="utf8" src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.js"></script>

<script>
    $(document).ready(function() {
        $('#contactsTable').DataTable({
            "responsive": true,
            "order": [[0, "desc"]], // Sort by ID descending
            "pageLength": 10,
            "language": {
                "search": "_INPUT_",
                "searchPlaceholder": "Search messages...",
                "lengthMenu": "Show _MENU_ messages per page",
                "zeroRecords": "No messages found",
                "info": "Showing _START_ to _END_ of _TOTAL_ messages",
                "infoEmpty": "No messages available",
                "infoFiltered": "(filtered from _MAX_ total messages)",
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