<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:set var="pageTitle" value="Sign Up | Nifty" scope="request" />

<!DOCTYPE html>
<html lang="en">

    <%@ include file="./partials/client/header.jsp"%>

<body class="bg-light">

    <div class="container min-vh-100 d-flex align-items-center justify-content-center py-5">
        <div class="card border-0 shadow-lg rounded-4 overflow-hidden" style="max-width: 900px; width: 100%;">
            <div class="row g-0">
                <div class="col-lg-5 d-none d-lg-block">
                    <img src="https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&q=80&w=800" class="w-100 h-100 object-fit-cover" alt="Register Image">
                </div>
                <div class="col-lg-7 p-4 p-md-5 bg-white">
                    <div class="text-center mb-4">
                        <a href="${pageContext.request.contextPath}/index.jsp" class="text-decoration-none">
                            <img src="${pageContext.request.contextPath}/assets/img/nifty-logo.png" width="50" height="50" class="mb-3" alt="Logo">
                            <h2 class="fw-bold text-primary mb-1">Join Nifty</h2>
                        </a>
                        <p class="text-muted">Create your account and start shopping</p>
                    </div>

                    <form action="${pageContext.request.contextPath}/CustomerController" method="post">
                        <input type="hidden" name="action" value="register">
                        <input type="hidden" name="csrfToken" value="${csrfToken}">
                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label class="form-label small fw-bold">First Name</label>
                                <input type="text" name="first_name" class="form-control bg-light border-0 py-2" placeholder="John" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-bold">Last Name</label>
                                <input type="text" name="last_name" class="form-control bg-light border-0 py-2" placeholder="Doe" required>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold">Email Address</label>
                            <input type="email" name="email" class="form-control bg-light border-0 py-2" placeholder="name@example.com" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold">Password</label>
                            <input type="password" name="password" class="form-control bg-light border-0 py-2" placeholder="At least 8 characters" required>
                        </div>
                        <div class="mb-4">
                            <label class="form-label small fw-bold">Phone Number</label>
                            <input type="tel" name="phone" class="form-control bg-light border-0 py-2" placeholder="+1 (555) 000-0000">
                        </div>
                        <div class="d-grid mb-4">
                            <button type="submit" class="btn btn-primary btn-lg rounded-pill py-3">Create Account</button>
                        </div>
                        <div class="text-center">
                            <p class="small text-muted mb-0">Already have an account? <a href="${pageContext.request.contextPath}/login.jsp" class="text-primary fw-bold text-decoration-none">Log In</a></p>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <%@ include file="./partials/scripts.jsp"%>
    <script>
        document.addEventListener('DOMContentLoaded', () => {
            <c:if test="${not empty error}">
                if (typeof NiftyToast !== 'undefined') {
                    NiftyToast.show("${error}", "danger");
                }
            </c:if>
        });
    </script>
</body>
</html>