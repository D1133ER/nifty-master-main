<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<c:set var="pageTitle" value="Products | Nifty" scope="request" />
<c:set var="activePage" value="products" scope="request" />

<!DOCTYPE html>
<html lang="en">

    <%@ include file="./partials/client/header.jsp"%>

<body>

    <%@ include file="./partials/client/navbar.jsp"%>

    <main class="py-5 bg-light">
        <div class="container">
            <div class="row g-4">
                <!-- Sidebar Filters -->
                <div class="col-lg-3">
                    <div class="filters-sidebar">
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <h4 class="mb-0">Filters</h4>
                            <a href="${pageContext.request.contextPath}/ProductController?action=list" class="text-muted small text-decoration-none">Clear all</a>
                        </div>
                        
                        <div class="mb-4">
                            <span class="filter-group-title">Categories</span>
                            <div class="list-group list-group-flush bg-transparent">
                                <c:forEach items="${categories}" var="category">
                                    <a href="${pageContext.request.contextPath}/ProductController?action=category&categoryId=${category.id}" 
                                       class="list-group-item list-group-item-action bg-transparent border-0 ps-0 ${selectedCategory == category.id ? 'text-primary fw-bold' : ''}">
                                        ${category.name}
                                    </a>
                                </c:forEach>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Product Grid -->
                <div class="col-lg-9">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <p class="text-muted mb-0">Showing <strong>${products.size()}</strong> products</p>
                        <div class="dropdown">
                            <button class="btn btn-white border dropdown-toggle" type="button" data-bs-toggle="dropdown">
                                Sort by: Recommended
                            </button>
                            <ul class="dropdown-menu dropdown-menu-end shadow-sm">
                                <li><a class="dropdown-item" href="#">Price: Low to High</a></li>
                                <li><a class="dropdown-item" href="#">Price: High to Low</a></li>
                                <li><a class="dropdown-item" href="#">Newest Arrivals</a></li>
                            </ul>
                        </div>
                    </div>

                    <div class="row row-cols-1 row-cols-md-2 row-cols-xl-3 g-4">
                        <c:forEach items="${products}" var="product">
                            <div class="col">
                                <div class="product-card">
                                    <div class="product-image-wrapper">
                                        <c:choose>
                                            <c:when test="${not empty product.image}">
                                                <img src="${pageContext.request.contextPath}/assets/img/${product.image}" class="product-image" alt="<c:out value='${product.name}' />">
                                            </c:when>
                                            <c:otherwise>
                                                <img src="https://images.unsplash.com/photo-1523381210434-271e8be1f52b?auto=format&fit=crop&q=80&w=600" class="product-image" alt="Placeholder">
                                            </c:otherwise>
                                        </c:choose>
                                        <div class="position-absolute top-0 end-0 m-2">
                                            <button class="btn btn-white btn-sm shadow-sm rounded-circle" title="Add to Wishlist">
                                                <i class="far fa-heart"></i>
                                            </button>
                                        </div>
                                    </div>
                                    <div class="product-info">
                                            <p class="text-primary small fw-bold mb-1">
                                                <c:forEach items="${categories}" var="cat">
                                                    <c:if test="${cat.id == product.categoryId}"><c:out value="${cat.name}" /></c:if>
                                                </c:forEach>
                                            </p>
                                            <a href="${pageContext.request.contextPath}/ProductController?action=detail&id=${product.id}" class="text-decoration-none text-dark">
                                                <h5 class="fw-bold mb-2"><c:out value="${product.name}" /></h5>
                                            </a>
                                        <div class="d-flex justify-content-between align-items-center mt-3">
                                            <span class="product-price">
                                                <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="$" />
                                            </span>
                                            <button class="btn btn-outline-primary btn-sm px-3" onclick="addToCart('${product.id}')">
                                                Add to Cart
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                        
                        <c:if test="${empty products}">
                            <div class="col-12 text-center py-5">
                                <i class="fas fa-search fa-3x text-muted mb-3"></i>
                                <h3>No products found</h3>
                                <p class="text-muted">Try adjusting your filters or search query.</p>
                                <a href="${pageContext.request.contextPath}/ProductController?action=list" class="btn btn-primary mt-3">View All Products</a>
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <%@ include file="./partials/client/footer.jsp"%>
    <%@ include file="./partials/scripts.jsp"%>

    <script>
        async function addToCart(productId) {
            if (typeof NiftyToast === 'undefined') {
                console.error('NiftyToast not loaded');
                return;
            }

            const formData = new URLSearchParams();
            formData.append('action', 'add');
            formData.append('productId', productId);
            formData.append('quantity', '1');
            formData.append('csrfToken', '${csrfToken}');

            try {
                const response = await fetch('${pageContext.request.contextPath}/CartItemController', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: formData
                });

                if (response.ok) {
                    // Check if we were redirected to login page (internal to fetch)
                    if (response.url.includes('login.jsp')) {
                        NiftyToast.show('Please log in to add items to cart.', 'warning');
                        setTimeout(() => window.location.href = response.url, 1500);
                        return;
                    }
                    NiftyToast.show('Product added to cart successfully!', 'success');
                } else {
                    NiftyToast.show('Failed to add product to cart.', 'danger');
                }
            } catch (error) {
                console.error('Error adding to cart:', error);
                NiftyToast.show('An error occurred. Please try again.', 'danger');
            }
        }
    </script>
</body>
</html>

