<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:set var="pageTitle" value="Contact Us | Nifty" scope="request" />
<c:set var="activePage" value="contact" scope="request" />

<!DOCTYPE html>
<html lang="en">

    <%@ include file="./partials/client/header.jsp"%>

<body>

    <%@ include file="./partials/client/navbar.jsp"%>

    <main class="py-5">
        <div class="container animate-fade-in">
            <div class="text-center mb-5">
                <h1 class="display-4 fw-bold">Get in Touch</h1>
                <p class="lead text-muted">We'd love to hear from you. Our team is always here to help.</p>
            </div>

            <div class="row g-5">
                <div class="col-lg-4">
                    <div class="card border-0 shadow-sm rounded-4 p-4 mb-4">
                        <div class="d-flex align-items-center mb-3">
                            <div class="bg-primary-subtle p-3 rounded-circle me-3">
                                <i class="fas fa-map-marker-alt text-primary"></i>
                            </div>
                            <div>
                                <h5 class="fw-bold mb-0">Our Location</h5>
                                <p class="text-muted small mb-0">123 Fashion Ave, NY 10001</p>
                            </div>
                        </div>
                    </div>
                    <div class="card border-0 shadow-sm rounded-4 p-4 mb-4">
                        <div class="d-flex align-items-center mb-3">
                            <div class="bg-success-subtle p-3 rounded-circle me-3">
                                <i class="fas fa-phone text-success"></i>
                            </div>
                            <div>
                                <h5 class="fw-bold mb-0">Phone Number</h5>
                                <p class="text-muted small mb-0">+1 (555) 000-0000</p>
                            </div>
                        </div>
                    </div>
                    <div class="card border-0 shadow-sm rounded-4 p-4">
                        <div class="d-flex align-items-center mb-3">
                            <div class="bg-info-subtle p-3 rounded-circle me-3">
                                <i class="fas fa-envelope text-info"></i>
                            </div>
                            <div>
                                <h5 class="fw-bold mb-0">Email Address</h5>
                                <p class="text-muted small mb-0">support@nifty.com</p>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-8">
                    <div class="card border-0 shadow-lg rounded-4 p-5">
                        <form action="${pageContext.request.contextPath}/ContactController" method="post">
                            <div class="row g-4">
                                <div class="col-md-6">
                                    <label class="form-label fw-bold">First Name</label>
                                    <input type="text" name="firstName" class="form-control rounded-3 py-2" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-bold">Last Name</label>
                                    <input type="text" name="lastName" class="form-control rounded-3 py-2" required>
                                </div>
                                <div class="col-12">
                                    <label class="form-label fw-bold">Email Address</label>
                                    <input type="email" name="email" class="form-control rounded-3 py-2" required>
                                </div>
                                <div class="col-12">
                                    <label class="form-label fw-bold">Message</label>
                                    <textarea name="message" class="form-control rounded-3" rows="5" required></textarea>
                                </div>
                                <div class="col-12 text-end">
                                    <button type="submit" class="btn btn-primary btn-lg px-5 rounded-pill">Send Message</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <%@ include file="./partials/client/footer.jsp"%>
    <%@ include file="./partials/scripts.jsp"%>

</body>
</html>