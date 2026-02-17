<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.library.DataStore" %>
<%@ page import="com.library.User" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String username = (String) session.getAttribute("user");
    User user = DataStore.getUser(username);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Profile - Library Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .profile-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 40px 0;
            margin-bottom: 30px;
            border-radius: 8px;
        }
        .profile-card {
            border-left: 4px solid #667eea;
            border-radius: 8px;
        }
    </style>
</head>
<body>
    <%@ include file="header.jsp" %>

    <div class="container mt-5">
        <div class="profile-header text-center">
            <h1><i class="bi bi-person-circle"></i> <%= username %></h1>
            <p class="lead">Member since 2025</p>
        </div>

        <div class="row">
            <div class="col-md-6">
                <div class="card profile-card mb-4">
                    <div class="card-header bg-primary text-white">
                        <h5 class="card-title mb-0"><i class="bi bi-info-circle"></i> Account Information</h5>
                    </div>
                    <div class="card-body">
                        <p><strong>Username:</strong> <%= username %></p>
                        <p><strong>Member ID:</strong> <%= user != null ? user.getId().toString() : "N/A" %></p>
                        <p><strong>Status:</strong> <span class="badge bg-success">Active</span></p>
                        <p><strong>Account Type:</strong> Regular Member</p>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card profile-card mb-4">
                    <div class="card-header bg-info text-white">
                        <h5 class="card-title mb-0"><i class="bi bi-gear"></i> Settings</h5>
                    </div>
                    <div class="card-body">
                        <button class="btn btn-outline-primary btn-block mb-2 w-100">Change Password</button>
                        <button class="btn btn-outline-secondary btn-block mb-2 w-100">Email Preferences</button>
                        <button class="btn btn-outline-danger btn-block w-100" onclick="confirmLogout()">Logout</button>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-md-12">
                <div class="card profile-card">
                    <div class="card-header bg-success text-white">
                        <h5 class="card-title mb-0"><i class="bi bi-bookmark"></i> Library Preferences</h5>
                    </div>
                    <div class="card-body">
                        <div class="form-check form-switch mb-3">
                            <input class="form-check-input" type="checkbox" id="emailNotifications" checked>
                            <label class="form-check-label" for="emailNotifications">
                                Receive email notifications for due dates
                            </label>
                        </div>
                        <div class="form-check form-switch mb-3">
                            <input class="form-check-input" type="checkbox" id="recommendedBooks" checked>
                            <label class="form-check-label" for="recommendedBooks">
                                Receive personalized book recommendations
                            </label>
                        </div>
                        <div class="form-check form-switch">
                            <input class="form-check-input" type="checkbox" id="availableBooks" checked>
                            <label class="form-check-label" for="availableBooks">
                                Notify me when reserved books become available
                            </label>
                        </div>
                        <hr>
                        <button class="btn btn-primary">Save Preferences</button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <footer class="bg-dark text-white text-center py-4 mt-5">
        <p>&copy; 2025 Library Management System. All rights reserved.</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function confirmLogout() {
            if (confirm("Are you sure you want to logout?")) {
                window.location.href = "logout";
            }
        }
    </script>
</body>
</html>
