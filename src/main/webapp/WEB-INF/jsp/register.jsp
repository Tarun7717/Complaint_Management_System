<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CMS - Register</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body class="auth-body">

<div class="auth-wrapper">
    <div class="auth-card card shadow-lg border-0" style="max-width:480px;">
        <div class="card-body p-5">

            <div class="text-center mb-4">
                <div class="auth-icon mb-3">
                    <i class="bi bi-person-plus-fill"></i>
                </div>
                <h3 class="fw-bold">Create Account</h3>
                <p class="text-muted">Join the CMS Portal</p>
            </div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger alert-dismissible fade show">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i>${error}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/register" method="POST" novalidate>

                <div class="mb-3">
                    <label for="name" class="form-label fw-semibold">Full Name</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-person-fill"></i></span>
                        <input type="text" class="form-control" id="name" name="name"
                               placeholder="John Doe" required value="${param.name}">
                    </div>
                </div>

                <div class="mb-3">
                    <label for="email" class="form-label fw-semibold">Email Address</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-envelope-fill"></i></span>
                        <input type="email" class="form-control" id="email" name="email"
                               placeholder="you@example.com" required value="${param.email}">
                    </div>
                </div>

                <div class="mb-3">
                    <label for="password" class="form-label fw-semibold">Password</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-lock-fill"></i></span>
                        <input type="password" class="form-control" id="password" name="password"
                               placeholder="Minimum 6 characters" required>
                    </div>
                    <div class="form-text">Must be at least 6 characters.</div>
                </div>

                <div class="mb-3">
                    <label for="confirmPassword" class="form-label fw-semibold">Confirm Password</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-lock-fill"></i></span>
                        <input type="password" class="form-control" id="confirmPassword" name="confirmPassword"
                               placeholder="Re-enter your password" required>
                    </div>
                </div>

                <div class="mb-4">
                    <label for="role" class="form-label fw-semibold">Register As</label>
                    <select class="form-select" id="role" name="role">
                        <option value="USER" selected>User (Submit Complaints)</option>
                        <option value="STAFF">Staff (Handle Complaints)</option>
                    </select>
                    <div class="form-text">Admin accounts are created by system administrators.</div>
                </div>

                <button type="submit" class="btn btn-primary w-100 py-2 fw-semibold">
                    <i class="bi bi-person-check-fill me-2"></i>Create Account
                </button>

            </form>

            <hr class="my-4">

            <div class="text-center">
                <p class="mb-0">Already have an account?
                    <a href="${pageContext.request.contextPath}/login" class="text-primary fw-semibold">Sign in here</a>
                </p>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.querySelector('form').addEventListener('submit', function (e) {
        const pwd     = document.getElementById('password').value;
        const confirm = document.getElementById('confirmPassword').value;
        if (pwd !== confirm) { e.preventDefault(); alert('Passwords do not match!'); }
    });
</script>
</body>
</html>
