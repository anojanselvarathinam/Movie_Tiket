<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Ticket Booking</title>
    <link rel="stylesheet" type="text/css" href="assets/css/style-starter.css">
    <link rel="stylesheet" href="https://npmcdn.com/flickity@2/dist/flickity.css">
    <link rel="stylesheet" type="text/css" href="assets/css/progress.css">
    <link rel="stylesheet" type="text/css" href="assets/css/ticket-booking.css">
</head>

<body>
<header id="site-header" class="w3l-header fixed-top">
    <nav class="navbar navbar-expand-lg navbar-light fill px-lg-0 py-0 px-3">
        <div class="container">
            <h1><a class="navbar-brand" href="index.jsp"><span class="faj fa-pljay ijcon-log" aria-hidden="true"></span>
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

<div class="container" id="progress-container-id">
    <div class="row">
        <div class="col">
            <div class="px-0 pt-4 pb-0 mt-3 mb-3">
                <form id="form" action="BookTicketServlet" method="post">
                    <!-- Hidden field for movie title -->
                    <input type="hidden" name="movieTitle" value="<%= request.getParameter("title") %>">

                    <ul id="progressbar" class="progressbar-class">
                        <li class="active" id="step1">Show timing selection</li>
                        <li id="step2" class="not_active">Seat Selection</li>
                        <li id="step3" class="not_active">Payment</li>
                        <li id="step4" class="not_active">E-Ticket</li>
                    </ul>
                    <br>
                    <fieldset>
                        <div id="screen-select-div">
                            <h2>Show time Selection</h2>
                            <div class="carousel carousel-nav" data-flickity='{"contain": true, "pageDots": false }'>
                                <div class="carousel-cell" id="1" onclick="myFunction(1)">
                                    <div class="date-numeric">28</div>
                                    <div class="date-day">Today</div>
                                    <input type="hidden" name="selectedDate" value="2025-03-28">
                                </div>

                                <div class="carousel-cell" id="2" onclick="myFunction(2)">
                                    <div class="date-numeric">29</div>
                                    <div class="date-day">Tomorrow</div>
                                    <input type="hidden" name="selectedDate" value="2025-03-29">
                                </div>
                                <div class="carousel-cell" id="3" onclick="myFunction(3)">
                                    <div class="date-numeric">30</div>
                                    <div class="date-day">Day After</div>
                                    <input type="hidden" name="selectedDate" value="2025-03-30">
                                </div>
                            </div>
                            <ul class="time-ul">
                                <li class="time-li">
                                    <div class="screens">
                                        Screen 1
                                        <input type="hidden" name="screenValue1" value="Screen 1">
                                    </div>
                                    <div class="time-btn">
                                        <button type="button" class="screen-time" onclick="selectTime('10:00 AM', this)">
                                            10:00 AM
                                        </button>
                                        <button type="button" class="screen-time" onclick="selectTime('1:00 PM', this)">
                                            1:00 PM
                                        </button>
                                        <button type="button" class="screen-time" onclick="selectTime('4:00 PM', this)">
                                            4:00 PM
                                        </button>
                                    </div>
                                </li>
                                <li class="time-li">
                                    <div class="screens">
                                        Screen 2
                                        <input type="hidden" name="screenValue2" value="Screen 2">
                                    </div>
                                    <div class="time-btn">
                                        <button type="button" class="screen-time" onclick="selectTime('7:00 PM', this)">
                                            7:00 PM
                                        </button>
                                        <button type="button" class="screen-time" onclick="selectTime('10:00 PM', this)">
                                            10:00 PM
                                        </button>
                                    </div>
                                </li>
                                <li class="time-li">
                                    <div class="screens">
                                        Screen 3
                                        <input type="hidden" name="screenValue3" value="Screen 3">
                                    </div>
                                    <div class="time-btn">
                                        <button type="button" class="screen-time" onclick="selectTime('10:00 AM', this)">
                                            10:00 AM
                                        </button>
                                        <button type="button" class="screen-time" onclick="selectTime('4:00 PM', this)">
                                            4:00 PM
                                        </button>
                                        <button type="button" class="screen-time" onclick="selectTime('10:00 PM', this)">
                                            10:00 PM
                                        </button>
                                    </div>
                                </li>
                            </ul>
                            <!-- Hidden fields for selected values -->
                            <input type="hidden" id="selectedDate" name="selectedDate" value="">
                            <input type="hidden" id="selectedScreen" name="selectedScreen" value="">
                            <input type="hidden" id="selectedTime" name="selectedTime" value="">
                        </div>
                        <input id="screen-next-btn" type="submit" name="next-step" class="next-step" value="Continue Booking" disabled />
                    </fieldset>
                </form>
            </div>
        </div>
    </div>
</div>
</body>
<script>
    let prevId = "1";
    let selectedDate = "";
    let selectedScreen = "";
    let selectedTime = "";

    window.onload = function () {
        document.getElementById("screen-next-btn").disabled = true;
    }

    function selectTime(time, element) {
        // Reset all buttons
        document.querySelectorAll('.screen-time').forEach(btn => {
            btn.style.backgroundColor = '';
        });

        // Highlight selected button
        element.style.backgroundColor = '#df0e62';

        // Set the selected time
        selectedTime = time;
        document.getElementById('selectedTime').value = time;

        // Get the screen from the parent li
        selectedScreen = element.closest('.time-li').querySelector('.screens').textContent.trim();
        document.getElementById('selectedScreen').value = selectedScreen;

        // Enable the continue button
        document.getElementById("screen-next-btn").disabled = false;
    }

    function myFunction(id) {
        document.getElementById(prevId).style.background = "rgb(243, 235, 235)";
        document.getElementById(id).style.background = "#df0e62";

        // Set the selected date based on the clicked cell
        selectedDate = document.querySelector(`#${id} input[type="hidden"]`).value;
        document.getElementById('selectedDate').value = selectedDate;

        prevId = id;

        // Disable continue button until time is selected
        if (!selectedTime) {
            document.getElementById("screen-next-btn").disabled = true;
        }
    }
</script>

<script src="https://npmcdn.com/flickity@2/dist/flickity.pkgd.js"></script>
<script type="text/javascript" src='https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.bundle.min.js'>
</script>
<script type="text/javascript" src='https://cdnjs.cloudflare.com/ajax/libs/jquery/3.2.1/jquery.min.js'></script>
<script src="assets/js/theme-change.js"></script>
</html>