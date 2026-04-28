<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<c:set var="pageTitle" value="Your Cart | Nifty" scope="request" />
<c:set var="activePage" value="cart" scope="request" />

<!DOCTYPE html>
<html lang="en">

    <%@ include file="./partials/client/header.jsp"%>

<body>

    <%@ include file="./partials/client/navbar.jsp"%>

    <main class="py-5 bg-light min-vh-100">
        <div class="container animate-fade-in">
            <h1 class="fw-bold mb-5">Shopping Cart</h1>
            
            <div class="row g-4">
                <div class="col-lg-8">
                    <c:choose>
                        <c:when test="${not empty cartItems}">
                            <div class="card border-0 shadow-sm rounded-4 overflow-hidden">
                                <div class="list-group list-group-flush">
                                    <c:forEach items="${cartItems}" var="item" varStatus="status">
                                        <c:set var="product" value="${cartProducts[status.index]}" />
                                        <div class="list-group-item p-4">
                                            <div class="row align-items-center g-3">
                                                <div class="col-3 col-md-2">
                                                    <img src="${not empty product.image ? pageContext.request.contextPath.concat('/assets/img/').concat(product.image) : 'https://images.unsplash.com/photo-1523381210434-271e8be1f52b?auto=format&fit=crop&q=80&w=200'}" 
                                                         class="img-fluid rounded-3" alt="<c:out value='${product.name}' />">
                                                </div>
                                                <div class="col-9 col-md-4">
                                                    <h5 class="fw-bold mb-1"><c:out value="${product.name}" /></h5>
                                                    <p class="text-muted small mb-0"><c:out value="${product.slug}" /></p>
                                                </div>
                                                <div class="col-6 col-md-3">
                                                    <form action="${pageContext.request.contextPath}/CartItemController" method="post" class="d-flex align-items-center">
                                                        <input type="hidden" name="action" value="update">
                                                        <input type="hidden" name="csrfToken" value="${csrfToken}">
                                                        <input type="hidden" name="itemId" value="${item.id}">
                                                        <button type="submit" name="quantity" value="${item.quantity - 1}" class="btn btn-sm btn-light rounded-circle" ${item.quantity <= 1 ? 'disabled' : ''}>-</button>
                                                        <span class="mx-3 fw-bold">${item.quantity}</span>
                                                        <button type="submit" name="quantity" value="${item.quantity + 1}" class="btn btn-sm btn-light rounded-circle">+</button>
                                                    </form>
                                                </div>
                                                <div class="col-4 col-md-2 text-end">
                                                    <span class="fw-bold fs-5">
                                                        <fmt:formatNumber value="${product.price * item.quantity}" type="currency" currencySymbol="$" />
                                                    </span>
                                                </div>
                                                <div class="col-2 col-md-1 text-end">
                                                    <form action="${pageContext.request.contextPath}/CartItemController" method="post">
                                                        <input type="hidden" name="action" value="remove">
                                                        <input type="hidden" name="csrfToken" value="${csrfToken}">
                                                        <input type="hidden" name="itemId" value="${item.id}">
                                                        <button type="submit" class="btn btn-link text-danger p-0" title="Remove item">
                                                            <i class="fas fa-trash"></i>
                                                        </button>
                                                    </form>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>
                            
                            <div class="mt-4 d-flex justify-content-between">
                                <a href="${pageContext.request.contextPath}/ProductController?action=list" class="btn btn-link text-decoration-none text-muted">
                                    <i class="fas fa-arrow-left me-2"></i> Continue Shopping
                                </a>
                                <form action="${pageContext.request.contextPath}/CartItemController" method="get">
                                    <input type="hidden" name="action" value="clear">
                                    <button type="submit" class="btn btn-outline-danger btn-sm rounded-pill px-4">Clear Cart</button>
                                </form>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="card border-0 shadow-sm rounded-4 p-5 text-center">
                                <div class="mb-4">
                                    <i class="fas fa-shopping-basket fa-4x text-light-emphasis"></i>
                                </div>
                                <h3 class="fw-bold">Your cart is empty</h3>
                                <p class="text-muted">Looks like you haven't added anything to your cart yet.</p>
                                <a href="${pageContext.request.contextPath}/ProductController?action=list" class="btn btn-primary rounded-pill px-5 py-3 mt-3">Start Shopping</a>
                            </div>
                        </c:otherwise>
                    </c:choose>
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
                        <hr class="my-4">
                        <div class="d-flex justify-content-between mb-4">
                            <span class="fs-5 fw-bold">Total</span>
                            <span class="fs-4 fw-bold text-primary"><fmt:formatNumber value="${cartTotal}" type="currency" currencySymbol="$" /></span>
                        </div>
                        <div class="d-grid">
                            <a href="${pageContext.request.contextPath}/OrderController?action=checkout" class="btn btn-primary btn-lg rounded-pill py-3 ${empty cartItems ? 'disabled' : ''}">
                                Checkout
                            </a>
                        </div>
                        <div class="mt-4 text-center">
                            <img src="https://help.zazzle.com/hc/article_attachments/360010513393/Logos-01.png" class="img-fluid" style="height: 30px; opacity: 0.5;" alt="Payment Methods">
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