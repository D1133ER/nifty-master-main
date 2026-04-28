<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<footer class="mt-5 py-5 border-top bg-light">
    <div class="container">
        <div class="row g-4 justify-content-between align-items-center">
            <div class="col-md-4 text-center text-md-start">
                <a class="navbar-brand d-flex align-items-center mb-3 text-decoration-none" href="${pageContext.request.contextPath}/index.jsp">
                    <img src="${pageContext.request.contextPath}/assets/img/nifty-logo.png" width="30" height="30" class="me-2" alt="Logo">
                    <span class="text-primary fw-bold fs-4">Nifty</span>
                </a>
                <p class="text-muted small">Elevating your style with premium, affordable fashion. Dress to express, every single day.</p>
            </div>
            
            <div class="col-md-4">
                <ul class="list-inline text-center mb-0">
                    <li class="list-inline-item me-4"><a class="text-muted text-decoration-none hover-primary" href="${pageContext.request.contextPath}/about-us.jsp">About</a></li>
                    <li class="list-inline-item me-4"><a class="text-muted text-decoration-none hover-primary" href="${pageContext.request.contextPath}/contact.jsp">Contact</a></li>
                    <li class="list-inline-item"><a class="text-muted text-decoration-none hover-primary" href="${pageContext.request.contextPath}/ProductController?action=list">Shop</a></li>
                </ul>
            </div>

            <div class="col-md-4 text-center text-md-end">
                <div class="d-flex justify-content-center justify-content-md-end gap-3 mb-3">
                    <a href="#" class="text-muted fs-5"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="text-muted fs-5"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="text-muted fs-5"><i class="fab fa-instagram"></i></a>
                </div>
                <p class="text-muted small mb-0">&copy; 2026 Nifty. All rights reserved.</p>
            </div>
        </div>
    </div>
</footer>

<!-- Logout Modal -->
<div class="modal fade" id="logoutModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow-lg rounded-4">
            <div class="modal-header border-0 pb-0">
                <h5 class="modal-title fw-bold">Ready to leave?</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body py-4">
                <p class="text-muted mb-0">Select "Logout" below if you are ready to end your current session.</p>
            </div>
            <div class="modal-footer border-0 pt-0">
                <button class="btn btn-light rounded-pill px-4" type="button" data-bs-dismiss="modal">Cancel</button>
                <a class="btn btn-primary rounded-pill px-4" href="${pageContext.request.contextPath}/CustomerController?action=logout">Logout</a>
            </div>
        </div>
    </div>
</div>