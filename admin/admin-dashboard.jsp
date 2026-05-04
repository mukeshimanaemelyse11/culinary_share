<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <jsp:include page="../WEB-INF/includes/header.jsp">
        <jsp:param name="pageTitle" value="Admin Dashboard" />
    </jsp:include>

    <div class="page-content">
        <div class="container">
            <h1 class="section-title"><i class="bi bi-shield-lock me-2" style="color: var(--primary);"></i>Admin
                Dashboard</h1>
            <p class="section-subtitle">Overview of your CulinShare platform</p>

            <!-- Stats Row -->
            <div class="row g-4 mb-5">
                <div class="col-md-4">
                    <div class="stat-card stat-users">
                        <div class="stat-icon">&#128101;</div>
                        <div class="stat-number">${totalUsers}</div>
                        <div class="stat-label">Total Users</div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card stat-recipes">
                        <div class="stat-icon">&#128214;</div>
                        <div class="stat-number">${totalRecipes}</div>
                        <div class="stat-label">Total Recipes</div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card stat-categories">
                        <div class="stat-icon">&#127991;</div>
                        <div class="stat-number">${totalCategories}</div>
                        <div class="stat-label">Categories</div>
                    </div>
                </div>
            </div>

            <!-- Quick Links -->
            <div class="row g-4">
                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/admin?action=users" class="text-decoration-none">
                        <div class="detail-section text-center" style="cursor: pointer;">
                            <i class="bi bi-people" style="font-size: 2rem; color: var(--primary-light);"></i>
                            <h5 class="mt-2" style="color: var(--text-primary);">Manage Users</h5>
                            <p style="color: var(--text-muted); font-size: 0.85rem; margin: 0;">View and manage all
                                registered users</p>
                        </div>
                    </a>
                </div>
                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/categories?action=list" class="text-decoration-none">
                        <div class="detail-section text-center" style="cursor: pointer;">
                            <i class="bi bi-tags" style="font-size: 2rem; color: var(--primary-light);"></i>
                            <h5 class="mt-2" style="color: var(--text-primary);">Manage Categories</h5>
                            <p style="color: var(--text-muted); font-size: 0.85rem; margin: 0;">Add, edit, or remove
                                recipe categories</p>
                        </div>
                    </a>
                </div>
                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/recipes?action=list" class="text-decoration-none">
                        <div class="detail-section text-center" style="cursor: pointer;">
                            <i class="bi bi-book" style="font-size: 2rem; color: var(--primary-light);"></i>
                            <h5 class="mt-2" style="color: var(--text-primary);">View All Recipes</h5>
                            <p style="color: var(--text-muted); font-size: 0.85rem; margin: 0;">Browse and moderate all
                                shared recipes</p>
                        </div>
                    </a>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="../WEB-INF/includes/footer.jsp" />