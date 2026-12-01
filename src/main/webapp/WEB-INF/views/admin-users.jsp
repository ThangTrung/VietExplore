
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<main class="page-content">

    <section class="page-banner">
        <div class="container">
            <h1>Quản trị VietExplore</h1>
            <p>Danh sách tài khoản trên hệ thống</p>
        </div>
    </section>

    <section class="section">

        <div class="container">

            <div class="admin-nav">

                <a href="${pageContext.request.contextPath}/admin">
                    Quản lý địa điểm
                </a>

                <a class="active"
                   href="${pageContext.request.contextPath}/admin?action=users">
                    Danh sách tài khoản
                </a>

            </div>

            <div class="management-heading">

                <h2>Danh sách tài khoản</h2>

                <p>
                    Tổng cộng:
                    <strong>${empty users ? 0 : users.size()}</strong>
                    tài khoản
                </p>

            </div>

            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    <c:out value="${error}" />
                </div>
            </c:if>

            <c:choose>

                <c:when test="${not empty users}">

                    <div class="table-wrapper">

                        <table class="data-table">

                            <thead>
                                <tr>
                                    <th>Mã tài khoản</th>
                                    <th>Tên đăng nhập</th>
                                    <th>Họ và tên</th>
                                    <th>Quyền</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="user" items="${users}">

                                    <tr>

                                        <td>
                                            <c:out value="${user.id}" />
                                        </td>

                                        <td class="table-title">
                                            <c:out value="${user.username}" />
                                        </td>

                                        <td>
                                            <c:out value="${user.fullname}" />
                                        </td>

                                        <td>

                                            <span class="role-badge ${user.role eq 'ADMIN' ? 'role-admin' : 'role-user'}">
                                                <c:out value="${user.role}" />
                                            </span>

                                        </td>

                                    </tr>

                                </c:forEach>

                            </tbody>

                        </table>

                    </div>

                </c:when>

                <c:otherwise>

                    <div class="empty-state empty-panel">
                        <h2>Chưa có tài khoản nào</h2>
                        <p>Danh sách tài khoản hiện đang trống.</p>
                    </div>

                </c:otherwise>

            </c:choose>

        </div>

    </section>

</main>

<jsp:include page="footer.jsp" />
