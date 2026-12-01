
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<c:set var="editing" value="${not empty place and not empty place.id and place.id gt 0}" />

<main class="page-content">

    <section class="page-banner">
        <div class="container">

            <h1>${editing ? 'Chỉnh sửa địa điểm' : 'Chia sẻ địa điểm du lịch'}</h1>

            <p>Chia sẻ những điểm đến và trải nghiệm của bạn</p>

        </div>
    </section>

    <div class="container">

        <div class="form-card wide-form">

            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    <c:out value="${error}" />
                </div>
            </c:if>

            <form id="placeForm"
                  action="${pageContext.request.contextPath}/places?action=${editing ? 'update' : 'create'}"
                  method="post">

                <input type="hidden" name="csrfToken"
                       value="<c:out value='${not empty requestScope.csrfToken ? requestScope.csrfToken : sessionScope.csrfToken}' />">

                <c:if test="${editing}">
                    <input type="hidden" name="id"
                           value="<c:out value='${place.id}' />">
                </c:if>

                <div class="form-group">

                    <label for="name">Tên địa điểm *</label>

                    <input type="text"
                           id="name"
                           name="name"
                           class="form-control"
                           value="<c:out value='${place.name}' />"
                           placeholder="Ví dụ: Biển Mỹ Khê"
                           maxlength="200"
                           required>

                </div>

                <div class="form-grid">

                    <div class="form-group">

                        <label for="province">
                            Tỉnh / Thành phố *
                        </label>

                        <input type="text"
                               id="province"
                               name="province"
                               class="form-control"
                               value="<c:out value='${place.province}' />"
                               placeholder="Ví dụ: Đà Nẵng"
                               maxlength="100"
                               required>

                    </div>

                    <div class="form-group">

                        <label for="categoryId">Danh mục *</label>

                        <select id="categoryId"
                                name="categoryId"
                                class="form-control"
                                required>

                            <option value="">-- Chọn danh mục --</option>

                            <c:forEach var="category" items="${categories}">

                                <option value="<c:out value='${category.id}' />"
                                    <c:if test="${category.id eq place.categoryId}">
                                        selected
                                    </c:if>>

                                    <c:out value="${category.name}" />

                                </option>

                            </c:forEach>

                        </select>

                    </div>

                </div>

                <div class="form-group">

                    <label for="address">Địa chỉ *</label>

                    <input type="text"
                           id="address"
                           name="address"
                           class="form-control"
                           value="<c:out value='${place.address}' />"
                           placeholder="Nhập địa chỉ cụ thể"
                           maxlength="255"
                           required>

                </div>

                <div class="form-group">

                    <label for="imageUrl">Đường dẫn hình ảnh</label>

                    <input type="text"
                           id="imageUrl"
                           name="imageUrl"
                           class="form-control"
                           value="<c:out value='${place.imageUrl}' />"
                           placeholder="https://... hoặc assets/images/..."
                           maxlength="500">

                    <p class="field-help">
                        Sử dụng URL HTTPS hoặc đường dẫn ảnh trong dự án.
                    </p>

                    <div class="image-preview-box">

                        <img id="imagePreview"
                             src="${pageContext.request.contextPath}/assets/images/default.jpg"
                             data-context="${pageContext.request.contextPath}"
                             data-default="${pageContext.request.contextPath}/assets/images/default.jpg"
                             alt="Ảnh xem trước">

                    </div>

                </div>

                <div class="form-group">

                    <label for="description">
                        Mô tả và kinh nghiệm du lịch *
                    </label>

                    <textarea id="description"
                              name="description"
                              class="form-control"
                              rows="8"
                              placeholder="Giới thiệu địa điểm và chia sẻ kinh nghiệm du lịch..."
                              required><c:out value="${place.description}" /></textarea>

                </div>

                <div class="form-actions">

                    <button type="submit" class="btn">
                        ${editing ? 'Cập nhật địa điểm' : 'Đăng địa điểm'}
                    </button>

                    <button type="reset" class="btn btn-outline">
                        Reset
                    </button>

                    <a class="btn btn-outline"
                       href="${pageContext.request.contextPath}${sessionScope.currentUser.role eq 'ADMIN' ? '/admin' : '/places?action=myplaces'}">
                        Quay lại
                    </a>

                </div>

            </form>

        </div>

    </div>

</main>

<jsp:include page="footer.jsp" />
