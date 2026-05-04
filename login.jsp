<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <jsp:include page="WEB-INF/includes/header.jsp">
        <jsp:param name="pageTitle" value="Login" />
    </jsp:include>

    <div class="auth-container">
        <div class="auth-card">
            <div class="text-center mb-3">
                <span style="font-size: 2.5rem;">&#127859;</span>
            </div>
            <h2 class="auth-title">Welcome Back</h2>
            <p class="auth-subtitle">Sign in to your CulinShare account</p>

            <c:if test="${error != null}">
                <div class="alert-custom-danger mb-3">
                    <i class="bi bi-exclamation-circle me-1"></i>${error}
                </div>
            </c:if>
            <c:if test="${success != null}">
                <div class="alert-custom-success mb-3">
                    <i class="bi bi-check-circle me-1"></i>${success}
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/auth" method="post">
                <input type="hidden" name="action" value="login">

                <div class="mb-3">
                    <label class="form-label-custom">Username</label>
                    <input type="text" name="username" class="form-control form-control-dark"
                        placeholder="Enter your username" required>
                </div>

                <div class="mb-4">
                    <label class="form-label-custom">Password</label>
                    <input type="password" name="password" class="form-control form-control-dark"
                        placeholder="Enter your password" required>
                </div>

                <button type="submit" class="btn btn-primary-custom w-100 justify-content-center mb-3">
                    <i class="bi bi-box-arrow-in-right"></i> Sign In
                </button>

                <p class="text-center mb-0" style="color: var(--text-muted); font-size: 0.9rem;">
                    Don't have an account?
                    <a href="${pageContext.request.contextPath}/register.jsp"
                        style="color: var(--primary-light); text-decoration: none; font-weight: 600;">
                        Register here
                    </a>
                </p>
            </form>
        </div>
    </div>

    <jsp:include page="WEB-INF/includes/footer.jsp" />