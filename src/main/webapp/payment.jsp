<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<c:set var="pageTitle" value="Payment Details | Nifty" scope="request" />
<c:set var="activePage" value="products" scope="request" />

<!DOCTYPE html>
<html lang="en">

<%@ include file="./partials/client/header.jsp"%>

<body class="bg-light">

    <%@ include file="./partials/client/navbar.jsp"%>

    <main class="py-5">
        <div class="container animate-fade-in">
            <div class="row justify-content-center">
                <div class="col-lg-6">
                    <div class="card border-0 shadow-lg rounded-4 overflow-hidden">
                        <div class="bg-primary p-4 text-white text-center">
                            <h3 class="fw-bold mb-0">Payment Details</h3>
                            <p class="mb-0 opacity-75">Secure Checkout</p>
                        </div>
                        
                        <div class="card-body p-4 p-md-5">
                            <div class="text-center mb-5">
                                <h4 class="text-muted mb-2">Amount to Pay</h4>
                                <h1 class="display-4 fw-bold text-primary">
                                    <fmt:formatNumber value="${cartTotal}" type="currency" currencySymbol="$" />
                                </h1>
                            </div>

                                <form action="${pageContext.request.contextPath}/OrderController" method="post">
                                    <input type="hidden" name="action" value="create">
                                    <input type="hidden" name="paymentMethod" value="credit_card">
                                    <input type="hidden" name="csrfToken" value="${csrfToken}">

                                <div class="mb-4">
                                    <label class="form-label small fw-bold text-muted text-uppercase">Cardholder Name</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light border-0"><i class="fas fa-user text-muted"></i></span>
                                        <input type="text" class="form-control bg-light border-0 py-2" placeholder="Full Name on Card" required>
                                    </div>
                                </div>

                                <div class="mb-4">
                                    <label class="form-label small fw-bold text-muted text-uppercase">Card Number</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light border-0"><i class="fas fa-credit-card text-muted"></i></span>
                                        <input type="text" class="form-control bg-light border-0 py-2" placeholder="0000 0000 0000 0000" required>
                                    </div>
                                </div>

                                <div class="row g-4 mb-5">
                                    <div class="col-6">
                                        <label class="form-label small fw-bold text-muted text-uppercase">Expiry Date</label>
                                        <input type="text" class="form-control bg-light border-0 py-2" placeholder="MM / YY" required>
                                    </div>
                                    <div class="col-6">
                                        <label class="form-label small fw-bold text-muted text-uppercase">CVC</label>
                                        <input type="text" class="form-control bg-light border-0 py-2" placeholder="123" required>
                                    </div>
                                </div>

                                <div class="d-grid mb-3">
                                    <button type="submit" class="btn btn-primary btn-lg rounded-pill py-3 fw-bold">
                                        Pay & Place Order
                                    </button>
                                </div>
                                
                                <div class="text-center">
                                    <img src="https://help.zazzle.com/hc/article_attachments/360010513393/Logos-01.png" class="img-fluid" style="height: 30px; opacity: 0.6;" alt="Payment Methods">
                                    <p class="small text-muted mt-3 mb-0">
                                        <i class="fas fa-lock me-1"></i> Your payment information is encrypted and secure.
                                    </p>
                                </div>
                            </form>
                        </div>
                    </div>
                    
                    <div class="text-center mt-4">
                        <a href="${pageContext.request.contextPath}/OrderController?action=checkout" class="text-decoration-none text-muted small">
                            <i class="fas fa-arrow-left me-1"></i> Return to Summary
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <%@ include file="./partials/client/footer.jsp"%>
    <%@ include file="./partials/scripts.jsp"%>

</body>
</html>