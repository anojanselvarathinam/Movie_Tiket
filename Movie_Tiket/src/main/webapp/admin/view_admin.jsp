<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Details</title>
    <link href="../css/bootstrap.min.css" rel='stylesheet' type='text/css' />
    <style>
        .detail-item {
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
        }
        .detail-label {
            font-weight: 600;
            color: #555;
        }
        .detail-value {
            color: #333;
        }
    </style>
</head>
<body>
<nav>
    <!-- Your admin navigation -->
</nav>

<div class="main-content">
    <div class="page-header">
        <h2>Admin Details: ${username}</h2>
    </div>

    <div class="card">
        <div class="card-body">
            <div class="detail-item">
                <div class="detail-label">Username:</div>
                <div class="detail-value">${username}</div>
            </div>

            <div class="detail-item">
                <div class="detail-label">Email:</div>
                <div class="detail-value">${email}</div>
            </div>

            <div class="detail-item">
                <div class="detail-label">Phone:</div>
                <div class="detail-value">${phone}</div>
            </div>

            <div class="detail-item">
                <div class="detail-label">Role:</div>
                <div class="detail-value">
                    <span class="badge badge-primary">${role}</span>
                </div>
            </div>

            <div class="text-center mt-4">
                <a href="admin_list.jsp" class="btn btn-primary">
                    <i class="fa fa-arrow-left"></i> Back to Admin List
                </a>
            </div>
        </div>
    </div>
</div>
</body>
</html>