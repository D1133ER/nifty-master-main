<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<c:if test="${empty sessionScope.admin}">
    <c:redirect url="/admin/login.jsp" />
</c:if>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, shrink-to-fit=no">
    <title>Admin Dashboard | Nifty</title>
    
    <link rel="icon" type="image/png" sizes="192x192" href="${pageContext.request.contextPath}/assets/img/icon-192.png">
    
    <!-- Google Fonts: Inter -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/core/css/core.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/fonts/fontawesome-all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #f8f9fa; }
        .sidebar-brand { color: #21234a; font-weight: 700; font-size: 1.5rem; }
        .stat-card { transition: transform 0.2s; border: none; border-radius: 1rem; }
        .stat-card:hover { transform: translateY(-5px); }
        .bg-gradient-primary { background: linear-gradient(135deg, #21234a 0%, #4a4e8a 100%); }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom py-3 sticky-top">
        <div class="container-fluid px-4">
            <a class="navbar-brand sidebar-brand d-flex align-items-center" href="${pageContext.request.contextPath}/AdminController?action=dashboard">
                <img src="${pageContext.request.contextPath}/assets/img/nifty-logo.png" width="35" height="35" class="me-2" alt="Logo">
                <span>Nifty Admin</span>
            </a>
            <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto align-items-center">
                    <li class="nav-item me-3">
                        <span class="text-muted small">Logged in as <strong class="text-dark">${sessionScope.admin.firstName}</strong></span>
                    </li>
                    <li class="nav-item">
                        <a class="btn btn-outline-danger btn-sm rounded-pill px-3" href="${pageContext.request.contextPath}/AdminController?action=logout">
                            <i class="fas fa-sign-out-alt me-1"></i> Logout
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container-fluid p-4">
        <div class="row mb-4 animate-fade-in">
            <div class="col-12">
                <h2 class="fw-bold text-dark">Store Overview</h2>
                <p class="text-muted">Real-time statistics for your e-commerce platform.</p>
            </div>
        </div>

        <!-- Stats Grid -->
        <div class="row g-4 mb-5 animate-fade-in">
            <div class="col-md-6 col-lg-3">
                <div class="card stat-card shadow-sm h-100 p-3">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <p class="text-muted small text-uppercase fw-bold mb-1">Total Revenue</p>
                                <h3 class="fw-bold mb-0 text-primary">
                                    <fmt:formatNumber value="${totalRevenue}" type="currency" currencySymbol="$" />
                                </h3>
                            </div>
                            <div class="bg-primary bg-opacity-10 text-primary rounded-3 p-3">
                                <i class="fas fa-dollar-sign fs-4"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                <div class="card stat-card shadow-sm h-100 p-3">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <p class="text-muted small text-uppercase fw-bold mb-1">Orders</p>
                                <h3 class="fw-bold mb-0">${orders.size()}</h3>
                                <span class="badge bg-warning-subtle text-warning rounded-pill px-2">${pendingOrders} pending</span>
                            </div>
                            <div class="bg-warning bg-opacity-10 text-warning rounded-3 p-3">
                                <i class="fas fa-shopping-cart fs-4"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                <div class="card stat-card shadow-sm h-100 p-3">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <p class="text-muted small text-uppercase fw-bold mb-1">Customers</p>
                                <h3 class="fw-bold mb-0">${customers.size()}</h3>
                            </div>
                            <div class="bg-success bg-opacity-10 text-success rounded-3 p-3">
                                <i class="fas fa-users fs-4"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                <div class="card stat-card shadow-sm h-100 p-3">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <p class="text-muted small text-uppercase fw-bold mb-1">Products</p>
                                <h3 class="fw-bold mb-0">${products.size()}</h3>
                                <span class="text-muted small">${categories.size()} categories</span>
                            </div>
                            <div class="bg-info bg-opacity-10 text-info rounded-3 p-3">
                                <i class="fas fa-box fs-4"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="row g-4 animate-fade-in">
            <!-- Recent Orders Table -->
            <div class="col-lg-8">
                <div class="card border-0 shadow-sm rounded-4 overflow-hidden">
                    <div class="card-header bg-white border-bottom py-3 d-flex justify-content-between align-items-center">
                        <h5 class="fw-bold mb-0">Recent Orders</h5>
                        <button class="btn btn-link btn-sm text-decoration-none">Export <i class="fas fa-download ms-1"></i></button>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table class="table table-hover align-middle mb-0">
                                <thead class="bg-light text-muted small text-uppercase">
                                    <tr>
                                        <th class="ps-4">ID</th>
                                        <th>Customer</th>
                                        <th>Total</th>
                                        <th>Status</th>
                                        <th>Date</th>
                                        <th class="pe-4 text-end">Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${orders}" var="order">
                                        <tr>
                                            <td class="ps-4"><code>#${order.id.substring(0, 8)}</code></td>
                                            <td class="fw-semibold">${customerNames[order.id]}</td>
                                            <td><fmt:formatNumber value="${order.totalCost}" type="currency" currencySymbol="$" /></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${order.status == 'pending'}"><span class="badge bg-warning-subtle text-warning rounded-pill px-3">PENDING</span></c:when>
                                                    <c:when test="${order.status == 'confirmed'}"><span class="badge bg-info-subtle text-info rounded-pill px-3">CONFIRMED</span></c:when>
                                                    <c:when test="${order.status == 'shipped'}"><span class="badge bg-primary-subtle text-primary rounded-pill px-3">SHIPPED</span></c:when>
                                                    <c:when test="${order.status == 'delivered'}"><span class="badge bg-success-subtle text-success rounded-pill px-3">DELIVERED</span></c:when>
                                                    <c:otherwise><span class="badge bg-secondary-subtle text-secondary rounded-pill px-3">${order.status.toUpperCase()}</span></c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="text-muted small"><fmt:formatDate value="${order.createdAt}" pattern="MMM dd, yyyy" /></td>
                                            <td class="pe-4 text-end">
                                                <select class="form-select form-select-sm d-inline-block w-auto border-0 bg-light" 
                                                        onchange="updateOrderStatus('${order.id}', this.value)">
                                                    <option value="pending" ${order.status == 'pending' ? 'selected' : ''}>Pending</option>
                                                    <option value="confirmed" ${order.status == 'confirmed' ? 'selected' : ''}>Confirmed</option>
                                                    <option value="shipped" ${order.status == 'shipped' ? 'selected' : ''}>Shipped</option>
                                                    <option value="delivered" ${order.status == 'delivered' ? 'selected' : ''}>Delivered</option>
                                                    <option value="cancelled" ${order.status == 'cancelled' ? 'selected' : ''}>Cancelled</option>
                                                </select>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty orders}">
                                        <tr>
                                            <td colspan="6" class="text-center py-5 text-muted">
                                                <i class="fas fa-inbox fa-3x mb-3 opacity-25"></i>
                                                <p class="mb-0">No orders found yet.</p>
                                            </td>
                                        </tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Quick Actions & Stats -->
            <div class="col-lg-4">
                <div class="card border-0 shadow-sm rounded-4 p-4 mb-4">
                    <h5 class="fw-bold mb-4">Quick Stats</h5>
                    <div class="mb-4">
                        <p class="text-muted small mb-1">Average Order Value</p>
                        <h4 class="fw-bold mb-0">
                            <fmt:formatNumber value="${orders.size() > 0 ? totalRevenue / orders.size() : 0}" type="currency" currencySymbol="$" />
                        </h4>
                    </div>
                    <div>
                        <p class="text-muted small mb-1">Total Categories</p>
                        <h4 class="fw-bold mb-0">${categories.size()}</h4>
                    </div>
                </div>

                <div class="card border-0 shadow-sm rounded-4 p-4">
                    <h5 class="fw-bold mb-4">Quick Actions</h5>
                    <div class="d-grid gap-3">
                        <a href="${pageContext.request.contextPath}/ProductController?action=list" class="btn btn-outline-primary rounded-pill py-2">
                            <i class="fas fa-box me-2"></i> Manage Products
                        </a>
                        <a href="#" class="btn btn-outline-secondary rounded-pill py-2">
                            <i class="fas fa-cog me-2"></i> Store Settings
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
    function updateOrderStatus(orderId, status) {
        fetch('${pageContext.request.contextPath}/AdminController?action=updateStatus', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: 'orderId=' + encodeURIComponent(orderId) + '&status=' + encodeURIComponent(status)
        })
        .then(response => {
            if (response.ok) {
                // Subtle feedback instead of reload if possible, but reload is safe
                location.reload();
            }
        });
    }
    </script>

</body>
</html>