<%@ page import="java.io.*, java.util.*" %>
<%
    String paymentId = request.getParameter("paymentId");
    String filePath = application.getRealPath("/") + "payment.txt";
    String amount = "", method = "", status = "";

    BufferedReader reader = new BufferedReader(new FileReader(filePath));
    String line;
    List<String> lines = new ArrayList<>();

    while ((line = reader.readLine()) != null) {
        String[] data = line.split(",");
        if (data.length == 5) {
            if (data[0].equals(paymentId)) {
                amount = data[2];
                method = data[3];
                status = data[4];
            }
            lines.add(line);
        }
    }
    reader.close();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Payment</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="container mt-5">
<h2>Edit Payment</h2>
<form action="UpdatePaymentServlet" method="post">
    <input type="hidden" name="paymentId" value="<%= paymentId %>">
    <div class="mb-3">
        <label class="form-label">Amount (₹)</label>
        <input type="text" class="form-control" name="amount" value="<%= amount %>" required>
    </div>
    <div class="mb-3">
        <label class="form-label">Payment Method</label>
        <input type="text" class="form-control" name="method" value="<%= method %>" required>
    </div>
    <div class="mb-3">
        <label class="form-label">Status</label>
        <select name="status" class="form-control">
            <option value="Pending" <%= status.equals("Pending") ? "selected" : "" %>>Pending</option>
            <option value="Completed" <%= status.equals("Completed") ? "selected" : "" %>>Completed</option>
            <option value="Failed" <%= status.equals("Failed") ? "selected" : "" %>>Failed</option>
        </select>
    </div>
    <button type="submit" class="btn btn-success">Update Payment</button>
</form>
</body>
</html>
