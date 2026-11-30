
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<c:url var="defaultImage" value="/assets/images/default.jpg" />

<main class="page-content">

    <section class="hero">

        <img class="hero-image"
             src="${pageContext.request.contextPath}/assets/images/banner.jpg"
             alt="Phong cảnh du lịch Việt Nam">

        <div class="hero-content">

            <div class="hero-label">
                VietExplore - Hành trình khám phá
            </div>

            <h1>Khám phá vẻ đẹp Việt Nam</h1>

            <p>Mỗi điểm đến, một câu chuyện mới</p>

            <form class="search-form"
                  action="${pageContext.request.contextPath}/places"
                  method="get">

                <svg class="search-icon"
                     viewBox="0 0 24 24"
                     fill="none"
                     stroke="currentColor"
                     stroke-width="2"
                     aria-hidden="true">

                    <circle cx="11" cy="11" r="7"/>
                    <path d="M16 16l5 5"/>

                </svg>

                <input type="search"
                       name="keyword"
                       placeholder="Bạn muốn khám phá nơi nào?"
                       aria-label="Tìm kiếm địa điểm">

                <button class="btn btn-accent" type="submit">
                    Tìm kiếm
                </button>

            </form>

        </div>

    </section>

    <section class="section">

        <div class="container">

            <div class="section-heading">
                <h2>Khám phá theo danh mục</h2>
                <p>Lựa chọn trải nghiệm phù hợp với sở thích của bạn</p>
            </div>

            <c:if test="${empty categories}">
                <div class="empty-state">Chưa có danh mục.</div>
            </c:if>

            <div class="category-grid">

                <c:forEach var="category" items="${categories}">

                    <c:url var="categoryUrl" value="/places">
                        <c:param name="categoryId" value="${category.id}" />
                    </c:url>

                    <a class="category-card"
                       href="<c:out value='${categoryUrl}' />">

                        <svg class="category-icon"
                             viewBox="0 0 24 24"
                             fill="none"
                             stroke="currentColor"
                             stroke-width="1.7"
                             stroke-linecap="round"
                             stroke-linejoin="round"
                             aria-hidden="true">

                            <c:choose>

                                <c:when test="${category.name eq 'Biển và đảo'}">
                                    <path d="M2 8c2-3 3 3 5 0s3-3 5 0 3 3 5 0 3-3 5 0"/>
                                    <path d="M2 13c2-3 3 3 5 0s3-3 5 0 3 3 5 0 3-3 5 0"/>
                                    <path d="M2 18c2-3 3 3 5 0s3-3 5 0 3 3 5 0 3-3 5 0"/>
                                </c:when>

                                <c:when test="${category.name eq 'Thiên nhiên'}">
                                    <path d="M2 20L9 5l5 8 3-5 5 12H2z"/>
                                    <path d="M6 11l3 2 3-2"/>
                                </c:when>

                                <c:when test="${category.name eq 'Di tích lịch sử'}">
                                    <path d="M3 9l9-6 9 6H3z"/>
                                    <path d="M3 21h18M5 18h14M6 9v9M10 9v9M14 9v9M18 9v9"/>
                                </c:when>

                                <c:when test="${category.name eq 'Văn hóa và kiến trúc'}">
                                    <path d="M2 9l10-6 10 6H2z"/>
                                    <path d="M5 9v4h14V9M2 15l10-4 10 4H2z"/>
                                    <path d="M5 15v6h14v-6M10 21v-4h4v4"/>
                                </c:when>

                                <c:when test="${category.name eq 'Khu vui chơi'}">
                                    <circle cx="12" cy="10" r="8"/>
                                    <circle cx="12" cy="10" r="2"/>
                                    <path d="M12 2v6M12 12v6M4 10h6M14 10h6"/>
                                    <path d="M6.3 4.3l4.3 4.3M13.4 11.4l4.3 4.3"/>
                                    <path d="M17.7 4.3l-4.3 4.3M10.6 11.4l-4.3 4.3"/>
                                    <path d="M12 12l-5 10M12 12l5 10M5 22h14"/>
                                </c:when>

                                <c:when test="${category.name eq 'Ẩm thực'}">
                                    <path d="M4 3v6a3 3 0 006 0V3"/>
                                    <path d="M7 3v19M19 3c-3 3-4 6-4 10h4M19 3v19"/>
                                </c:when>

                                <c:otherwise>
                                    <circle cx="12" cy="12" r="10"/>
                                    <path d="M16 8l-2.5 5.5L8 16l2.5-5.5L16 8z"/>
                                </c:otherwise>

                            </c:choose>

                        </svg>

                        <h3>
                            <c:out value="${category.name}" />
                        </h3>

                    </a>

                </c:forEach>

            </div>

        </div>

    </section>

    <section class="section section-white">

        <div class="container">

            <div class="section-heading">
                <h2>Địa điểm nổi bật</h2>
                <p>Những điểm đến hấp dẫn dành cho hành trình của bạn</p>
            </div>

            <c:choose>

                <c:when test="${not empty places}">

                    <div class="place-grid">

                        <c:forEach var="item" items="${places}" end="2">

                            <c:set var="imageSrc" value="${defaultImage}" />

                            <c:choose>

                                <c:when test="${not empty item.imageUrl and item.imageUrl.startsWith('https://')}">
                                    <c:set var="imageSrc" value="${item.imageUrl}" />
                                </c:when>

                                <c:when test="${not empty item.imageUrl and item.imageUrl.startsWith('/assets/images/')}">
                                    <c:url var="imageSrc" value="${item.imageUrl}" />
                                </c:when>

                                <c:when test="${not empty item.imageUrl and item.imageUrl.startsWith('assets/images/')}">
                                    <c:url var="imageSrc" value="/${item.imageUrl}" />
                                </c:when>

                            </c:choose>

                            <c:set var="categoryName" value="Du lịch" />

                            <c:forEach var="category" items="${categories}">
                                <c:if test="${category.id eq item.categoryId}">
                                    <c:set var="categoryName" value="${category.name}" />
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
                        <h3>Chưa có địa điểm nổi bật</h3>
                        <p>Hãy quay lại khi có địa điểm mới.</p>
                    </div>

                </c:otherwise>

            </c:choose>

            <div class="section-action">

                <a class="btn"
                   href="${pageContext.request.contextPath}/places">
                    Khám phá tất cả địa điểm
                </a>

            </div>

        </div>

    </section>

</main>

<jsp:include page="footer.jsp" />
