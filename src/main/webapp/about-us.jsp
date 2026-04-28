<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:set var="pageTitle" value="About Us | Nifty" scope="request" />
<c:set var="activePage" value="about-us" scope="request" />

<!DOCTYPE html>
<html lang="en">

    <%@ include file="./partials/client/header.jsp"%>

<body>

    <%@ include file="./partials/client/navbar.jsp"%>

    <main class="py-5">
        <div class="container animate-fade-in">
            <div class="row g-5 align-items-center">
                <div class="col-lg-6">
                    <h1 class="display-4 fw-bold mb-4">Our Story</h1>
                    <p class="lead text-muted mb-4">Nifty is more than just a clothing store. It's a destination for fashion-forward shoppers who value style, comfort, and quality.</p>
                    <p class="text-secondary mb-4">Founded with a passion for helping our customers look and feel their best, we strive to provide an extensive selection of apparel that helps you express your unique identity. From classic staples to the latest trends, every piece in our collection is curated with care.</p>
                    <div class="row g-4 mt-2">
                        <div class="col-6">
                            <div class="p-3 bg-light rounded-3 text-center">
                                <h3 class="fw-bold mb-1 text-primary">5k+</h3>
                                <p class="small text-muted mb-0">Happy Customers</p>
                            </div>
                        </div>
                        <div class="col-6">
                            <div class="p-3 bg-light rounded-3 text-center">
                                <h3 class="fw-bold mb-1 text-primary">200+</h3>
                                <p class="small text-muted mb-0">Premium Products</p>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6">
                    <div class="position-relative">
                        <img src="${pageContext.request.contextPath}/assets/img/about.png" class="img-fluid rounded-4 shadow-lg" alt="About Nifty">
                        <div class="position-absolute top-0 end-0 m-4 bg-white p-3 rounded-circle shadow-sm">
                            <i class="fas fa-heart text-danger fa-2x"></i>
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