<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<c:set var="pageTitle" value="Order History | Nifty" scope="request" />

<!DOCTYPE html>
<html lang="en">

    <%@ include file="./partials/client/header.jsp"%>

<body>

    <%@ include file="./partials/client/navbar.jsp"%>

    <main class="py-5 bg-light min-vh-100">
        <div class="container animate-fade-in">
            <h1 class="fw-bold mb-5 text-center">Your Order History</h1>
            
            <div class="row justify-content-center">
                <div class="col-lg-10">
                    <c:choose>
                        <c:when test="${not empty orders}">
                            <div class="accordion accordion-flush shadow-sm rounded-4 overflow-hidden border-0" id="orderAccordion">
                                <c:forEach items="${orders}" var="order" varStatus="status">
                                    <div class="accordion-item border-bottom">
                                        <h2 class="accordion-header">
                                            <button class="accordion-button collapsed py-4" type="button" data-bs-toggle="collapse" data-bs-target="#order-${order.id}">
                                                <div class="d-flex justify-content-between w-100 align-items-center me-3">
                                                    <div>
                                                        <span class="fw-bold text-primary">#${order.id.substring(0, 8)}</span>
                                                        <span class="text-muted small ms-2"><fmt:formatDate value="${order.createdAt}" pattern="MMM dd, yyyy" /></span>
                                                    </div>
                                                    <div class="text-end">
                                                        <span class="badge ${order.status == 'completed' ? 'bg-success' : 'bg-warning'} rounded-pill px-3">${order.status}</span>
                                                        <span class="fw-bold ms-3"><fmt:formatNumber value="${order.totalCost}" type="currency" currencySymbol="$" /></span>
                                                    </div>
                                                </div>
                                            </button>
                                        </h2>
                                        <div id="order-${order.id}" class="accordion-collapse collapse" data-bs-parent="#orderAccordion">
                                            <div class="accordion-body bg-white p-4">
                                                <div class="table-responsive">
                                                    <table class="table table-borderless">
                                                        <thead class="text-muted small text-uppercase">
                                                            <tr>
                                                                <th>Product</th>
                                                                <th class="text-center">Quantity</th>
                                                                <th class="text-end">Price</th>
                                                            </tr>
                                                        </thead>
                                                        <tbody>
                                                            <!-- This would need orderItems to be fetched/passed as well -->
                                                            <tr>
                                                                <td>Order details for #${order.id}</td>
                                                                <td class="text-center">1</td>
                                                                <td class="text-end"><fmt:formatNumber value="${order.totalCost}" type="currency" currencySymbol="$" /></td>
                                                            </tr>
                                                        </tbody>
                                                    </table>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-5 bg-white rounded-4 shadow-sm">
                                <i class="fas fa-box-open fa-4x text-light-emphasis mb-3"></i>
                                <h3 class="fw-bold">No orders yet</h3>
                                <p class="text-muted">You haven't placed any orders with us yet.</p>
                                <a href="${pageContext.request.contextPath}/ProductController?action=list" class="btn btn-primary rounded-pill px-5 py-3 mt-3">Start Shopping</a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </main>

    <%@ include file="./partials/client/footer.jsp"%>
    <%@ include file="./partials/scripts.jsp"%>

</body>
</html>