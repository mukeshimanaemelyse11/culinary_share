<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <jsp:include page="../WEB-INF/includes/header.jsp">
        <jsp:param name="pageTitle" value="Manage Users" />
    </jsp:include>

    <div class="page-content">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h1 class="section-title"><i class="bi bi-people me-2" style="color: var(--primary);"></i>Manage
                        Users</h1>
                    <p class="section-subtitle mb-0">View and manage all registered users</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin?action=dashboard"
                    class="btn btn-outline-custom btn-sm-custom">
                    <i class="bi bi-arrow-left"></i> Back to Dashboard
                </a>
            </div>

            <div class="detail-section" style="padding: 0; overflow: hidden;">
                <c:choose>
                    <c:when test="${users != null && !users.isEmpty()}">
                        <div class="table-responsive">
                            <table class="table-dark-custom">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Username</th>
                                        <th>Email</th>
                                        <th>Role</th>
                                        <th style="text-align: center;">Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="user" items="${users}">
                                        <tr>
                                            <td>${user.userId}</td>
                                            <td>
                                                <strong>${user.username}</strong>
                                            </td>
                                            <td>${user.email}</td>
                                            <td>
                                                <span class="badge-category"
                                                    style="${user.role == 'admin' ? 'background: rgba(99, 102, 241, 0.15); color: #818CF8; border-color: rgba(99, 102, 241, 0.3);' : ''}">
                                                    ${user.role}
                                                </span>
                                            </td>
                                            <td style="text-align: center;">
                                                <c:if test="${user.role != 'admin'}">
                                                    <a href="${pageContext.request.contextPath}/admin?action=deleteUser&id=${user.userId}"
                                                        class="btn btn-danger-custom"
                                                        onclick="return confirm('Are you sure you want to delete user: ${user.username}?');">
                                                        <i class="bi bi-trash3"></i> Delete
                                                    </a>
                                                </c:if>
                                                <c:if test="${user.role == 'admin'}">
                                                    <span
                                                        style="color: var(--text-muted); font-size: 0.85rem;">Protected</span>
                                                </c:if>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <div class="empty-icon">&#128101;</div>
                            <h5>No users found</h5>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <jsp:include page="../WEB-INF/includes/footer.jsp" />