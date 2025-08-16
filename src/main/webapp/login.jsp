<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>User Login</title>
  <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
</head>
<body>
<div class="container">
  <div class="row justify-content-center">
    <div class="col-md-4">
      <div class="card mt-5">
        <div class="card-header">
          <h3 class="text-center">Login</h3>
        </div>
        <div class="card-body">
          <% if (request.getAttribute("message") != null) { %>
          <div class="alert alert-success"><%= request.getAttribute("message") %></div>
          <% } %>

          <% if (request.getAttribute("error") != null) { %>
          <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
          <% } %>

          <form action="login-user" method="post">
            <div class="form-group">
              <label>Username</label>
              <input type="text" class="form-control" name="username"
                     value="<%= request.getAttribute("username") != null ? request.getAttribute("username") : "" %>" required>
            </div>

            <div class="form-group">
              <label>Password</label>
              <input type="password" class="form-control" name="password" required>
            </div>

            <button type="submit" class="btn btn-primary btn-block">Login</button>
          </form>

          <div class="text-center mt-3">
            <a href="register">Don't have an account? Register here</a>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
</body>
</html>
