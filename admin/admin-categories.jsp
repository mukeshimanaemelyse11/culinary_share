<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <jsp:include page="../WEB-INF/includes/header.jsp">
        <jsp:param name="pageTitle" value="Manage Categories" />
    </jsp:include>

    <div class="page-content">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h1 class="section-title"><i class="bi bi-tags me-2" style="color: var(--primary);"></i>Manage
                        Categories</h1>
                    <p class="section-subtitle mb-0">Add, edit, or remove recipe categories</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin?action=dashboard"
                    class="btn btn-outline-custom btn-sm-custom">
                    <i class="bi bi-arrow-left"></i> Back to Dashboard
                </a>
            </div>

            <div class="row g-4">
                <!-- Add / Edit Form -->
                <div class="col-lg-5">
                    <div class="detail-section">
                        <h4>
                            <c:choose>
                                <c:when test="${editCategory != null}">
                                    <i class="bi bi-pencil-square me-2"></i>Edit Category
                                </c:when>
                                <c:otherwise>
                                    <i class="bi bi-plus-circle me-2"></i>Add Category
                                </c:otherwise>
                            </c:choose>
                        </h4>

                        <form action="${pageContext.request.contextPath}/categories" method="post" class="mt-3">
                            <c:choose>
                                <c:when test="${editCategory != null}">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="categoryId" value="${editCategory.categoryId}">
                                </c:when>
                                <c:otherwise>
                                    <input type="hidden" name="action" value="add">
                                </c:otherwise>
                            </c:choose>

                            <div class="mb-3">
                                <label class="form-label-custom">Category Name *</label>
                                <input type="text" name="categoryName" class="form-control form-control-dark"
                                    placeholder="e.g., Mediterranean"
                                    value="${editCategory != null ? editCategory.categoryName : ''}" required>
                            </div>

                            <div class="d-flex gap-2">
                                <button type="submit" class="btn btn-primary-custom">
                                    <c:choose>
                                        <c:when test="${editCategory != null}">
                                            <i class="bi bi-check-lg"></i> Update
                                        </c:when>
                                        <c:otherwise>
                                            <i class="bi bi-plus-lg"></i> Add Category
                                        </c:otherwise>
                                    </c:choose>
                                </button>
                                <c:if test="${editCategory != null}">
                                    <a href="${pageContext.request.contextPath}/categories?action=list"
                                        class="btn btn-outline-custom">
                                        Cancel
                                    </a>
                                </c:if>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- Categories List -->
                <div class="col-lg-7">
                    <div class="detail-section" style="padding: 0; overflow: hidden;">
                        <c:choose>
                            <c:when test="${categories != null && !categories.isEmpty()}">
                                <div class="table-responsive">
                                    <table class="table-dark-custom">
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Category Name</th>
                                                <th style="text-align: center;">Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="cat" items="${categories}">
                                                <tr>
                                                    <td>${cat.categoryId}</td>
                                                    <td><strong>${cat.categoryName}</strong></td>
                                                    <td style="text-align: center;">
                                                        <div class="d-flex gap-2 justify-content-center">
                                                            <a href="${pageContext.request.contextPath}/categories?action=editForm&id=${cat.categoryId}"
                                                                class="btn btn-outline-custom btn-sm-custom">
                                                                <i class="bi bi-pencil-square"></i>
                                                            </a>
                                                            <a href="${pageContext.request.contextPath}/categories?action=delete&id=${cat.categoryId}"
                                                                class="btn btn-danger-custom"
                                                                onclick="return confirm('Are you sure you want to delete: ${cat.categoryName}?');">
                                                                <i class="bi bi-trash3"></i>
                                                            </a>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="empty-state">
                                    <div class="empty-icon">&#127991;</div>
                                    <h5>No categories yet</h5>
                                    <p>Add your first category using the form</p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="../WEB-INF/includes/footer.jsp" />