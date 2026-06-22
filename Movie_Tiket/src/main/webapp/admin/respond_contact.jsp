<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE HTML>
<html>
<head>
    <title>Respond to Contact Submission</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

    <!-- Bootstrap Core CSS -->
    <link href="css/bootstrap.min.css" rel='stylesheet' type='text/css' />
    <!-- Custom CSS -->
    <link href="css/style.css" rel='stylesheet' type='text/css' />
    <link href="css/font-awesome.css" rel="stylesheet">

    <!-- jQuery -->
    <script src="js/jquery.min.js"></script>
    <!-- Bootstrap Core JavaScript -->
    <script src="js/bootstrap.min.js"></script>

    <style>
        /* Inherit all styles from the main page */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8f9fa;
            display: flex;
        }

        /* Navigation - same as main page */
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

        /* Response card styling */
        .response-card {
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            padding: 30px;
            margin-bottom: 30px;
        }

        /* Original message styling */
        .original-message {
            background-color: #f8f9fa;
            border-radius: 6px;
            padding: 20px;
            margin-bottom: 30px;
            border-left: 4px solid #4e73df;
        }

        .original-message h4 {
            margin-top: 0;
            color: #495057;
            border-bottom: 1px solid #e1e5eb;
            padding-bottom: 10px;
        }

        .message-meta {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin-bottom: 15px;
        }

        .message-meta-item {
            display: flex;
            align-items: center;
        }

        .message-meta-item i {
            margin-right: 8px;
            color: #6c757d;
        }

        /* Response form styling */
        .response-form .form-group {
            margin-bottom: 20px;
        }

        .response-form label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #495057;
        }

        .response-form input,
        .response-form select,
        .response-form textarea {
            width: 100%;
            padding: 10px 15px;
            border: 1px solid #e1e5eb;
            border-radius: 4px;
            font-family: inherit;
        }

        .response-form textarea {
            min-height: 150px;
            resize: vertical;
        }

        /* Response actions */
        .response-actions {
            display: flex;
            justify-content: flex-end;
            gap: 15px;
            margin-top: 30px;
            border-top: 1px solid #e1e5eb;
            padding-top: 20px;
        }

        .btn {
            padding: 10px 20px;
            border-radius: 4px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
        }

        .btn-secondary {
            background-color: #6c757d;
            color: white;
            border: none;
        }

        .btn-primary {
            background-color: #4e73df;
            color: white;
            border: none;
        }

        .btn-success {
            background-color: #1cc88a;
            color: white;
            border: none;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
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
                padding: 15px;
            }
            .message-meta {
                flex-direction: column;
                gap: 10px;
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
        <h2>Respond to Contact Submission</h2>
    </div>

    <div class="response-card">
        <!-- Original Message -->
        <div class="original-message">
            <h4>Original Message</h4>
            <div class="message-meta">
                <div class="message-meta-item">
                    <i class="fa fa-user"></i>
                    <span>John Smith</span>
                </div>
                <div class="message-meta-item">
                    <i class="fa fa-envelope"></i>
                    <span>john.smith@example.com</span>
                </div>
                <div class="message-meta-item">
                    <i class="fa fa-phone"></i>
                    <span>+1 555-123-4567</span>
                </div>
                <div class="message-meta-item">
                    <i class="fa fa-calendar"></i>
                    <span>2023-10-15 09:23</span>
                </div>
            </div>
            <div class="message-content">
                <p>I'm having trouble logging into my account. Can you help? I've tried resetting my password but still can't access my account. The error message says "Invalid credentials" even though I'm sure I'm using the correct password.</p>
            </div>
        </div>

        <!-- Response Form -->
        <form action="process_response.jsp" method="post">
            <input type="hidden" name="contactId" value="1">

            <div class="response-form">
                <div class="form-group">
                    <label for="responseSubject">Subject</label>
                    <input type="text" id="responseSubject" name="subject" class="form-control" value="Re: Login Assistance" required>
                </div>

                <div class="form-group">
                    <label for="responseMessage">Your Response</label>
                    <textarea id="responseMessage" name="message" class="form-control" required>Dear John,

Thank you for contacting us about your login issue. We've checked our system and can see that your account is active.

To resolve this issue:
1. Please try clearing your browser cache
2. Make sure caps lock is off when entering your password
3. If the problem persists, use our password reset tool at [link]

If you still can't access your account, please reply to this email and we'll investigate further.

Best regards,
BookMyShowz Support Team</textarea>
                </div>

                <div class="form-group">
                    <label for="responseStatus">Update Status</label>
                    <select id="responseStatus" name="status" class="form-control">
                        <option value="Pending">Pending</option>
                        <option value="Responded" selected>Responded</option>
                        <option value="Resolved">Resolved</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="internalNotes">Internal Notes (not sent to customer)</label>
                    <textarea id="internalNotes" name="internalNotes" class="form-control">Customer having login issues - provided standard troubleshooting steps. Marked as responded.</textarea>
                </div>
            </div>

            <div class="response-actions">
                <a href="contact.jsp" class="btn btn-secondary">
                    <i class="fa fa-times"></i> Cancel
                </a>
                <button type="submit" name="action" value="save" class="btn btn-primary">
                    <i class="fa fa-save"></i> Save Draft
                </button>
                <button type="submit" name="action" value="send" class="btn btn-success">
                    <i class="fa fa-paper-plane"></i> Send Response
                </button>
            </div>
        </form>
    </div>
</div>

</body>
</html>