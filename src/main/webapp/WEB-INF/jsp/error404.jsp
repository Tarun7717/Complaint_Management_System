<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <title>CMS - Page Not Found</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body class="auth-body">
<div class="text-center text-white">
    <i class="bi bi-exclamation-triangle display-1 text-warning"></i>
    <h1 class="display-4 fw-bold mt-3">404</h1>
    <p class="lead">Page not found or complaint doesn't exist.</p>
    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-light mt-3">
        <i class="bi bi-house-fill me-2"></i>Go Home
    </a>
</div>
</body>
</html>
