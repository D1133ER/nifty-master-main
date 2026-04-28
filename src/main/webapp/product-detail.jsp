<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<c:set var="pageTitle" value="${product.name} | Nifty" scope="request" />
<c:set var="activePage" value="products" scope="request" />

<!DOCTYPE html>
<html lang="en">

    <%@ include file="./partials/client/header.jsp"%>

<body>

    <%@ include file="./partials/client/navbar.jsp"%>

    <main class="py-5">
        <div class="container animate-fade-in">
            <nav aria-label="breadcrumb" class="mb-4">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/index.jsp" class="text-decoration-none">Home</a></li>
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/ProductController?action=list" class="text-decoration-none">Products</a></li>
                    <li class="breadcrumb-item active" aria-current="page">${product.name}</li>
                </ol>
            </nav>

            <div class="row g-5">
                <!-- Product Image -->
                <div class="col-md-6">
                    <div class="rounded-4 overflow-hidden shadow-sm bg-light">
                        <c:choose>
                            <c:when test="${not empty product.image}">
                                <img src="${pageContext.request.contextPath}/assets/img/${product.image}" class="img-fluid w-100" alt="${product.name}">
                            </c:when>
                            <c:otherwise>
                                <img src="https://images.unsplash.com/photo-1523381210434-271e8be1f52b?auto=format&fit=crop&q=80&w=800" class="img-fluid w-100" alt="Placeholder">
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <!-- Product Info -->
                <div class="col-md-6 d-flex flex-column">
                    <div class="mb-auto">
                        <span class="badge bg-primary-subtle text-primary mb-2 px-3 py-2 rounded-pill">In Stock: ${product.stock}</span>
                        <h1 class="display-5 fw-bold mb-3">${product.name}</h1>
                        <h2 class="text-primary fw-bold mb-4">
                            <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="$" />
                        </h2>
                        
                        <div class="mb-4">
                            <h5 class="fw-bold">Description</h5>
                            <p class="text-muted lead">${product.description}</p>
                        </div>
                    </div>

                    <div class="card border-0 bg-light p-4 rounded-4 mt-4">
                        <form action="${pageContext.request.contextPath}/CartItemController" method="post">
                            <input type="hidden" name="productId" value="${product.id}">
                            <input type="hidden" name="action" value="add">
                            
                            <div class="row g-3 align-items-center mb-4">
                                <div class="col-auto">
                                    <label for="quantity" class="fw-bold">Quantity</label>
                                </div>
                                <div class="col-auto">
                                    <input type="number" id="quantity" name="quantity" value="1" min="1" max="${product.stock}" class="form-control" style="width: 80px;">
                                </div>
                            </div>

                            <div class="d-grid gap-3 d-sm-flex">
                                <button type="submit" class="btn btn-primary btn-lg flex-grow-1 py-3 px-4">
                                    <i class="fas fa-shopping-cart me-2"></i> Add to Cart
                                </button>
                                <a href="${pageContext.request.contextPath}/OrderController?action=checkout&productId=${product.id}" class="btn btn-outline-primary btn-lg flex-grow-1 py-3 px-4">
                                    Buy Now
                                </a>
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