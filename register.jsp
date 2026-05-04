<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <jsp:include page="WEB-INF/includes/header.jsp">
        <jsp:param name="pageTitle" value="Register" />
    </jsp:include>

    <div class="auth-container">
        <div class="auth-card">
            <div class="text-center mb-3">
                <span style="font-size: 2.5rem;">&#129489;&#8205;&#127859;</span>
            </div>
            <h2 class="auth-title">Create Account</h2>
            <p class="auth-subtitle">Join CulinShare and start sharing your recipes</p>

            <c:if test="${error != null}">
                <div class="alert-custom-danger mb-3">
                    <i class="bi bi-exclamation-circle me-1"></i>${error}
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/auth" method="post">
                <input type="hidden" name="action" value="register">

                <div class="mb-3">
                    <label class="form-label-custom">Username</label>
                    <input type="text" name="username" class="form-control form-control-dark"
                        placeholder="Choose a username" required>
                </div>

                <div class="mb-3">
                    <label class="form-label-custom">Email</label>
                    <input type="email" name="email" class="form-control form-control-dark"
                        placeholder="Enter your email" required>
                </div>

                <div class="mb-3">
                    <label class="form-label-custom">Password</label>
                    <input type="password" name="password" class="form-control form-control-dark"
                        placeholder="Create a password" required>
                </div>

                <div class="mb-4">
                    <label class="form-label-custom">Confirm Password</label>
                    <input type="password" name="confirmPassword" class="form-control form-control-dark"
                        placeholder="Confirm your password" required>
                </div>

                <button type="submit" class="btn btn-primary-custom w-100 justify-content-center mb-3">
                    <i class="bi bi-person-plus"></i> Create Account
                </button>

                <p class="text-center mb-0" style="color: var(--text-muted); font-size: 0.9rem;">
                    Already have an account?
                    <a href="${pageContext.request.contextPath}/login.jsp"
                        style="color: var(--primary-light); text-decoration: none; font-weight: 600;">
                        Sign in here
                    </a>
                </p>
            </form>
        </div>
    </div>

    <jsp:include page="WEB-INF/includes/footer.jsp" />