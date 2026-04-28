<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, shrink-to-fit=no">
    <title>Admin Login | Nifty</title>
    
    <link rel="icon" type="image/png" sizes="192x192" href="${pageContext.request.contextPath}/assets/img/icon-192.png">
    
    <!-- Google Fonts: Inter -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/core/css/core.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/fonts/fontawesome-all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    
    <style>
        body { font-family: 'Inter', sans-serif; }
        .glass-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
    </style>
</head>
<body class="bg-light">

    <div class="container min-vh-100 d-flex align-items-center justify-content-center py-5">
        <div class="card border-0 shadow-lg rounded-4 overflow-hidden glass-card" style="max-width: 450px; width: 100%;">
            <div class="p-4 p-md-5">
                <div class="text-center mb-5">
                    <div class="bg-primary text-white rounded-circle d-inline-flex align-items-center justify-content-center mb-3" style="width: 80px; height: 80px;">
                        <i class="fas fa-shield-alt fa-2x"></i>
                    </div>
                    <h2 class="fw-bold text-dark mb-1">Admin Panel</h2>
                    <p class="text-muted small">Sign in to manage your store</p>
                </div>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger border-0 rounded-3 small mb-4">
                        <i class="fas fa-exclamation-circle me-2"></i> ${error}
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/AdminController" method="post">
                    <input type="hidden" name="action" value="login">
                    
                    <div class="mb-3">
                        <label class="form-label small fw-bold text-muted text-uppercase">Username</label>
                        <div class="input-group">
                            <span class="input-group-text bg-light border-0"><i class="fas fa-user text-muted"></i></span>
                            <input type="text" name="username" class="form-control bg-light border-0 py-2" placeholder="admin_user" required>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label small fw-bold text-muted text-uppercase">Password</label>
                        <div class="input-group">
                            <span class="input-group-text bg-light border-0"><i class="fas fa-lock text-muted"></i></span>
                            <input type="password" name="password" class="form-control bg-light border-0 py-2" placeholder="••••••••" required>
                        </div>
                    </div>

                    <div class="d-grid mb-4">
                        <button type="submit" class="btn btn-primary btn-lg rounded-pill py-3 fw-bold">
                            Login to Dashboard
                        </button>
                    </div>

                    <div class="text-center">
                        <a href="${pageContext.request.contextPath}/index.jsp" class="text-decoration-none text-muted small">
                            <i class="fas fa-arrow-left me-1"></i> Return to Storefront
                        </a>
                    </div>
                </form>
            </div>
        </div>
    </div>

</body>
</html>