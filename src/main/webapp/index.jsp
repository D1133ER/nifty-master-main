<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:set var="pageTitle" value="Nifty | Dress to Express" scope="request" />
<c:set var="activePage" value="home" scope="request" />

<!DOCTYPE html>
<html lang="en">

<%@ include file="./partials/client/header.jsp"%>

<body>

    <%@ include file="./partials/client/navbar.jsp"%>

    <main>
        <!-- Hero Section -->
        <section class="hero-section text-center">
            <div class="container animate-fade-in">
                <h1 class="hero-title">Dress to express,<br>not to impress</h1>
                <p class="lead text-muted mb-5">Discover our latest collection of premium, stylish clothing tailored for you.</p>
                <div class="d-flex justify-content-center gap-3">
                    <a class="btn btn-primary btn-lg px-5" href="${pageContext.request.contextPath}/ProductController?action=list">Shop Now</a>
                    <a class="btn btn-outline-primary btn-lg px-5" href="${pageContext.request.contextPath}/about-us.jsp">Learn More</a>
                </div>
                <div class="mt-5 pt-4">
                    <img class="img-fluid rounded shadow-lg" 
                         style="max-height: 500px; width: 100%; object-fit: cover;"
                         src="${pageContext.request.contextPath}/assets/img/hero-image.jpeg" alt="Hero Image">
                </div>
            </div>
        </section>

        <!-- Featured Categories -->
        <section class="py-5 bg-white">
            <div class="container">
                <div class="d-flex justify-content-between align-items-end mb-4">
                    <div>
                        <h2 class="fw-bold mb-0">Shop by Category</h2>
                        <p class="text-muted">Find exactly what you're looking for</p>
                    </div>
                    <a href="${pageContext.request.contextPath}/ProductController?action=list" class="text-primary fw-semibold text-decoration-none">View All <i class="fas fa-arrow-right ms-1"></i></a>
                </div>
                
                <div class="row g-4">
                    <div class="col-md-3">
                        <div class="category-card position-relative overflow-hidden rounded shadow-sm" style="height: 300px;">
                            <img src="${pageContext.request.contextPath}/assets/img/cat-winter.jpg" class="w-100 h-100 object-fit-cover" alt="Winter">
                            <div class="position-absolute bottom-0 start-0 w-100 p-3 bg-gradient-to-t from-black/60 to-transparent text-white">
                                <h5 class="mb-0">Winter</h5>
                            </div>
                            <a href="${pageContext.request.contextPath}/ProductController?action=category&categoryId=cat-winter" class="stretched-link"></a>
                        </div>
                    </div>
                    <!-- More categories can be added here -->
                </div>
            </div>
        </section>
    </main>

    <%@ include file="./partials/client/footer.jsp"%>
    <%@ include file="./partials/scripts.jsp"%>

</body>

</html>

