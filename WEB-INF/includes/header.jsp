<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="CulinShare - A Digital Recipe Sharing Platform for food enthusiasts">
    <title>${param.pageTitle != null ? param.pageTitle : 'CulinShare'} | CulinShare</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.2/font/bootstrap-icons.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark sticky-top">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home.jsp">
            <span class="brand-icon">&#127859;</span> CulinShare
        </a>
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto align-items-center gap-1">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/home.jsp">
                        <i class="bi bi-house-door me-1"></i>Home
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/recipes?action=list">
                        <i class="bi bi-book me-1"></i>Recipes
                    </a>
                </li>

                <c:choose>
                    <c:when test="${sessionScope.user != null}">
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/recipes?action=myRecipes">
                                <i class="bi bi-journal-text me-1"></i>My Recipes
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/recipes?action=addForm">
                                <i class="bi bi-plus-circle me-1"></i>Add Recipe
                            </a>
                        </li>
                        <c:if test="${sessionScope.role == 'admin'}">
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/admin?action=dashboard">
                                    <i class="bi bi-shield-lock me-1"></i>Admin
                                </a>
                            </li>
                        </c:if>
                        <li class="nav-item ms-2">
                            <span class="nav-link text-muted" style="cursor: default;">
                                <i class="bi bi-person-circle me-1"></i>${sessionScope.username}
                            </span>
                        </li>
                        <li class="nav-item">
                            <a class="btn btn-outline-custom btn-sm-custom" href="${pageContext.request.contextPath}/auth?action=logout">
                                <i class="bi bi-box-arrow-right"></i> Logout
                            </a>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item ms-2">
                            <a class="btn btn-primary-custom btn-sm-custom" href="${pageContext.request.contextPath}/login.jsp">
                                <i class="bi bi-box-arrow-in-right"></i> Login
                            </a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>
