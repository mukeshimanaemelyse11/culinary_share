<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
        <jsp:include page="WEB-INF/includes/header.jsp">
            <jsp:param name="pageTitle" value="${recipe.title}" />
        </jsp:include>

        <div class="page-content">
            <div class="container">
                <div class="row">
                    <div class="col-lg-8 mx-auto">
                        <!-- Back Button -->
                        <a href="${pageContext.request.contextPath}/recipes?action=list"
                            class="btn btn-outline-custom btn-sm-custom mb-4">
                            <i class="bi bi-arrow-left"></i> Back to Recipes
                        </a>

                        <!-- Recipe Header -->
                        <div class="detail-section">
                            <c:if test="${recipe.imageUrl != null && !recipe.imageUrl.isEmpty()}">
                                <img src="${recipe.imageUrl}" alt="${recipe.title}"
                                    style="width: 100%; max-height: 400px; object-fit: cover; border-radius: var(--radius-md); margin-bottom: 1.5rem;">
                            </c:if>

                            <div class="d-flex justify-content-between align-items-start flex-wrap gap-2 mb-3">
                                <div>
                                    <span class="badge-category">${recipe.categoryName}</span>
                                    <h1
                                        style="font-family: 'Playfair Display', serif; font-weight: 700; font-size: 2rem; margin-top: 0.5rem;">
                                        ${recipe.title}
                                    </h1>
                                </div>
                                <c:if
                                    test="${sessionScope.user != null && (sessionScope.userId == recipe.userId || sessionScope.role == 'admin')}">
                                    <div class="d-flex gap-2">
                                        <a href="${pageContext.request.contextPath}/recipes?action=editForm&id=${recipe.recipeId}"
                                            class="btn btn-outline-custom btn-sm-custom">
                                            <i class="bi bi-pencil-square"></i> Edit
                                        </a>
                                        <a href="${pageContext.request.contextPath}/recipes?action=delete&id=${recipe.recipeId}"
                                            class="btn btn-danger-custom"
                                            onclick="return confirm('Are you sure you want to delete this recipe?');">
                                            <i class="bi bi-trash3"></i> Delete
                                        </a>
                                    </div>
                                </c:if>
                            </div>

                            <div class="d-flex align-items-center gap-2"
                                style="color: var(--text-muted); font-size: 0.9rem;">
                                <i class="bi bi-person-circle"></i>
                                <span>By <strong
                                        style="color: var(--text-secondary);">${recipe.username}</strong></span>
                            </div>
                        </div>

                        <!-- Ingredients -->
                        <div class="detail-section">
                            <h4><i class="bi bi-list-check me-2"></i>Ingredients</h4>
                            <ul class="ingredient-list" style="padding: 0;">
                                <c:forEach var="line" items="${fn:split(recipe.ingredients, '\\n')}">
                                    <c:if test="${!fn:trim(line).isEmpty()}">
                                        <li>${fn:trim(line)}</li>
                                    </c:if>
                                </c:forEach>
                            </ul>
                        </div>

                        <!-- Steps -->
                        <div class="detail-section">
                            <h4><i class="bi bi-signpost-2 me-2"></i>Instructions</h4>
                            <c:set var="stepCount" value="1" />
                            <c:forEach var="line" items="${fn:split(recipe.steps, '\\n')}">
                                <c:if test="${!fn:trim(line).isEmpty()}">
                                    <div class="step-item">
                                        <div class="step-number">Step ${stepCount}</div>
                                        <div style="color: var(--text-secondary);">${fn:trim(line)}</div>
                                    </div>
                                    <c:set var="stepCount" value="${stepCount + 1}" />
                                </c:if>
                            </c:forEach>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <jsp:include page="WEB-INF/includes/footer.jsp" />