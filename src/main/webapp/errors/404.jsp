<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="pageTitle" value="Page Not Found | Nifty" scope="request" />

<!DOCTYPE html>
<html lang="en">
    <%@ include file="../partials/client/header.jsp"%>
<body class="bg-light">
    <%@ include file="../partials/client/navbar.jsp"%>

    <main class="container py-5 text-center min-vh-100 d-flex flex-column justify-content-center align-items-center animate-fade-in">
        <div class="glass-card p-5 rounded-5 shadow-lg max-w-600">
            <h1 class="display-1 fw-bold text-primary mb-0">404</h1>
            <h2 class="fw-bold mb-4">Oops! Page not found</h2>
            <p class="text-muted lead mb-5">The page you're looking for doesn't exist or has been moved.</p>
            <a href="${pageContext.request.contextPath}/" class="btn btn-primary btn-lg rounded-pill px-5">Back to Home</a>
        </div>
    </main>

    <%@ include file="../partials/client/footer.jsp"%>
    <%@ include file="../partials/scripts.jsp"%>
</body>
</html>
