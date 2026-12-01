
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<main class="page-content auth-page">

    <div class="container">

        <div class="form-card auth-card">

            <div class="auth-heading">
                <div class="auth-symbol">VE</div>
                <h1>Đăng nhập</h1>
                <p>Chào mừng bạn trở lại VietExplore!</p>
            </div>

            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    <c:out value="${error}" />
                </div>
            </c:if>

            <c:if test="${not empty sessionScope.success}">
                <div class="alert alert-success">
                    <c:out value="${sessionScope.success}" />
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/auth?action=login"
                  method="post">

                <input type="hidden" name="csrfToken"
                       value="<c:out value='${not empty requestScope.csrfToken ? requestScope.csrfToken : sessionScope.csrfToken}' />">

                <div class="form-group">

                    <label for="username">Tên đăng nhập</label>

                    <input type="text"
                           id="username"
                           name="username"
                           class="form-control"
                           placeholder="Nhập tên đăng nhập"
                           value="<c:out value='${param.username}' />"
                           maxlength="50"
                           autocomplete="username"
                           required>

                </div>

                <div class="form-group">

                    <label for="password">Mật khẩu</label>

                    <div class="password-field">

                        <input type="password"
                               id="password"
                               name="password"
                               class="form-control"
                               placeholder="Nhập mật khẩu"
                               autocomplete="current-password"
                               required>

                        <button type="button"
                                class="password-toggle"
                                data-password-target="password">
                            Hiện
                        </button>

                    </div>

                </div>

                <div class="form-actions auth-actions">

                    <button type="submit" class="btn">
                        Đăng nhập
                    </button>

                    <button type="reset" class="btn btn-outline">
                        Reset
                    </button>

                </div>

            </form>

            <div class="auth-bottom">

                <p>
                    Chưa có tài khoản?
                    <a href="${pageContext.request.contextPath}/auth?action=register">
                        Đăng ký ngay
                    </a>
                </p>

                <a href="${pageContext.request.contextPath}/places?action=home">
                    Quay lại trang chủ
                </a>

            </div>

        </div>

    </div>

</main>

<jsp:include page="footer.jsp" />
