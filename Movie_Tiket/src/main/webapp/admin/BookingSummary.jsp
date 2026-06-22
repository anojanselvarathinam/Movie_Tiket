<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE HTML>
<html>
<head>
    <title>Admin - Booking Summary</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

    <!-- Bootstrap Core CSS -->
    <link href="css/bootstrap.min.css" rel='stylesheet' type='text/css' />
    <!-- Font Awesome -->
    <link href="css/font-awesome.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #121212;
            color: #eaeaea;
            display: flex;
        }

        /* Navigation */
        nav {
            width: 220px;
            background-color: #1f1f1f;
            padding-top: 20px;
            position: fixed;
            height: 100%;
            box-shadow: 2px 0 10px rgba(0,0,0,0.3);
        }

        nav a {
            display: block;
            color: #b3b3b3;
            padding: 12px 20px;
            text-decoration: none;
            font-weight: 500;
            margin: 8px 15px;
            border-radius: 4px;
            transition: all 0.3s;
            text-align: left;
        }

        nav a:hover {
            background-color: #444;
            color: #fff;
            transform: translateX(5px);
        }

        nav a.active {
            background-color: #4e73df;
            color: white;
        }

        /* Main Content */
        .main-content {
            margin-left: 220px;
            padding: 30px;
            width: calc(100% - 220px);
        }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 1px solid #444;
        }

        .page-header h2 {
            color: #eaeaea;
            font-weight: 600;
            margin: 0;
        }

        /* Summary Card */
        .summary-card {
            background: #1f1f1f;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.3);
            padding: 30px;
            margin-bottom: 30px;
        }

        /* Booking Details */
        .booking-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            margin-bottom: 30px;
        }

        .detail-section {
            margin-bottom: 20px;
        }

        .detail-section h4 {
            color: #eaeaea;
            margin-top: 0;
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 1px solid #444;
        }

        .detail-row {
            display: flex;
            margin-bottom: 10px;
        }

        .detail-label {
            font-weight: 500;
            color: #b3b3b3;
            min-width: 150px;
        }

        .detail-value {
            font-weight: 600;
        }

        /* Seat Map */
        .seat-map-container {
            margin-top: 30px;
        }

        .screen-display {
            text-align: center;
            font-weight: bold;
            margin: 20px 0;
            padding: 10px;
            background: #444;
            border-radius: 4px;
        }

        .seat-map {
            display: grid;
            grid-template-columns: repeat(10, 1fr);
            gap: 10px;
            margin-bottom: 20px;
        }

        .seat {
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 4px;
            font-weight: 500;
        }

        .seat.available {
            background-color: #444;
            color: #b3b3b3;
        }

        .seat.booked {
            background-color: #e74a3b;
            color: white;
        }

        .seat.selected {
            background-color: #4e73df;
            color: white;
        }

        /* Payment Summary */
        .payment-summary {
            background: #1f1f1f;
            border-radius: 8px;
            padding: 20px;
            margin-top: 30px;
        }

        .payment-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            padding-bottom: 10px;
            border-bottom: 1px solid #444;
        }

        .payment-row:last-child {
            border-bottom: none;
            font-weight: 600;
            font-size: 18px;
            color: #1cc88a;
        }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            justify-content: flex-end;
            gap: 15px;
            margin-top: 30px;
            border-top: 1px solid #444;
            padding-top: 20px;
        }

        .btn {
            padding: 10px 20px;
            border-radius: 4px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s;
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

        .btn-danger {
            background-color: #e74a3b;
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
            box-shadow: 0 4px 8px rgba(0,0,0,0.3);
        }

        /* Responsive */
        @media (max-width: 768px) {
            nav {
                width: 70px;
            }
            nav a span {
                display: none;
            }
            .main-content {
                margin-left: 70px;
                padding: 15px;
            }
            .booking-details {
                grid-template-columns: 1fr;
            }
            .seat-map {
                grid-template-columns: repeat(5, 1fr);
            }
        }
    </style>
</head>
<body>

<!-- Left Navigation -->
<nav>
    <a href="dashboard.jsp"><i class="fa fa-tachometer-alt"></i> <span>Dashboard</span></a>
    <a href="bookings.jsp" class="active"><i class="fa fa-ticket-alt"></i> <span>Bookings</span></a>
    <a href="showtimes.jsp"><i class="fa fa-clock"></i> <span>Showtimes</span></a>
    <a href="payments.jsp"><i class="fa fa-credit-card"></i> <span>Payments</span></a>
    <a href="customers.jsp"><i class="fa fa-users"></i> <span>Customers</span></a>
</nav>

<!-- Main Content -->
<div class="main-content">
    <div class="page-header">
        <h2>Booking Summary</h2>
        <div>
            <span class="badge badge-primary" style="padding: 8px 12px;">Booking #BK00123</span>
            <span class="badge badge-success" style="padding: 8px 12px; margin-left: 10px;">Confirmed</span>
        </div>
    </div>

    <div class="summary-card">
        <div class="booking-details">
            <div>
                <div class="detail-section">
                    <h4>Movie Details</h4>
                    <div class="detail-row">
                        <div class="detail-label">Movie:</div>
                        <div class="detail-value">Avengers: Endgame</div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Showtime:</div>
                        <div class="detail-value">Oct 15, 2023 | 18:00</div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Screen:</div>
                        <div class="detail-value">Screen 1 (IMAX)</div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Duration:</div>
                        <div class="detail-value">181 mins</div>
                    </div>
                </div>

                <div class="detail-section">
                    <h4>Customer Details</h4>
                    <div class="detail-row">
                        <div class="detail-label">Name:</div>
                        <div class="detail-value">John Smith</div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Email:</div>
                        <div class="detail-value">john.smith@example.com</div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Phone:</div>
                        <div class="detail-value">+1 555-123-4567</div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Booked On:</div>
                        <div class="detail-value">Oct 14, 2023 14:30</div>
                    </div>
                </div>
            </div>

            <div>
                <div class="detail-section">
                    <h4>Seat Details</h4>
                    <div class="detail-row">
                        <div class="detail-label">Total Tickets:</div>
                        <div class="detail-value">3</div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Selected Seats:</div>
                        <div class="detail-value">R-4 S-6, R-4 S-7, R-4 S-8</div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Ticket Type:</div>
                        <div class="detail-value">2 Adult, 1 Child</div>
                    </div>
                </div>

                <div class="detail-section">
                    <h4>Additional Info</h4>
                    <div class="detail-row">
                        <div class="detail-label">Booking Reference:</div>
                        <div class="detail-value">BK00123-XYZ456</div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Payment Method:</div>
                        <div class="detail-value">Credit Card (VISA ****1234)</div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">Special Requests:</div>
                        <div class="detail-value">Wheelchair access needed</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Seat Map Visualization -->
        <div class="seat-map-container">
            <h4>Seat Map</h4>
            <div class="screen-display">SCREEN</div>
            <div class="seat-map">
                <!-- Row 1 -->
                <div class="seat available">1</div>
                <div class="seat available">2</div>
                <div class="seat booked">3</div>
                <div class="seat booked">4</div>
                <div class="seat available">5</div>
                <div class="seat selected">6</div>
                <div class="seat selected">7</div>
                <div class="seat selected">8</div>
                <div class="seat available">9</div>
                <div class="seat available">10</div>

                <!-- Row 2 -->
                <div class="seat available">11</div>
                <div class="seat booked">12</div>
                <div class="seat booked">13</div>
                <div class="seat available">14</div>
                <div class="seat available">15</div>
                <div class="seat booked">16</div>
                <div class="seat booked">17</div>
                <div class="seat available">18</div>
                <div class="seat available">19</div>
                <div class="seat available">20</div>
            </div>
        </div>

        <!-- Payment Summary -->
        <div class="payment-summary">
            <h4>Payment Summary</h4>
            <div class="payment-row">
                <span>Ticket Price (3x ₹250):</span>
                <span>₹750</span>
            </div>
            <div class="payment-row">
                <span>Convenience Fee:</span>
                <span>₹50</span>
            </div>
            <div class="payment-row">
                <span>Taxes (18% GST):</span>
                <span>₹144</span>
            </div>
            <div class="payment-row">
                <span>Total Amount Paid:</span>
                <span>₹944</span>
            </div>
        </div>

        <!-- Action Buttons -->
        <div class="action-buttons">
            <button class="btn btn-danger">
                <i class="fa fa-times"></i> Cancel Booking
            </button>
            <button class="btn btn-secondary">
                <i class="fa fa-print"></i> Print Ticket
            </button>
            <button class="btn btn-success">
                <i class="fa fa-envelope"></i> Resend Email
            </button>
            <button class="btn btn-primary">
                <i class="fa fa-edit"></i> Modify Booking
            </button>
        </div>
    </div>
</div>

<!-- jQuery -->
<script src="js/jquery.min.js"></script>
<!-- Bootstrap Core JavaScript -->
<script src="js/bootstrap.min.js"></script>

<script>
    $(document).ready(function() {
        // Cancel booking confirmation
        $('.btn-danger').click(function() {
            if(confirm('Are you sure you want to cancel this booking? A refund will be processed.')) {
                alert('Booking cancelled. Refund initiated.');
                // In a real app, would submit the cancellation
            }
        });
    });
</script>

</body>
</html>
