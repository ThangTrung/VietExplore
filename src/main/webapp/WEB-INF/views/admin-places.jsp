
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<main class="page-content">

    <section class="page-banner">
        <div class="container">
            <h1>Quản trị VietExplore</h1>
            <p>Quản lý toàn bộ địa điểm du lịch trên hệ thống</p>
        </div>
    </section>

    <section class="section">

        <div class="container">

            <div class="admin-nav">

                <a class="active"
                   href="${pageContext.request.contextPath}/admin">
                    Quản lý địa điểm
                </a>

                <a href="${pageContext.request.contextPath}/admin?action=users">
                    Danh sách tài khoản
                </a>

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

            <div class="management-heading">

                <h2>Quản lý địa điểm</h2>

                <a class="btn"
                   href="${pageContext.request.contextPath}/places?action=create">
                    + Thêm địa điểm
                </a>

            </div>

            <c:choose>

                <c:when test="${not empty places}">

                    <div class="table-wrapper">

                        <table class="data-table">

                            <thead>
                                <tr>
                                    <th>Mã</th>
                                    <th>Tên địa điểm</th>
                                    <th>Tỉnh / Thành phố</th>
                                    <th>Danh mục</th>
                                    <th>Người đăng</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="item" items="${places}">

                                    <c:set var="categoryName" value="Du lịch" />

                                    <c:forEach var="category" items="${categories}">
                                        <c:if test="${category.id eq item.categoryId}">
                                            <c:set var="categoryName" value="${category.name}" />
                                        </c:if>
                                    </c:forEach>

                                    <c:set var="ownerName" value="ID: ${item.userId}" />

                                    <c:forEach var="user" items="${users}">
                                        <c:if test="${user.id eq item.userId}">
                                            <c:set var="ownerName" value="${user.fullname}" />
                                        </c:if>
                                    </c:forEach>

                                    <c:url var="detailUrl" value="/places">
                                        <c:param name="action" value="detail" />
                                        <c:param name="id" value="${item.id}" />
                                    </c:url>

                                    <c:url var="editUrl" value="/places">
                                        <c:param name="action" value="edit" />
                                        <c:param name="id" value="${item.id}" />
                                    </c:url>

                                    <tr>

                                        <td>
                                            <c:out value="${item.id}" />
                                        </td>

                                        <td class="table-title">
                                            <c:out value="${item.name}" />
                                        </td>

                                        <td>
                                            <c:out value="${item.province}" />
                                        </td>

                                        <td>
                                            <c:out value="${categoryName}" />
                                        </td>

                                        <td>
                                            <c:out value="${ownerName}" />
                                        </td>

                                        <td>

                                            <div class="table-actions">

                                                <a class="btn btn-small btn-outline"
                                                   href="<c:out value='${detailUrl}' />">
                                                    Xem
                                                </a>

                                                <c:if test="${sessionScope.currentUser.role eq 'ADMIN'}">

                                                    <a class="btn btn-small"
                                                       href="<c:out value='${editUrl}' />">
                                                        Sửa
                                                    </a>

                                                    <form class="delete-form"
                                                          action="${pageContext.request.contextPath}/places?action=delete"
                                                          method="post">

                                                        <input type="hidden" name="id"
                                                               value="<c:out value='${item.id}' />">

                                                        <input type="hidden" name="csrfToken"
                                                               value="<c:out value='${not empty requestScope.csrfToken ? requestScope.csrfToken : sessionScope.csrfToken}' />">

                                                        <button type="submit"
                                                                class="btn btn-small btn-danger">
                                                            Xóa
                                                        </button>

                                                    </form>

                                                </c:if>

                                            </div>

                                        </td>

                                    </tr>

                                </c:forEach>

                            </tbody>

                        </table>

                    </div>

                </c:when>

                <c:otherwise>

                    <div class="empty-state empty-panel">
                        <h2>Chưa có địa điểm nào</h2>
                        <p>Danh sách địa điểm hiện đang trống.</p>
                    </div>

                </c:otherwise>

            </c:choose>

        </div>

    </section>

</main>

<jsp:include page="footer.jsp" />
