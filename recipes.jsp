<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <jsp:include page="WEB-INF/includes/header.jsp">
        <jsp:param name="pageTitle" value="${pageTitle != null ? pageTitle : 'All Recipes'}" />
    </jsp:include>

    <div class="page-content">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                <div>
                    <h1 class="section-title">${pageTitle != null ? pageTitle : 'All Recipes'}</h1>
                    <p class="section-subtitle mb-0">Browse and discover delicious culinary creations</p>
                </div>
                <c:if test="${sessionScope.user != null}">
                    <a href="${pageContext.request.contextPath}/recipes?action=addForm" class="btn btn-primary-custom">
                        <i class="bi bi-plus-lg"></i> New Recipe
                    </a>
                </c:if>
            </div>

            <!-- Search Bar -->
            <div class="search-bar">
                <form action="${pageContext.request.contextPath}/recipes" method="get" class="d-flex gap-2 flex-wrap">
                    <input type="hidden" name="action" value="search">
                    <div class="flex-grow-1">
                        <input type="text" name="keyword" class="form-control form-control-dark"
                            placeholder="Search recipes by title..." value="${keyword}">
                    </div>
                    <button type="submit" class="btn btn-primary-custom">
                        <i class="bi bi-search"></i> Search
                    </button>
                    <a href="${pageContext.request.contextPath}/recipes?action=list" class="btn btn-outline-custom">
                        <i class="bi bi-x-lg"></i> Clear
                    </a>
                </form>
            </div>

            <!-- Category Filter Pills -->
            <c:if test="${categories != null && !categories.isEmpty()}">
                <div class="category-pills">
                    <a href="${pageContext.request.contextPath}/recipes?action=list"
                        class="category-pill ${selectedCategory == null ? 'active' : ''}">
                        All
                    </a>
                    <c:forEach var="cat" items="${categories}">
                        <a href="${pageContext.request.contextPath}/recipes?action=byCategory&categoryId=${cat.categoryId}"
                            class="category-pill ${selectedCategory == cat.categoryId ? 'active' : ''}">
                            ${cat.categoryName}
                        </a>
                    </c:forEach>
                </div>
            </c:if>

            <!-- Recipe Grid -->
            <c:choose>
                <c:when test="${recipes != null && !recipes.isEmpty()}">
                    <div class="row g-4">
                        <c:forEach var="recipe" items="${recipes}">
                            <div class="col-md-6 col-lg-4">
                                <div class="recipe-card">
                                    <c:choose>
                                        <c:when test="${recipe.imageUrl != null && !recipe.imageUrl.isEmpty()}">
                                            <img src="${recipe.imageUrl}" class="card-img-top" alt="${recipe.title}">
                                        </c:when>
                                        <c:otherwise>
                                            <div class="card-img-placeholder">&#127858;</div>
                                        </c:otherwise>
                                    </c:choose>
                                    <div class="card-body">
                                        <span class="badge-category">${recipe.categoryName}</span>
                                        <h5 class="card-title">
                                            <a
                                                href="${pageContext.request.contextPath}/recipes?action=view&id=${recipe.recipeId}">
                                                ${recipe.title}
                                            </a>
                                        </h5>
                                        <div class="card-meta">
                                            <i class="bi bi-person-circle"></i>
                                            <span>${recipe.username}</span>
                                            <c:if
                                                test="${sessionScope.user != null && (sessionScope.userId == recipe.userId || sessionScope.role == 'admin')}">
                                                <span class="ms-auto d-flex gap-2">
                                                    <a href="${pageContext.request.contextPath}/recipes?action=editForm&id=${recipe.recipeId}"
                                                        class="text-warning" title="Edit">
                                                        <i class="bi bi-pencil-square"></i>
                                                    </a>
                                                    <a href="${pageContext.request.contextPath}/recipes?action=delete&id=${recipe.recipeId}"
                                                        class="text-danger" title="Delete"
                                                        onclick="return confirm('Are you sure you want to delete this recipe?');">
                                                        <i class="bi bi-trash3"></i>
                                                    </a>
                                                </span>
                                            </c:if>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <div class="empty-icon">&#127869;</div>
                        <h5>No recipes found</h5>
                        <p>Be the first to share a delicious recipe!</p>
                        <c:if test="${sessionScope.user != null}">
                            <a href="${pageContext.request.contextPath}/recipes?action=addForm"
                                class="btn btn-primary-custom mt-2">
                                <i class="bi bi-plus-lg"></i> Add Recipe
                            </a>
                        </c:if>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <jsp:include page="WEB-INF/includes/footer.jsp" />