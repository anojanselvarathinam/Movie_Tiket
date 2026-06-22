<!DOCTYPE html>
<html lang="en">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <meta name="keywords" content="Movie Ticket Booking Widget" />
    <link href="css/style.css" rel="stylesheet" type="text/css" media="all" />
    <script src="js/jquery-1.11.0.min.js"></script>
    <script src="js/jquery.seat-charts.js"></script>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Ticket Booking</title>
    <link rel="stylesheet" type="text/css" href="assets/css/style-starter.css">
    <link rel="stylesheet" href="https://npmcdn.com/flickity@2/dist/flickity.css">
    <link rel="stylesheet" type="text/css" href="assets/css/progress.css">
    <link rel="stylesheet" type="text/css" href="assets/css/ticket-booking.css">
    <link rel="stylesheet" type="text/css" href="assets/css/e-ticket.css">
    <link rel="stylesheet" type="text/css" href="assets/css/payment.css" />
    <link href="https://fonts.googleapis.com/css?family=Yanone+Kaffeesatz:400,700" rel="stylesheet">
    <style>
        .content {
            max-width: 1000px;
            margin: 0 auto;
            padding: 20px;
        }
        .front {
            text-align: center;
            margin-bottom: 20px;
            font-weight: bold;
            background: #333;
            color: white;
            padding: 10px;
        }
        .clear {
            clear: both;
        }
        .scrollbar1 {
            height: 150px;
            overflow-y: auto;
        }
    </style>
</head>
<body>
<header id="site-header" class="w3l-header fixed-top">
    <nav class="navbar navbar-expand-lg navbar-light fill px-lg-0 py-0 px-3">
        <div class="container">
            <h1><a class="navbar-brand" href="index.html"><span class="faj fa-pljay ijcon-log" aria-hidden="true"></span>
                BookMyShowz </a></h1>

            <div class="collapse navbar-collapse" id="navbarSupportedContent">
            </div>

            <div class="Login_SignUp" id="login_s">
                <a class="nav-link" href="signin.jsp"><i class="fa fa-user-circle-o"></i></a>
            </div>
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

<ul id="progressbar" class="progressbar-class">
    <li class="active" id="step1">Show timing selection</li>
    <li id="step2" class="not_active">Seat Selection</li>
    <li id="step3" class="not_active">Payment</li>
    <li id="step4" class="not_active">E-Ticket</li>
</ul>
<div class="content">
    <h2>Seat Booking for <span id="movie-title"><%= request.getParameter("title") %></span></h2>
    <div class="main">
        <div class="demo">
            <div id="seat-map">
                <div class="front">SCREEN</div>
            </div>
            <div class="booking-details">
                <ul class="book-left">
                    <li>Movie </li>
                    <li>Time </li>
                    <li>Tickets</li>
                    <li>Total</li>
                    <li>Selected Seats</li>
                </ul>
                <ul class="book-right">
                    <li>: <span id="movie-title-display"><%= request.getParameter("title") %></span></li>
                    <li>: <span id="show-time"><%= new java.text.SimpleDateFormat("MMMM dd, HH:mm").format(new java.util.Date()) %></span></li>
                    <li>: <span id="counter">0</span></li>
                    <li>: <b><i>₹</i><span id="total">0</span></b></li>
                </ul>
                <div class="clear"></div>
                <ul id="selected-seats" class="scrollbar scrollbar1"></ul>
                <button id="proceed-to-payment" type="button" style="padding: 10px 20px; background: #4CAF50; color: white; border: none; cursor: pointer;">Proceed to Payment</button>
                <div id="legend"></div>
            </div>

            <script type="text/javascript">
                var price = 800; // ₹800 per seat
                var movieTitle = document.getElementById('movie-title').textContent;

                $(document).ready(function () {
                    var $cart = $('#selected-seats'),
                        $counter = $('#counter'),
                        $total = $('#total');

                    var sc = $('#seat-map').seatCharts({
                        map: [
                            'aaaaaaaaaa',
                            'aaaaaaaaaa',
                            '__________',
                            'aaaaaaaa__',
                            'aaaaaaaaaa',
                            'aaaaaaaaaa',
                            'aaaaaaaaaa',
                            'aaaaaaaaaa',
                            'aaaaaaaaaa',
                            '__aaaaaa__'
                        ],
                        naming: {
                            top: false,
                            getLabel: function (character, row, column) {
                                return column;
                            }
                        },
                        legend: {
                            node: $('#legend'),
                            items: [
                                ['a', 'available', 'Available'],
                                ['a', 'unavailable', 'Sold'],
                                ['a', 'selected', 'Selected']
                            ]
                        },
                        click: function () {
                            if (this.status() == 'available') {
                                $('<li>Row ' + (this.settings.row + 1) + ' - Seat ' + this.settings.label + '</li>')
                                    .attr('id', 'cart-item-' + this.settings.id)
                                    .data('seatId', this.settings.id)
                                    .appendTo($cart);

                                $counter.text(sc.find('selected').length);
                                $total.text(recalculateTotal(sc));
                                return 'selected';

                            } else if (this.status() == 'selected') {
                                $('#cart-item-' + this.settings.id).remove();
                                $counter.text(sc.find('selected').length);
                                $total.text(recalculateTotal(sc));
                                return 'available';

                            } else if (this.status() == 'unavailable') {
                                return 'unavailable';
                            } else {
                                return this.style();
                            }
                        }
                    });

                    // Mark already booked seats
                    fetch('GetBookedSeatsServlet?movieTitle=' + encodeURIComponent(movieTitle))
                        .then(response => {
                            if (!response.ok) {
                                throw new Error('Network response was not ok');
                            }
                            return response.json();
                        })
                        .then(bookedSeats => {
                            const formattedSeats = bookedSeats.map(seat => {
                                const rowLetter = seat.charAt(0);
                                const seatNumber = seat.substring(1);
                                const rowNumber = rowLetter.charCodeAt(0) - 'A'.charCodeAt(0);
                                return rowNumber + '_' + seatNumber;
                            });
                            sc.get(formattedSeats).status('unavailable');
                        })
                        .catch(error => console.error('Error loading booked seats:', error));

                    $('#proceed-to-payment').click(bookSeats);
                });

                function recalculateTotal(sc) {
                    return sc.find('selected').length * price;
                }

                function bookSeats() {
                    const selectedSeats = [];
                    $('#selected-seats li').each(function () {
                        const seatText = $(this).text();
                        const matches = seatText.match(/Row (\d+) - Seat (\d+)/);
                        if (matches) {
                            const rowNumber = parseInt(matches[1]);
                            const seatNumber = matches[2];
                            const rowLetter = String.fromCharCode('A'.charCodeAt(0) + rowNumber - 1);
                            selectedSeats.push(rowLetter + seatNumber);
                        }
                    });

                    if (selectedSeats.length === 0) {
                        alert("Please select at least one seat.");
                        return;
                    }

                    const totalAmount = selectedSeats.length * price;

                    fetch('SeatBookingServlet', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                        body: new URLSearchParams({
                            movieTitle: movieTitle,
                            seats: selectedSeats.join(',')
                        })
                    }).then(response => {
                        if (response.ok) {
                            alert("Seats booked successfully!");
                            window.location.href = 'payment.jsp?amount=' + totalAmount + '&movieTitle=' + encodeURIComponent(movieTitle);
                        } else {
                            return response.text().then(message => {
                                throw new Error(message || 'Unknown error occurred');
                            });
                        }
                    }).catch(error => {
                        alert("Booking failed. " + error.message);
                    });
                }
            </script>
        </div>
    </div>
</div>
</body>
</html>