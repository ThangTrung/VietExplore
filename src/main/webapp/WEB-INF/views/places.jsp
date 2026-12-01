
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<c:url var="placesUrl" value="/places" />
<c:url var="defaultImage" value="/assets/images/default.jpg" />

<main class="page-content">

    <section class="page-banner">
        <div class="container">
            <h1>Khám phá địa điểm du lịch</h1>
            <p>Tìm kiếm những điểm đến cho hành trình của bạn</p>
        </div>
    </section>

    <section class="section">

        <div class="container">

            <div class="breadcrumb">
                <a href="${pageContext.request.contextPath}/places?action=home">
                    Trang chủ
                </a>
                <span>/</span>
                <span>Khám phá</span>
            </div>

            <div class="filter-panel">

                <form action="${placesUrl}"
                      method="get"
                      class="filter-form">

                    <div class="filter-field">

                        <label for="keyword">Tìm kiếm địa điểm</label>

                        <input type="search"
                               id="keyword"
                               name="keyword"
                               class="form-control"
                               value="<c:out value='${keyword}' />"
                               placeholder="Nhập tên địa điểm...">

                    </div>

                    <div class="filter-field">

                        <label for="categoryId">Danh mục</label>

                        <select id="categoryId"
                                name="categoryId"
                                class="form-control">

                            <option value="">Tất cả danh mục</option>

                            <c:forEach var="category" items="${categories}">

                                <option value="<c:out value='${category.id}' />"
                                    <c:if test="${category.id eq categoryId}">
                                        selected
                                    </c:if>>

                                    <c:out value="${category.name}" />

                                </option>

                            </c:forEach>

                        </select>

                    </div>

                    <div class="filter-buttons">

                        <button type="submit" class="btn">
                            Tìm kiếm
                        </button>

                        <a class="btn btn-outline" href="${placesUrl}">
                            Đặt lại
                        </a>

                    </div>

                </form>

            </div>

            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    <c:out value="${error}" />
                </div>
            </c:if>

            <div class="results-heading">

                <h2>Danh sách địa điểm</h2>

                <p>
                    Tìm thấy
                    <strong>
                        <c:out value="${empty places ? 0 : places.size()}" />
                    </strong>
                    địa điểm
                </p>

            </div>

            <c:choose>

                <c:when test="${not empty places}">

                    <div class="place-grid">

                        <c:forEach var="item" items="${places}">

                            <c:set var="imageSrc" value="${defaultImage}" />

                            <c:choose>

                                <c:when test="${not empty item.imageUrl and item.imageUrl.startsWith('https://')}">
                                    <c:set var="imageSrc"
                                           value="${item.imageUrl}" />
                                </c:when>

                                <c:when test="${not empty item.imageUrl and item.imageUrl.startsWith('/assets/images/')}">
                                    <c:url var="imageSrc"
                                           value="${item.imageUrl}" />
                                </c:when>

                                <c:when test="${not empty item.imageUrl and item.imageUrl.startsWith('assets/images/')}">
                                    <c:url var="imageSrc"
                                           value="/${item.imageUrl}" />
                                </c:when>

                            </c:choose>

                            <c:set var="categoryName" value="Du lịch" />

                            <c:forEach var="category" items="${categories}">

                                <c:if test="${category.id eq item.categoryId}">
                                    <c:set var="categoryName"
                                           value="${category.name}" />
                                </c:if>

                            </c:forEach>

                            <c:url var="detailUrl" value="/places">
                                <c:param name="action" value="detail" />
                                <c:param name="id" value="${item.id}" />
                            </c:url>

                            <article class="place-card">

                                <div class="place-image-wrapper">

                                    <img class="place-image"
                                         src="<c:out value='${imageSrc}' />"
                                         alt="<c:out value='${item.name}' />"
                                         loading="lazy"
                                         data-fallback="${defaultImage}"
                                         onerror="this.onerror=null;this.src=this.dataset.fallback;">

                                    <span class="place-category">
                                        <c:out value="${categoryName}" />
                                    </span>

                                </div>

                                <div class="place-body">

                                    <h3>
                                        <c:out value="${item.name}" />
                                    </h3>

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

                                        <c:out value="${item.province}" />

                                    </p>

                                    <p class="place-description description-limit">
                                        <c:out value="${item.description}" />
                                    </p>

                                    <a class="btn"
                                       href="<c:out value='${detailUrl}' />">
                                        Xem chi tiết
                                    </a>

                                </div>

                            </article>

                        </c:forEach>

                    </div>

                </c:when>

                <c:otherwise>

                    <div class="empty-state empty-panel">

                        <svg class="empty-icon"
                             viewBox="0 0 24 24"
                             fill="none"
                             stroke="currentColor"
                             stroke-width="1.5"
                             aria-hidden="true">
                            <circle cx="10.5" cy="10.5" r="6.5"/>
                            <path d="M16 16l5 5"/>
                        </svg>

                        <h3>Không tìm thấy địa điểm phù hợp</h3>

                        <p>
                            Hãy thử sử dụng từ khóa khác
                            hoặc thay đổi danh mục tìm kiếm.
                        </p>

                        <a class="btn" href="${placesUrl}">
                            Xem tất cả địa điểm
                        </a>

                    </div>

                </c:otherwise>

            </c:choose>

        </div>

    </section>

</main>

<jsp:include page="footer.jsp" />
