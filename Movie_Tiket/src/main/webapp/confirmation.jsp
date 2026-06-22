<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>E-Ticket</title>
    <link rel="stylesheet" type="text/css" href="assets/css/style-starter.css">
    <link rel="stylesheet" type="text/css" href="assets/css/e-ticket.css">
    <link href="https://fonts.googleapis.com/css?family=Yanone+Kaffeesatz:400,700" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>

<body>
<header id="site-header" class="w3l-header fixed-top">
    <nav class="navbar navbar-expand-lg navbar-light fill px-lg-0 py-0 px-3">
        <div class="container">
            <h1><a class="navbar-brand" href="index.html"><span class="faj fa-pljay ijcon-log" aria-hidden="true"></span>
                BookMyShowz </a></h1>

            <div class="Login_SignUp" id="login_s">
                <a class="nav-link" href="sign_in.html"><i class="fa fa-user-circle-o"></i></a>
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

<div class="container">
    <div class="row">
        <div class="col">
            <div class="px-0 pt-4 pb-0 mt-3 mb-3">
                <h2>E-Ticket</h2>
                <div class="ticket-body">
                    <div class="ticket">
                        <div class="holes-top"></div>
                        <div class="title">
                            <p class="cinema">MyShowz Entertainment</p>
                            <p class="movie-title">${movieName}</p>
                        </div>
                        <div class="poster">
                            <img src="${moviePoster}" alt="Movie Poster" />
                        </div>
                        <div class="info">
                            <table class="info-table ticket-table">
                                <tr>
                                    <th>SCREEN</th>
                                    <th>ROW</th>
                                    <th>SEAT</th>
                                </tr>
                                <tr>
                                    <td class="bigger">${screenNumber}</td>
                                    <td class="bigger">${seatRow}</td>
                                    <td class="bigger">${seatNumber}</td>
                                </tr>
                            </table>
                            <table class="info-table ticket-table">
                                <tr>
                                    <th>PRICE</th>
                                    <th>DATE</th>
                                    <th>TIME</th>
                                </tr>
                                <tr>
                                    <td>RS.${ticketPrice}</td>
                                    <td>${showDate}</td>
                                    <td>${showTime}</td>
                                </tr>
                            </table>
                        </div>
                        <div class="holes-lower"></div>
                        <div class="serial">
                            <table class="barcode ticket-table">
                                <tr>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                    <td style="background-color:black;"></td>
                                    <td style="background-color:white;"></td>
                                </tr>
                            </table>
                            <table class="numbers ticket-table">
                                <tr>
                                    <td>9</td>
                                    <td>1</td>
                                    <td>7</td>
                                    <td>3</td>
                                    <td>7</td>
                                    <td>5</td>
                                    <td>4</td>
                                    <td>4</td>
                                    <td>4</td>
                                    <td>5</td>
                                    <td>4</td>
                                    <td>1</td>
                                    <td>4</td>
                                    <td>7</td>
                                    <td>8</td>
                                    <td>7</td>
                                    <td>3</td>
                                    <td>4</td>
                                    <td>1</td>
                                    <td>4</td>
                                    <td>5</td>
                                    <td>2</td>
                                </tr>
                            </table>
                        </div>
                    </div>
                </div>
                <input type="button" class="home-page-btn" value="Browse to Home Page" onclick="location.href='index.html';" />
            </div>
        </div>
    </div>
</div>

<script src="assets/js/theme-change.js"></script>
</body>
</html>