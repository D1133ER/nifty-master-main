<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<c:set var="pageTitle" value="Checkout Summary | Nifty" scope="request" />
<c:set var="activePage" value="products" scope="request" />

<!DOCTYPE html>
<html lang="en">

<%@ include file="./partials/client/header.jsp"%>

<body class="bg-light">

    <%@ include file="./partials/client/navbar.jsp"%>

    <main class="py-5">
        <div class="container animate-fade-in">
            <div class="row g-5">
                <div class="col-lg-8">
                    <div class="card border-0 shadow-sm rounded-4 p-4 p-md-5 mb-4">
                        <h2 class="fw-bold mb-4">Review Your Order</h2>
                        
                        <div class="mb-5">
                            <h5 class="text-primary fw-bold mb-3"><i class="fas fa-user me-2"></i>Customer Information</h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <p class="mb-1 text-muted small text-uppercase fw-bold">Full Name</p>
                                    <p class="fw-semibold">${customer.first_name} ${customer.last_name}</p>
                                </div>
                                <div class="col-md-6">
                                    <p class="mb-1 text-muted small text-uppercase fw-bold">Email Address</p>
                                    <p class="fw-semibold">${customer.email}</p>
                                </div>
                                <div class="col-12">
                                    <p class="mb-1 text-muted small text-uppercase fw-bold">Phone Number</p>
                                    <p class="fw-semibold">${not empty customer.phone ? customer.phone : 'Not provided'}</p>
                                </div>
                            </div>
                        </div>

                        <div>
                            <h5 class="text-primary fw-bold mb-3"><i class="fas fa-shopping-bag me-2"></i>Items Summary</h5>
                            <div class="table-responsive">
                                <table class="table table-borderless align-middle">
                                    <thead class="text-muted small text-uppercase">
                                        <tr>
                                            <th>Product</th>
                                            <th class="text-center">Quantity</th>
                                            <th class="text-end">Subtotal</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${cartItems}" var="item" varStatus="status">
                                            <c:set var="product" value="${cartProducts[status.index]}" />
                                            <tr class="border-bottom">
                                                <td class="py-3">
                                                    <div class="d-flex align-items-center">
                                                        <img src="${not empty product.image ? pageContext.request.contextPath.concat('/assets/img/').concat(product.image) : 'https://images.unsplash.com/photo-1523381210434-271e8be1f52b?auto=format&fit=crop&q=80&w=100'}" 
                                                             class="rounded-3 me-3" width="50" height="50" style="object-fit: cover;" alt="${product.name}">
                                                        <div>
                                                            <p class="mb-0 fw-bold">${product.name}</p>
                                                            <p class="mb-0 small text-muted">${product.slug}</p>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td class="text-center py-3">x ${item.quantity}</td>
                                                <td class="text-end py-3 fw-bold">
                                                    <fmt:formatNumber value="${product.price * item.quantity}" type="currency" currencySymbol="$" />
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="card border-0 shadow-sm rounded-4 p-4 sticky-top" style="top: 100px;">
                        <h4 class="fw-bold mb-4">Order Summary</h4>
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted">Subtotal</span>
                            <span class="fw-bold"><fmt:formatNumber value="${cartTotal}" type="currency" currencySymbol="$" /></span>
                        </div>
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted">Shipping</span>
                            <span class="text-success fw-bold">Free</span>
                        </div>
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted">Tax</span>
                            <span class="fw-bold">$0.00</span>
                        </div>
                        <hr class="my-4">
                        <div class="d-flex justify-content-between mb-4">
                            <span class="fs-5 fw-bold">Total</span>
                            <span class="fs-4 fw-bold text-primary"><fmt:formatNumber value="${cartTotal}" type="currency" currencySymbol="$" /></span>
                        </div>
                        
                        <div class="d-grid gap-2">
                            <a href="${pageContext.request.contextPath}/payment.jsp" class="btn btn-primary btn-lg rounded-pill py-3">
                                Proceed to Payment <i class="fas fa-arrow-right ms-2"></i>
                            </a>
                            <a href="${pageContext.request.contextPath}/CartItemController?action=view" class="btn btn-link text-muted text-decoration-none small">
                                <i class="fas fa-edit me-1"></i> Edit Cart
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <%@ include file="./partials/client/footer.jsp"%>
    <%@ include file="./partials/scripts.jsp"%>

</body>
</html>