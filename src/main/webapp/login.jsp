<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:set var="pageTitle" value="Login | Nifty" scope="request" />

<!DOCTYPE html>
<html lang="en">

    <%@ include file="./partials/client/header.jsp"%>

<body class="bg-light">

    <div class="container min-vh-100 d-flex align-items-center justify-content-center py-5">
        <div class="card border-0 shadow-lg rounded-4 overflow-hidden" style="max-width: 900px; width: 100%;">
            <div class="row g-0">
                <div class="col-lg-6 d-none d-lg-block">
                    <img src="https://images.unsplash.com/photo-1441986300917-64674bd600d8?auto=format&fit=crop&q=80&w=800" class="w-100 h-100 object-fit-cover" alt="Login Image">
                </div>
                <div class="col-lg-6 p-4 p-md-5 bg-white">
                    <div class="text-center mb-4">
                        <a href="${pageContext.request.contextPath}/index.jsp" class="text-decoration-none">
                            <img src="${pageContext.request.contextPath}/assets/img/nifty-logo.png" width="50" height="50" class="mb-3" alt="Logo">
                            <h2 class="fw-bold text-primary mb-1">Welcome Back</h2>
                        </a>
                        <p class="text-muted">Log in to your Nifty account</p>
                    </div>


                    <form action="${pageContext.request.contextPath}/CustomerController" method="post">
                        <input type="hidden" name="action" value="login">
                        <input type="hidden" name="csrfToken" value="${csrfToken}">
                        <div class="mb-3">
                            <label class="form-label small fw-bold">Email Address</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-0"><i class="fas fa-envelope text-muted"></i></span>
                                <input type="email" name="email" class="form-control bg-light border-0 py-2" placeholder="name@example.com" required>
                            </div>
                        </div>
                        <div class="mb-4">
                            <label class="form-label small fw-bold">Password</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-0"><i class="fas fa-lock text-muted"></i></span>
                                <input type="password" name="password" class="form-control bg-light border-0 py-2" placeholder="Enter password" required>
                            </div>
                        </div>
                        <div class="d-grid mb-4">
                            <button type="submit" class="btn btn-primary btn-lg rounded-pill py-3">Log In</button>
                        </div>
                        <div class="text-center">
                            <p class="small text-muted mb-0">Don't have an account? <a href="${pageContext.request.contextPath}/register.jsp" class="text-primary fw-bold text-decoration-none">Sign Up</a></p>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <div id="auth-feedback" 
         data-error="${error}" 
         data-registered="${param.registered}" 
         data-logged-out="${param.loggedOut}" 
         style="display: none;"></div>

    <%@ include file="./partials/scripts.jsp"%>
    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const feedback = document.getElementById('auth-feedback');
            if (feedback && typeof NiftyToast !== 'undefined') {
                const error = feedback.getAttribute('data-error');
                const registered = feedback.getAttribute('data-registered');
                const loggedOut = feedback.getAttribute('data-logged-out');

                if (error) {
                    NiftyToast.show(error, "danger");
                } else if (registered === 'true') {
                    NiftyToast.show("Registration successful! Please log in.", "success");
                } else if (loggedOut === 'true') {
                    NiftyToast.show("You have been logged out.", "info");
                }
            }
        });
    </script>
</body>
</html>