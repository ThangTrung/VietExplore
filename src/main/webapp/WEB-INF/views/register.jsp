
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<main class="page-content auth-page">

    <div class="container">

        <div class="form-card auth-card">

            <div class="auth-heading">
                <div class="auth-symbol">VE</div>
                <h1>Đăng ký</h1>
                <p>Tham gia cộng đồng khám phá Việt Nam</p>
            </div>

            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    <c:out value="${error}" />
                </div>
            </c:if>

            <form id="registerForm"
                  action="${pageContext.request.contextPath}/auth?action=register"
                  method="post">

                <input type="hidden" name="csrfToken"
                       value="<c:out value='${not empty requestScope.csrfToken ? requestScope.csrfToken : sessionScope.csrfToken}' />">

                <div class="form-group">

                    <label for="fullname">Họ và tên</label>

                    <input type="text"
                           id="fullname"
                           name="fullname"
                           class="form-control"
                           placeholder="Nhập họ và tên"
                           value="<c:out value='${param.fullname}' />"
                           maxlength="100"
                           autocomplete="name"
                           required>

                </div>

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
                               autocomplete="new-password"
                               required>

                        <button type="button"
                                class="password-toggle"
                                data-password-target="password">
                            Hiện
                        </button>

                    </div>

                </div>

                <div class="form-group">

                    <label for="confirmPassword">
                        Xác nhận mật khẩu
                    </label>

                    <div class="password-field">

                        <input type="password"
                               id="confirmPassword"
                               name="confirmPassword"
                               class="form-control"
                               placeholder="Nhập lại mật khẩu"
                               autocomplete="new-password"
                               required>

                        <button type="button"
                                class="password-toggle"
                                data-password-target="confirmPassword">
                            Hiện
                        </button>

                    </div>

                </div>

                <div class="form-actions auth-actions">

                    <button type="submit" class="btn">
                        Đăng ký
                    </button>

                    <button type="reset" class="btn btn-outline">
                        Reset
                    </button>

                </div>

            </form>

            <div class="auth-bottom">

                <p>
                    Đã có tài khoản?
                    <a href="${pageContext.request.contextPath}/auth?action=login">
                        Đăng nhập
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
