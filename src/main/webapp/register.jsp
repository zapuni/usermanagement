<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Registration</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
</head>
<body>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card mt-5">
                <div class="card-header">
                    <h3 class="text-center">User Registration</h3>
                </div>
                <div class="card-body">
                    <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
                    <% } %>

                    <form action="register-user" method="post">
                        <div class="form-group">
                            <label>Full Name *</label>
                            <input type="text" class="form-control" name="fullname"
                                   value="<%= request.getAttribute("fullname") != null ? request.getAttribute("fullname") : "" %>" required>
                        </div>

                        <div class="form-group">
                            <label>Username *</label>
                            <input type="text" class="form-control" name="username"
                                   value="<%= request.getAttribute("username") != null ? request.getAttribute("username") : "" %>" required>
                        </div>

                        <div class="form-group">
                            <label>Email *</label>
                            <input type="email" class="form-control" name="email"
                                   value="<%= request.getAttribute("email") != null ? request.getAttribute("email") : "" %>" required>
                        </div>

                        <div class="form-group">
                            <label>Password *</label>
                            <input type="password" class="form-control" name="password" required>
                        </div>

                        <div class="form-group">
                            <label>Phone</label>
                            <input type="text" class="form-control" name="phone"
                                   value="<%= request.getAttribute("phone") != null ? request.getAttribute("phone") : "" %>">
                        </div>

                        <div class="form-group">
                            <label>Address</label>
                            <textarea class="form-control" name="address" rows="3"><%= request.getAttribute("address") != null ? request.getAttribute("address") : "" %></textarea>
                        </div>

                        <button type="submit" class="btn btn-primary btn-block">Register</button>
                    </form>

                    <div class="text-center mt-3">
                        <a href="login">Already have an account? Login here</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
