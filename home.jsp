<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <jsp:include page="WEB-INF/includes/header.jsp">
        <jsp:param name="pageTitle" value="Home" />
    </jsp:include>
    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container position-relative" style="z-index: 1;">
            <h1 class="hero-title">
                Discover & Share<br><span class="highlight">Delicious Recipes</span>
            </h1>
            <p class="hero-subtitle">
                Your go-to platform for organizing, discovering, and sharing culinary creations
                with a passionate community of food enthusiasts.
            </p>
            <div class="d-flex gap-3 justify-content-center flex-wrap">
                <a href="${pageContext.request.contextPath}/recipes?action=list" class="btn btn-primary-custom">
                    <i class="bi bi-compass"></i> Explore Recipes
                </a>
                <c:choose>
                    <c:when test="${sessionScope.user != null}">
                        <a href="${pageContext.request.contextPath}/recipes?action=addForm"
                            class="btn btn-outline-custom">
                            <i class="bi bi-plus-lg"></i> Share a Recipe
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/register.jsp" class="btn btn-outline-custom">
                            <i class="bi bi-person-plus"></i> Join Now
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="page-content">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="section-title">Why <span style="color: var(--primary-light);">CulinShare</span>?</h2>
                <p class="section-subtitle">Everything you need to manage your culinary journey</p>
            </div>

            <div class="row g-4">
                <div class="col-md-4">
                    <div class="stat-card h-100">
                        <div class="stat-icon">&#128221;</div>
                        <h5 class="mt-2 mb-2" style="color: var(--text-primary); font-weight: 600;">Create & Manage</h5>
                        <p style="color: var(--text-secondary); font-size: 0.9rem; margin: 0;">
                            Easily create, edit, and organize your recipes with our intuitive interface.
                        </p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card h-100">
                        <div class="stat-icon">&#128269;</div>
                        <h5 class="mt-2 mb-2" style="color: var(--text-primary); font-weight: 600;">Search & Discover
                        </h5>
                        <p style="color: var(--text-secondary); font-size: 0.9rem; margin: 0;">
                            Find recipes by keyword or browse categories like Breakfast, Vegan, and Desserts.
                        </p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card h-100">
                        <div class="stat-icon">&#127760;</div>
                        <h5 class="mt-2 mb-2" style="color: var(--text-primary); font-weight: 600;">Share & Connect</h5>
                        <p style="color: var(--text-secondary); font-size: 0.9rem; margin: 0;">
                            Share your culinary creations with a community of passionate food lovers.
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <jsp:include page="WEB-INF/includes/footer.jsp" />