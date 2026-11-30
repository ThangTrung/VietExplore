
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>VietExplore - Khám phá Việt Nam</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">

</head>

<body>

<header class="site-header">

    <div class="container navbar">

        <a class="logo"
           href="${pageContext.request.contextPath}/places?action=home">

            <svg class="logo-icon"
                 viewBox="0 0 24 24"
                 fill="none"
                 stroke="currentColor"
                 stroke-width="1.8"
                 aria-hidden="true">

                <circle cx="12" cy="12" r="10"/>

                <path d="M16 8l-2.5 5.5L8 16l2.5-5.5L16 8z"/>

            </svg>

            <span>Viet<span class="logo-highlight">Explore</span></span>

        </a>

        <nav aria-label="Điều hướng chính">

            <ul class="nav-menu">

                <li>
                    <a href="${pageContext.request.contextPath}/places?action=home">
                        Trang chủ
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/places">
                        Khám phá
                    </a>
                </li>

                <c:choose>

                    <c:when test="${empty sessionScope.currentUser}">

                        <li>
                            <a href="${pageContext.request.contextPath}/auth?action=login">
                                Đăng nhập
                            </a>
                        </li>

                        <li>
                            <a class="btn btn-accent"
                               href="${pageContext.request.contextPath}/auth?action=register">
                                Đăng ký
                            </a>
                        </li>

                    </c:when>

                    <c:otherwise>

                        <li>
                            <a href="${pageContext.request.contextPath}/places?action=create">
                                Chia sẻ địa điểm
                            </a>
                        </li>

                        <li>
                            <a href="${pageContext.request.contextPath}/places?action=myplaces">
                                Bài viết của tôi
                            </a>
                        </li>

                        <c:if test="${sessionScope.currentUser.role eq 'ADMIN'}">

                            <li>
                                <a href="${pageContext.request.contextPath}/admin">
                                    Quản trị
                                </a>
                            </li>

                        </c:if>

                        <li class="nav-user">

                            Xin chào,
                            <strong>
                                <c:out value="${sessionScope.currentUser.fullname}" />
                            </strong>

                        </li>

                        <li>

                            <form class="logout-form"
                                  action="${pageContext.request.contextPath}/auth?action=logout"
                                  method="post">

                                <input type="hidden" name="csrfToken"
                                       value="<c:out value='${not empty requestScope.csrfToken ? requestScope.csrfToken : sessionScope.csrfToken}' />">

                                <button type="submit"
                                        class="logout-button">
                                    Đăng xuất
                                </button>

                            </form>

                        </li>

                    </c:otherwise>

                </c:choose>

            </ul>

        </nav>

    </div>

</header>
