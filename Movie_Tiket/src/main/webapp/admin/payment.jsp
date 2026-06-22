<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.io.*, java.util.*, java.nio.file.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin - Payment Records</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        /* Internal Bootstrap CSS (minified core) */
        .container-fluid{width:100%;padding-right:15px;padding-left:15px;margin-right:auto;margin-left:auto}
        .card{position:relative;display:flex;flex-direction:column;min-width:0;word-wrap:break-word;background-color:#fff;background-clip:border-box;border:1px solid rgba(0,0,0,.125);border-radius:.25rem}
        .card-header{padding:.75rem 1.25rem;margin-bottom:0;background-color:rgba(0,0,0,.03);border-bottom:1px solid rgba(0,0,0,.125)}
        .card-body{flex:1 1 auto;padding:1.25rem}
        .table{width:100%;margin-bottom:1rem;color:#212529;border-collapse:collapse}
        .table-bordered{border:1px solid #dee2e6}
        .table-striped tbody tr:nth-of-type(odd){background-color:rgba(0,0,0,.05)}
        .table-responsive{display:block;width:100%;overflow-x:auto;-webkit-overflow-scrolling:touch}
        .btn{display:inline-block;font-weight:400;text-align:center;white-space:nowrap;vertical-align:middle;user-select:none;border:1px solid transparent;padding:.375rem .75rem;font-size:1rem;line-height:1.5;border-radius:.25rem;transition:color .15s ease-in-out,background-color .15s ease-in-out,border-color .15s ease-in-out,box-shadow .15s ease-in-out}
        .btn-primary{color:#fff;background-color:#007bff;border-color:#007bff}
        .btn-danger{color:#fff;background-color:#dc3545;border-color:#dc3545}
        .btn-secondary{color:#fff;background-color:#6c757d;border-color:#6c757d}
        .btn-sm{padding:.25rem .5rem;font-size:.875rem;line-height:1.5;border-radius:.2rem}
        .badge{display:inline-block;padding:.25em .4em;font-size:75%;font-weight:700;line-height:1;text-align:center;white-space:nowrap;vertical-align:baseline;border-radius:.25rem}
        .badge-success{color:#fff;background-color:#28a745}
        .modal{position:fixed;top:0;left:0;z-index:1050;display:none;width:100%;height:100%;overflow:hidden;outline:0}
        .modal-dialog{position:relative;width:auto;margin:.5rem;pointer-events:none}
        .modal-content{position:relative;display:flex;flex-direction:column;width:100%;pointer-events:auto;background-color:#fff;background-clip:padding-box;border:1px solid rgba(0,0,0,.2);border-radius:.3rem;outline:0}
        .modal-header{display:flex;align-items:flex-start;justify-content:space-between;padding:1rem;border-bottom:1px solid #dee2e6;border-top-left-radius:.3rem;border-top-right-radius:.3rem}
        .modal-body{position:relative;flex:1 1 auto;padding:1rem}
        .modal-footer{display:flex;align-items:center;justify-content:flex-end;padding:1rem;border-top:1px solid #dee2e6}
        .fade{transition:opacity .15s linear}
        .show{display:block!important}
        .d-flex{display:flex!important}
        .justify-content-between{justify-content:space-between!important}
        .align-items-center{align-items:center!important}
        .mt-2{margin-top:.5rem!important}
        .mb-3{margin-bottom:1rem!important}
        .img-fluid{max-width:100%;height:auto}

        /* Custom CSS */
        body {
            background-color: #f8f9fa;
            padding-top: 20px;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
        }
        .card {
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        .card-header {
            background-color: #4e73df;
            color: white;
            border-radius: 10px 10px 0 0 !important;
        }
        .badge-warning {
            background-color: #f6c23e;
        }
        .badge-danger {
            background-color: #e74a3b;
        }
        .action-btn {
            padding: 5px 10px;
            margin: 0 3px;
        }
        .table-container {
            overflow-x: auto;
        }
        .slip-image {
            max-width: 100px;
            max-height: 60px;
            object-fit: contain;
        }
        .alert {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 1100;
            min-width: 300px;
            animation: fadeIn 0.3s;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .spinner-border-sm {
            width: 1rem;
            height: 1rem;
            border-width: 0.2em;
            vertical-align: text-top;
        }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="alert" style="display: none;"></div>

    <div class="card mb-4">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h5 class="m-0 font-weight-bold">Payment Records</h5>
            <a href="#" class="btn btn-light btn-sm" onclick="refreshData()">
                <i class="fas fa-sync-alt"></i> Refresh
            </a>
        </div>
        <div class="card-body">
            <div class="table-container">
                <table id="paymentsTable" class="table table-striped table-bordered" style="width:100%">
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Payment Method</th>
                        <th>Amount (RS)</th>
                        <th>Deposit Slip</th>
                        <th>Date/Time</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        String filePath = application.getRealPath("/WEB-INF/payments.txt");
                        List<String> payments = new ArrayList<>();

                        try {
                            if (Files.exists(Paths.get(filePath))) {
                                payments = Files.readAllLines(Paths.get(filePath));
                            }
                        } catch (IOException e) {
                            out.println("<script>showAlert('danger', 'Error loading payment data');</script>");
                        }

                        int counter = 1;
                        for (String payment : payments) {
                            if (payment.trim().isEmpty()) continue;
                            String[] parts = payment.split("\\|");
                            if (parts.length >= 3) {
                                String method = parts[0];
                                String amount = parts[1];
                                String slipFilename = parts[2].replace("Slip: ", "");
                                String status = "Completed";
                                String badgeClass = "badge-success";

                                // Generate random date for demo
                                String randomDate = "2023-" +
                                        String.format("%02d", new Random().nextInt(12)+1) + "-" +
                                        String.format("%02d", new Random().nextInt(28)+1) + " " +
                                        String.format("%02d", new Random().nextInt(24)) + ":" +
                                        String.format("%02d", new Random().nextInt(60));
                    %>
                    <tr>
                        <td><%= counter++ %></td>
                        <td><%= method %></td>
                        <td>RS <%= amount %></td>
                        <td>
                            <% if (slipFilename != null && !slipFilename.isEmpty()) { %>
                            <img src="../uploads/<%= slipFilename %>" alt="Deposit slip" class="slip-image">
                            <% } else { %>
                            N/A
                            <% } %>
                        </td>
                        <td><%= randomDate %></td>
                        <td><span class="badge <%= badgeClass %>"><%= status %></span></td>
                        <td>
                            <button class="btn btn-sm btn-primary action-btn"
                                    onclick="viewPayment('<%= method %>', '<%= amount %>', '<%= slipFilename %>')">
                                <i class="fas fa-eye"></i>
                            </button>
                            <button class="btn btn-sm btn-danger action-btn"
                                    onclick="confirmDelete(<%= counter-1 %>, '<%= method %>', '<%= amount %>')">
                                <i class="fas fa-trash"></i>
                            </button>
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

<!-- View Payment Modal -->
<div class="modal fade" id="viewPaymentModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Payment Details</h5>
                <button type="button" class="btn-close" onclick="closeModal('viewPaymentModal')">&times;</button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <strong>Method:</strong> <span id="viewMethod"></span>
                </div>
                <div class="mb-3">
                    <strong>Amount:</strong> RS <span id="viewAmount"></span>
                </div>
                <div class="mb-3">
                    <strong>Deposit Slip:</strong>
                    <div id="viewSlipContainer">
                        <img id="viewSlip" class="img-fluid mt-2" style="max-height: 300px;">
                    </div>
                </div>
                <div class="mb-3">
                    <strong>Date/Time:</strong> <span id="viewDate"></span>
                </div>
                <div class="mb-3">
                    <strong>Status:</strong> <span id="viewStatus" class="badge"></span>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" onclick="closeModal('viewPaymentModal')">Close</button>
            </div>
        </div>
    </div>
</div>

<!-- Delete Confirmation Modal -->
<div class="modal fade" id="deleteModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Confirm Deletion</h5>
                <button type="button" class="btn-close" onclick="closeModal('deleteModal')">&times;</button>
            </div>
            <div class="modal-body">
                <p>Are you sure you want to delete this payment record?</p>
                <p><strong>ID:</strong> <span id="deleteId"></span></p>
                <p><strong>Method:</strong> <span id="deleteMethod"></span></p>
                <p><strong>Amount:</strong> RS <span id="deleteAmount"></span></p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" onclick="closeModal('deleteModal')">Cancel</button>
                <button type="button" class="btn btn-danger" onclick="deletePayment()">Delete</button>
            </div>
        </div>
    </div>
</div>

<script>
    // Simple jQuery replacement for DOM manipulation
    function $(selector) {
        return document.querySelector(selector);
    }
    function $$(selector) {
        return document.querySelectorAll(selector);
    }

    // Modal functions
    function showModal(id) {
        const modal = document.getElementById(id);
        modal.style.display = 'block';
        modal.classList.add('show');
        document.body.style.overflow = 'hidden';
        document.body.style.paddingRight = '15px';
    }

    function closeModal(id) {
        const modal = document.getElementById(id);
        modal.style.display = 'none';
        modal.classList.remove('show');
        document.body.style.overflow = '';
        document.body.style.paddingRight = '';
    }

    // Alert function
    function showAlert(type, message) {
        const alertBox = $('.alert');
        alertBox.innerHTML = `
            <div class="alert alert-${type} alert-dismissible fade show" role="alert">
                ${message}
                <button type="button" class="btn-close" onclick="this.parentElement.style.display='none'">&times;</button>
            </div>
        `;
        alertBox.style.display = 'block';
        setTimeout(() => {
            alertBox.style.display = 'none';
        }, 5000);
    }

    // Payment functions
    function viewPayment(method, amount, slipFilename) {
        $('#viewMethod').textContent = method;
        $('#viewAmount').textContent = amount;

        const slipContainer = $('#viewSlipContainer');
        if (slipFilename && slipFilename !== '') {
            $('#viewSlip').src = '../uploads/' + slipFilename;
            $('#viewSlip').style.display = 'block';
            slipContainer.style.display = 'block';
        } else {
            slipContainer.innerHTML = '<p>No slip available</p>';
        }

        // Find the corresponding row in the table
        const rows = $$('#paymentsTable tbody tr');
        for (let row of rows) {
            if (row.cells[2].textContent.includes(amount)) {
                $('#viewDate').textContent = row.cells[4].textContent;
                $('#viewStatus').textContent = row.cells[5].querySelector('span').textContent;
                $('#viewStatus').className = row.cells[5].querySelector('span').className;
                break;
            }
        }

        showModal('viewPaymentModal');
    }

    var paymentToDelete = null;

    function confirmDelete(id, method, amount) {
        paymentToDelete = id;
        $('#deleteId').textContent = id;
        $('#deleteMethod').textContent = method;
        $('#deleteAmount').textContent = amount;
        showModal('deleteModal');
    }

    function deletePayment() {
        if (paymentToDelete) {
            const deleteBtn = $('#deleteModal .btn-danger');
            deleteBtn.disabled = true;
            deleteBtn.innerHTML = '<span class="spinner-border-sm"></span> Deleting...';

            // AJAX call to delete the payment
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'DeletePaymentServlet', true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
            xhr.onload = function() {
                if (xhr.status === 200) {
                    const response = JSON.parse(xhr.responseText);
                    if (response.success) {
                        closeModal('deleteModal');
                        showAlert('success', 'Payment deleted successfully');
                        setTimeout(() => {
                            location.reload();
                        }, 1500);
                    } else {
                        showAlert('danger', response.error || 'Error deleting payment');
                        closeModal('deleteModal');
                    }
                } else {
                    showAlert('danger', 'Error deleting payment: ' + xhr.statusText);
                    closeModal('deleteModal');
                }
                deleteBtn.disabled = false;
                deleteBtn.textContent = 'Delete';
            };
            xhr.onerror = function() {
                showAlert('danger', 'Network error occurred');
                closeModal('deleteModal');
                deleteBtn.disabled = false;
                deleteBtn.textContent = 'Delete';
            };
            xhr.send('id=' + encodeURIComponent(paymentToDelete));
        }
    }

    function refreshData() {
        location.reload();
    }

    // Initialize DataTable-like functionality
    document.addEventListener('DOMContentLoaded', function() {
        // Simple sorting functionality
        const headers = $$('#paymentsTable thead th');
        headers.forEach((header, index) => {
            header.style.cursor = 'pointer';
            header.onclick = function() {
                sortTable(index);
            };
        });
    });

    function sortTable(columnIndex) {
        const table = $('#paymentsTable');
        const tbody = table.querySelector('tbody');
        const rows = Array.from(tbody.querySelectorAll('tr'));

        rows.sort((a, b) => {
            const aText = a.cells[columnIndex].textContent.trim();
            const bText = b.cells[columnIndex].textContent.trim();

            // Check if values are numeric
            const aNum = parseFloat(aText.replace(/[^\d.-]/g, ''));
            const bNum = parseFloat(bText.replace(/[^\d.-]/g, ''));

            if (!isNaN(aNum) && !isNaN(bNum)) {
                return aNum - bNum;
            }
            return aText.localeCompare(bText);
        });

        // Reverse if already sorted
        if (table.dataset.sortColumn === String(columnIndex)) {
            rows.reverse();
            table.dataset.sortDirection = table.dataset.sortDirection === 'asc' ? 'desc' : 'asc';
        } else {
            table.dataset.sortColumn = columnIndex;
            table.dataset.sortDirection = 'asc';
        }

        // Rebuild table
        rows.forEach(row => tbody.appendChild(row));
    }
</script>

<!-- Font Awesome Icons (embedded) -->
<script>
    // Simple icon replacement
    document.addEventListener('DOMContentLoaded', function() {
        const icons = {
            'fa-sync-alt': '↻',
            'fa-eye': '👁️',
            'fa-trash': '🗑️'
        };

        document.querySelectorAll('[class*="fa-"]').forEach(el => {
            const iconClass = Array.from(el.classList).find(c => c.startsWith('fa-'));
            if (iconClass && icons[iconClass]) {
                el.textContent = icons[iconClass];
            }
        });
    });
</script>
</body>
</html>