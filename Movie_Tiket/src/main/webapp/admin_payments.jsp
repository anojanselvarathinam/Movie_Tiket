<%@ page import="java.io.*, java.util.*" %>
<%
    String filePath = application.getRealPath("/WEB-INF/payments.txt");
    List<String[]> payments = new ArrayList<>();
    File file = new File(filePath);
    if (file.exists()) {
        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                payments.add(line.split("\\|"));
            }
        }
    }
%>

<html>
<head>
    <title>Admin - Manage Payments</title>
    <script>
        function deletePayment(index) {
            if (confirm("Are you sure you want to delete this payment?")) {
                window.location.href = "DeletePaymentServlet?index=" + index;
            }
        }

        function editPayment(index, method, amount, details) {
            document.getElementById('editIndex').value = index;
            document.getElementById('editMethod').value = method;
            document.getElementById('editAmount').value = amount;
            document.getElementById('editDetails').value = details;
            document.getElementById('editForm').style.display = 'block';
        }
    </script>
</head>
<body>
<h2>Payment Records</h2>
<table border="1">
    <tr>
        <th>Payment Method</th>
        <th>Amount</th>
        <th>Details</th>
        <th>Actions</th>
    </tr>
    <% for (int i = 0; i < payments.size(); i++) { %>
    <tr>
        <td><%= payments.get(i)[0] %></td>
        <td>Rs. <%= payments.get(i)[1] %></td>
        <td><%= payments.get(i)[2] %></td>
        <td>
            <button onclick="editPayment('<%= i %>', '<%= payments.get(i)[0] %>', '<%= payments.get(i)[1] %>', '<%= payments.get(i)[2] %>')">Edit</button>
            <button onclick="deletePayment('<%= i %>')">Delete</button>
        </td>
    </tr>
    <% } %>
</table>

<div id="editForm" style="display:none;">
    <h3>Edit Payment</h3>
    <form action="EditPaymentServlet" method="post">
        <input type="hidden" id="editIndex" name="index">
        <label>Method: <input type="text" id="editMethod" name="method" required></label><br>
        <label>Amount: <input type="text" id="editAmount" name="amount" required></label><br>
        <label>Details: <input type="text" id="editDetails" name="details" required></label><br>
        <button type="submit">Update</button>
    </form>
</div>
</body>
</html>
