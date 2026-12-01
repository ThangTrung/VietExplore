
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<c:url var="placesUrl" value="/places" />
<c:url var="defaultImage" value="/assets/images/default.jpg" />

<main class="page-content">

    <section class="section">

        <div class="container">

            <c:choose>

                <c:when test="${not empty place}">

                    <c:set var="imageSrc" value="${defaultImage}" />

                    <c:choose>

                        <c:when test="${not empty place.imageUrl and place.imageUrl.startsWith('https://')}">
                            <c:set var="imageSrc"
                                   value="${place.imageUrl}" />
                        </c:when>

                        <c:when test="${not empty place.imageUrl and place.imageUrl.startsWith('/assets/images/')}">
                            <c:url var="imageSrc"
                                   value="${place.imageUrl}" />
                        </c:when>

                        <c:when test="${not empty place.imageUrl and place.imageUrl.startsWith('assets/images/')}">
                            <c:url var="imageSrc"
                                   value="/${place.imageUrl}" />
                        </c:when>

                    </c:choose>

                    <c:set var="categoryName" value="Du lịch" />

                    <c:forEach var="category" items="${categories}">

                        <c:if test="${category.id eq place.categoryId}">
                            <c:set var="categoryName"
                                   value="${category.name}" />
                        </c:if>

                    </c:forEach>

                    <div class="breadcrumb">

                        <a href="${pageContext.request.contextPath}/places?action=home">
                            Trang chủ
                        </a>

                        <span>/</span>

                        <a href="${placesUrl}">Khám phá</a>

                        <span>/</span>

                        <span>
                            <c:out value="${place.name}" />
                        </span>

                    </div>

                    <article class="detail-card">

                        <div class="detail-image-wrapper">

                            <img class="detail-image"
                                 src="<c:out value='${imageSrc}' />"
                                 alt="<c:out value='${place.name}' />"
                                 data-fallback="${defaultImage}"
                                 onerror="this.onerror=null;this.src=this.dataset.fallback;">

                        </div>

                        <div class="detail-heading">

                            <span class="detail-category">
                                <c:out value="${categoryName}" />
                            </span>

                            <h1>
                                <c:out value="${place.name}" />
                            </h1>

                            <p class="place-location">

                                <svg class="location-icon"
                                     viewBox="0 0 24 24"
                                     fill="none"
                                     stroke="currentColor"
                                     stroke-width="2"
                                     aria-hidden="true">
                                    <path d="M20 10c0 5-8 11-8 11S4 15 4 10a8 8 0 1116 0z"/>
                                    <circle cx="12" cy="10" r="2.5"/>
                                </svg>

                                <c:out value="${place.province}" />

                            </p>

                        </div>

                        <div class="detail-grid">

                            <div class="detail-content">

                                <h2>Giới thiệu và kinh nghiệm du lịch</h2>

                                <div class="detail-description">
                                    <c:out value="${place.description}"
                                           default="Chưa có nội dung giới thiệu." />
                                </div>

                            </div>

                            <aside class="detail-information">

                                <h2>Thông tin địa điểm</h2>

                                <div class="info-item">

                                    <span class="info-label">Địa điểm</span>

                                    <p>
                                        <c:out value="${place.name}" />
                                    </p>

                                </div>

                                <div class="info-item">

                                    <span class="info-label">
                                        Tỉnh / Thành phố
                                    </span>

                                    <p>
                                        <c:out value="${place.province}" />
                                    </p>

                                </div>

                                <div class="info-item">

                                    <span class="info-label">Địa chỉ</span>

                                    <p>
                                        <c:out value="${place.address}"
                                               default="Chưa cập nhật" />
                                    </p>

                                </div>

                                <div class="info-item">

                                    <span class="info-label">Danh mục</span>

                                    <p>
                                        <c:out value="${categoryName}" />
                                    </p>

                                </div>

                                <div class="info-item">

                                    <span class="info-label">Người đăng</span>

                                    <p>

                                        <c:choose>

                                            <c:when test="${not empty authorName}">
                                                <c:out value="${authorName}" />
                                            </c:when>

                                            <c:otherwise>
                                                Thành viên VietExplore
                                            </c:otherwise>

                                        </c:choose>

                                    </p>

                                </div>

                                <div class="info-item">

                                    <span class="info-label">Ngày đăng</span>

                                    <p>
                                        <c:out value="${place.createdAt}"
                                               default="Chưa cập nhật" />
                                    </p>

                                </div>

                            </aside>

                        </div>

                        <div class="detail-actions">

                            <a class="btn"
                               href="${placesUrl}">

                                Quay lại danh sách

                            </a>

                        </div>

                    </article>

                </c:when>

                <c:otherwise>

                    <div class="empty-state empty-panel">

                        <h2>Không tìm thấy địa điểm</h2>

                        <p>
                            Địa điểm này không tồn tại
                            hoặc đã bị xóa.
                        </p>

                        <a class="btn" href="${placesUrl}">
                            Quay lại danh sách
                        </a>

                    </div>

                </c:otherwise>

            </c:choose>

        </div>

    </section>

</main>

<jsp:include page="footer.jsp" />
