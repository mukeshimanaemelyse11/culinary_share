<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <jsp:include page="WEB-INF/includes/header.jsp">
        <jsp:param name="pageTitle" value="${recipe != null ? 'Edit Recipe' : 'Add Recipe'}" />
    </jsp:include>

    <div class="page-content">
        <div class="container">
            <div class="row">
                <div class="col-lg-8 mx-auto">
                    <a href="${pageContext.request.contextPath}/recipes?action=myRecipes"
                        class="btn btn-outline-custom btn-sm-custom mb-4">
                        <i class="bi bi-arrow-left"></i> Back to My Recipes
                    </a>

                    <div class="detail-section">
                        <h2 style="font-family: 'Playfair Display', serif; font-weight: 700; margin-bottom: 1.5rem;">
                            <c:choose>
                                <c:when test="${recipe != null}">
                                    <i class="bi bi-pencil-square me-2" style="color: var(--primary);"></i>Edit Recipe
                                </c:when>
                                <c:otherwise>
                                    <i class="bi bi-plus-circle me-2" style="color: var(--primary);"></i>Add New Recipe
                                </c:otherwise>
                            </c:choose>
                        </h2>

                        <form action="${pageContext.request.contextPath}/recipes" method="post">
                            <c:choose>
                                <c:when test="${recipe != null}">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="recipeId" value="${recipe.recipeId}">
                                </c:when>
                                <c:otherwise>
                                    <input type="hidden" name="action" value="add">
                                </c:otherwise>
                            </c:choose>

                            <div class="mb-3">
                                <label class="form-label-custom">Recipe Title *</label>
                                <input type="text" name="title" class="form-control form-control-dark"
                                    placeholder="e.g., Classic Margherita Pizza"
                                    value="${recipe != null ? recipe.title : ''}" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label-custom">Category *</label>
                                <select name="categoryId" class="form-select form-select-dark" required>
                                    <option value="">Select a category</option>
                                    <c:forEach var="cat" items="${categories}">
                                        <option value="${cat.categoryId}" ${recipe !=null &&
                                            recipe.categoryId==cat.categoryId ? 'selected' : '' }>
                                            ${cat.categoryName}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="mb-3">
                                <label class="form-label-custom">Image URL</label>
                                <input type="url" name="imageUrl" class="form-control form-control-dark"
                                    placeholder="https://example.com/image.jpg"
                                    value="${recipe != null ? recipe.imageUrl : ''}">
                                <small style="color: var(--text-muted);">Paste a direct link to an image of your
                                    dish</small>
                            </div>

                            <div class="mb-3">
                                <label class="form-label-custom">Ingredients * <small>(one per line)</small></label>
                                <textarea name="ingredients" class="form-control form-control-dark" rows="6"
                                    placeholder="2 cups flour&#10;1 cup water&#10;1 tbsp olive oil&#10;..."
                                    required>${recipe != null ? recipe.ingredients : ''}</textarea>
                            </div>

                            <div class="mb-4">
                                <label class="form-label-custom">Instructions / Steps * <small>(one step per
                                        line)</small></label>
                                <textarea name="steps" class="form-control form-control-dark" rows="8"
                                    placeholder="Preheat oven to 450F.&#10;Mix flour, water, and salt to form dough.&#10;Roll out dough and add toppings.&#10;..."
                                    required>${recipe != null ? recipe.steps : ''}</textarea>
                            </div>

                            <div class="d-flex gap-3">
                                <button type="submit" class="btn btn-primary-custom">
                                    <c:choose>
                                        <c:when test="${recipe != null}">
                                            <i class="bi bi-check-lg"></i> Update Recipe
                                        </c:when>
                                        <c:otherwise>
                                            <i class="bi bi-plus-lg"></i> Add Recipe
                                        </c:otherwise>
                                    </c:choose>
                                </button>
                                <a href="${pageContext.request.contextPath}/recipes?action=myRecipes"
                                    class="btn btn-outline-custom">
                                    Cancel
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="WEB-INF/includes/footer.jsp" />