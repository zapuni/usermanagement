<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.user_management.model.User" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
</head>
<body>
<% User user = (User) session.getAttribute("user"); %>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <a class="navbar-brand" href="#">User Information</a>
    <div class="navbar-nav ml-auto">
        <span class="navbar-text">Welcome, <%= user.getFullname() %></span>
        <a class="nav-link" href="logout">Logout</a>
    </div>
</nav>

<div class="container mt-4">
    <div class="row">
        <div class="col-md-8">
            <h2>User Profile</h2>
            <div class="card">
                <div class="card-body">
                    <p><strong>Full Name:</strong> <%= user.getFullname() %></p>
                    <p><strong>Username:</strong> <%= user.getUsername() %></p>
                    <p><strong>Email:</strong> <%= user.getEmail() %></p>
                    <p><strong>Phone:</strong> <%= user.getPhone() != null ? user.getPhone() : "N/A" %></p>
                    <p><strong>Address:</strong> <%= user.getAddress() != null ? user.getAddress() : "N/A" %></p>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <h3>Quick Actions</h3>
            <div class="list-group">
                <!-- <a href="list" class="list-group-item list-group-item-action">View All Users</a> -->
                <a href="logout" class="list-group-item list-group-item-action">Logout</a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
