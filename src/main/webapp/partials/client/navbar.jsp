<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<nav class="navbar navbar-light navbar-expand-md py-3 sticky-top">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center" href="${pageContext.request.contextPath}/index.jsp">
            <img src="${pageContext.request.contextPath}/assets/img/nifty-logo.png" width="40" height="40" class="me-2" alt="Logo">
            <span>Nifty</span>
        </a>
        
        <button data-bs-toggle="collapse" class="navbar-toggler" data-bs-target="#navcol-2">
            <span class="visually-hidden">Toggle navigation</span>
            <span class="navbar-toggler-icon"></span>
        </button>
        
        <div class="collapse navbar-collapse" id="navcol-2">
            <ul class="navbar-nav mx-auto">
                <li class="nav-item">
                    <a class="nav-link ${activePage == 'home' ? 'active' : ''}" href="${pageContext.request.contextPath}/index.jsp">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${activePage == 'products' ? 'active' : ''}" href="${pageContext.request.contextPath}/ProductController?action=list">Products</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${activePage == 'contact' ? 'active' : ''}" href="${pageContext.request.contextPath}/contact.jsp">Contact</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${activePage == 'about-us' ? 'active' : ''}" href="${pageContext.request.contextPath}/about-us.jsp">About Us</a>
                </li>
            </ul>
            
            <div class="d-flex align-items-center gap-3">
                <form class="d-none d-lg-flex position-relative" action="${pageContext.request.contextPath}/ProductController" method="get">
                    <input type="hidden" name="action" value="search">
                    <i class="fas fa-search position-absolute top-50 start-0 translate-middle-y ms-3 text-muted"></i>
                    <input class="form-control rounded-pill ps-5 bg-light border-0" type="search" name="query" placeholder="Search products..." style="width: 200px;">
                </form>
                
                <c:choose>
                    <c:when test="${not empty sessionScope.customer}">
                        <%@ include file="./user-wrapper.jsp"%>
                    </c:when>
                    <c:otherwise>
                        <%@ include file="./auth-wrapper.jsp"%>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</nav>

