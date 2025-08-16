<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Error</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <div class="card-header bg-danger text-white">
                    <h3 class="text-center">An Error Occurred</h3>
                </div>
                <div class="card-body">
                    <p class="text-center">We are sorry, but something went wrong.</p>
                    <p class="text-center">Please try again later or contact support if the issue persists.</p>
                    <hr>
                    <p class="text-center text-muted">
                        <small>Error Details:</small><br>
                        <small>${exception.message}</small>
                    </p>
                    <div class="text-center">
                        <a href="index.jsp" class="btn btn-primary">Go to Home page</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>