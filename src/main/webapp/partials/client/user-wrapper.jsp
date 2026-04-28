<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="d-flex align-items-center gap-3">
    <a href="${pageContext.request.contextPath}/CartItemController?action=view" class="btn btn-light rounded-circle p-2 position-relative shadow-sm" title="Cart">
        <i class="fas fa-shopping-bag text-muted"></i>
        <c:if test="${not empty sessionScope.cartCount && sessionScope.cartCount > 0}">
            <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-primary border border-light">
                ${sessionScope.cartCount}
            </span>
        </c:if>
    </a>
    
    <div class="dropdown">
        <a class="d-flex align-items-center text-decoration-none dropdown-toggle gap-2 p-1 rounded-pill hover-bg-light" href="#" data-bs-toggle="dropdown">
            <img class="rounded-circle shadow-sm" src="${not empty sessionScope.customer.image ? pageContext.request.contextPath.concat('/assets/img/').concat(sessionScope.customer.image) : 'https://ui-avatars.com/api/?name='.concat(sessionScope.customer.first_name).concat('&background=random')}" 
                 width="36" height="36" alt="Profile">
            <span class="d-none d-xl-inline text-main fw-semibold small"><c:out value="${sessionScope.customer.first_name}" /></span>
        </a>
        <ul class="dropdown-menu dropdown-menu-end border-0 shadow-lg rounded-3 mt-2">
            <li><h6 class="dropdown-header">Manage Account</h6></li>
            <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/order-history.jsp"><i class="fas fa-history me-2 text-muted"></i> Order History</a></li>
            <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/cart.jsp"><i class="fas fa-shopping-cart me-2 text-muted"></i> My Cart</a></li>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item py-2 text-danger" href="#" data-bs-toggle="modal" data-bs-target="#logoutModal"><i class="fas fa-sign-out-alt me-2"></i> Logout</a></li>
        </ul>
    </div>
</div>