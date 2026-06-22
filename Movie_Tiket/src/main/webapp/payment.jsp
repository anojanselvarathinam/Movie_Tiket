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
            <h1><a class="navbar-brand" href="index.html"><span class="faj fa-pljay ijcon-log" aria-hidden="true"></span>
                BookMyShowz </a></h1>

            <div class="collapse navbar-collapse" id="navbarSupportedContent">
            </div>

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

<div class="container" id="progress-container-id">
    <div class="row">
        <div class="col">
            <div class="px-0 pt-4 pb-0 mt-3 mb-3">
                <form id="paymentForm" enctype="multipart/form-data">
                    <ul id="progressbar" class="progressbar-class">
                        <li id="step1">Show timing selection</li>
                        <li id="step2">Seat Selection</li>
                        <li class="active" id="step3">Payment</li>
                        <li id="step4" class="not_active">E-Ticket</li>
                    </ul>
                    <br>
                    <fieldset>
                        <div id="payment_div">
                            <div class="payment-row">
                                <div class="col-75">
                                    <div class="payment-container">
                                        <div class="payment-row">
                                            <div class="col-50">
                                                <h3 id="payment-h3">Payment</h3>
                                                <h3>Total Amount: ₹<%= request.getParameter("amount") != null ? request.getParameter("amount") : "200" %></h3>
                                                <input type="hidden" name="amount" value="<%= request.getParameter("amount") != null ? request.getParameter("amount") : "200" %>">

                                                <div class="payment-row payment">
                                                    <div class="col-50 payment">
                                                        <label for="card" class="method card">
                                                            <div class="icon-container">
                                                                <i class="fa fa-cc-visa" style="color: navy"></i>
                                                                <i class="fa fa-cc-amex" style="color: blue"></i>
                                                                <i class="fa fa-cc-mastercard" style="color: red"></i>
                                                                <i class="fa fa-cc-discover" style="color: orange"></i>
                                                            </div>
                                                            <div class="radio-input">
                                                                <input type="radio" id="card" name="paymentMethod" value="Card" onchange="togglePaymentMethod()"/>
                                                                Pay with credit card
                                                            </div>
                                                        </label>
                                                    </div>
                                                    <div class="col-50 payment">
                                                        <label for="paypal" class="method paypal">
                                                            <div class="icon-container">
                                                                <i class="fa-solid fa-receipt" style="color: navy"></i>
                                                            </div>
                                                            <div class="radio-input">
                                                                <input id="paypal" type="radio" name="paymentMethod" value="Direct Deposit" checked onchange="togglePaymentMethod()">
                                                                Pay with Bank Slip
                                                            </div>
                                                        </label>
                                                    </div>
                                                </div>

                                                <!-- Card Payment Details -->
                                                <div id="cardDetails" style="display: none;">
                                                    <div class="payment-row">
                                                        <div class="col-50">
                                                            <label for="cname">Cardholder's Name</label>
                                                            <input type="text" id="cname" name="cardname" placeholder="Firstname Lastname" required />
                                                        </div>
                                                        <div class="col-50">
                                                            <label for="ccnum">Credit card number</label>
                                                            <input type="text" id="ccnum" name="cardnumber" placeholder="xxxx-xxxx-xxxx-xxxx"
                                                                   required maxlength="16" pattern="\d{16}" title="16-digit card number"/>
                                                        </div>
                                                    </div>
                                                    <div class="payment-row">
                                                        <div class="col-50">
                                                            <label for="expmonth">Exp Month</label>
                                                            <input type="text" id="expmonth" name="expmonth" placeholder="September" required />
                                                        </div>
                                                        <div class="col-50">
                                                            <div class="payment-row">
                                                                <div class="col-50">
                                                                    <label for="expyear">Exp Year</label>
                                                                    <input type="text" id="expyear" name="expyear" placeholder="yyyy" required />
                                                                </div>
                                                                <div class="col-50">
                                                                    <label for="cvv">CVV</label>
                                                                    <input type="text" id="cvv" name="cvv" placeholder="xxx" required maxlength="3" pattern="\d{3}" title="3-digit CVV"/>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- Bank Deposit Details -->
                                                <div id="depositDetails">
                                                    <h3>Bank Details</h3>
                                                    <p><strong>Bank Name:</strong> ABC Bank</p>
                                                    <p><strong>Account No:</strong> 123456789</p>
                                                    <p><strong>Branch:</strong> Colombo</p>
                                                    <label>Upload Deposit Slip:
                                                        <input type="file" name="depositSlip" id="depositSlip" accept="image/*" required>
                                                    </label>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <input type="button" name="next-step" class="next-step pay-btn" value="Confirm Payment" onclick="processPayment()"/>
                        <input type="button" name="previous-step" class="cancel-pay-btn" value="Cancel Payment"
                               onclick="location.href='index.html';" />
                    </fieldset>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        togglePaymentMethod(); // Ensure correct section is displayed on load
    });

    function togglePaymentMethod() {
        let method = document.querySelector('input[name="paymentMethod"]:checked').value;
        document.getElementById('cardDetails').style.display = (method === 'Card') ? 'block' : 'none';
        document.getElementById('depositDetails').style.display = (method === 'Direct Deposit') ? 'block' : 'none';

        // Toggle required attributes based on payment method
        if (method === 'Card') {
            document.getElementById('depositSlip').required = false;
            document.getElementById('cname').required = true;
            document.getElementById('ccnum').required = true;
            document.getElementById('expmonth').required = true;
            document.getElementById('expyear').required = true;
            document.getElementById('cvv').required = true;
        } else {
            document.getElementById('depositSlip').required = true;
            document.getElementById('cname').required = false;
            document.getElementById('ccnum').required = false;
            document.getElementById('expmonth').required = false;
            document.getElementById('expyear').required = false;
            document.getElementById('cvv').required = false;
        }
    }

    function validatePayment() {
        let method = document.querySelector('input[name="paymentMethod"]:checked').value;

        if (method === 'Card') {
            let cardNumber = document.getElementById('ccnum').value;
            let cvv = document.getElementById('cvv').value;

            let cardRegex = /^\d{16}$/; // 16-digit card number
            let cvvRegex = /^\d{3}$/; // 3-digit CVV

            if (!cardRegex.test(cardNumber)) {
                alert("Invalid Card Number. Enter a 16-digit number.");
                return false;
            }
            if (!cvvRegex.test(cvv)) {
                alert("Invalid CVV. Enter a 3-digit number.");
                return false;
            }
            if (!document.getElementById('expmonth').value || !document.getElementById('expyear').value) {
                alert("Please enter the expiry date.");
                return false;
            }
        } else if (method === 'Direct Deposit') {
            let depositSlip = document.getElementById('depositSlip').files.length;
            if (depositSlip === 0) {
                alert("Please upload the deposit slip.");
                return false;
            }
        }

        return true;
    }

    function processPayment() {
        if (!validatePayment()) return;

        let formData = new FormData(document.getElementById('paymentForm'));

        fetch('PaymentServlet', {
            method: 'POST',
            body: formData
        }).then(response => {
            if (response.ok) {
                alert("Payment successful!");
                window.location.href = "confirmation.jsp";
            } else {
                alert("Payment failed. Please try again.");
            }
        }).catch(error => {
            console.error('Payment error:', error);
            alert("An error occurred while processing the payment.");
        });
    }
</script>

<script type="text/javascript" src='https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.bundle.min.js'>
</script>
<script type="text/javascript" src='https://cdnjs.cloudflare.com/ajax/libs/jquery/3.2.1/jquery.min.js'></script>
<script src="assets/js/theme-change.js"></script>
</body>
</html>