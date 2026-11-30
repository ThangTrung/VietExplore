
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<jsp:include page="header.jsp" />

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

                <p>
                    Lựa chọn trải nghiệm phù hợp với sở thích của bạn
                </p>

            </div>

            <div class="category-grid">

                <div class="category-card">

                    <svg class="category-icon"
                         viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="1.7"
                         stroke-linecap="round"
                         aria-hidden="true">
                        <path d="M2 8c2-3 3 3 5 0s3-3 5 0 3 3 5 0 3-3 5 0"/>
                        <path d="M2 13c2-3 3 3 5 0s3-3 5 0 3 3 5 0 3-3 5 0"/>
                        <path d="M2 18c2-3 3 3 5 0s3-3 5 0 3 3 5 0 3-3 5 0"/>
                    </svg>

                    <h3>Biển và đảo</h3>

                </div>

                <div class="category-card">

                    <svg class="category-icon"
                         viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="1.7"
                         stroke-linejoin="round"
                         aria-hidden="true">
                        <path d="M2 20L9 5l5 8 3-5 5 12H2z"/>
                        <path d="M6 11l3 2 3-2"/>
                    </svg>

                    <h3>Thiên nhiên</h3>

                </div>

                <div class="category-card">

                    <svg class="category-icon"
                         viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="1.7"
                         stroke-linejoin="round"
                         aria-hidden="true">
                        <path d="M3 9l9-6 9 6H3z"/>
                        <path d="M3 21h18M5 18h14M6 9v9M10 9v9M14 9v9M18 9v9"/>
                    </svg>

                    <h3>Di tích lịch sử</h3>

                </div>

                <div class="category-card">

                    <svg class="category-icon"
                         viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="1.7"
                         stroke-linejoin="round"
                         aria-hidden="true">
                        <path d="M2 9l10-6 10 6H2z"/>
                        <path d="M5 9v4h14V9M2 15l10-4 10 4H2z"/>
                        <path d="M5 15v6h14v-6M10 21v-4h4v4"/>
                    </svg>

                    <h3>Văn hóa và kiến trúc</h3>

                </div>

                <div class="category-card">

                    <svg class="category-icon"
                         viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="1.7"
                         stroke-linecap="round"
                         aria-hidden="true">
                        <circle cx="12" cy="10" r="8"/>
                        <circle cx="12" cy="10" r="2"/>
                        <path d="M12 2v6M12 12v6M4 10h6M14 10h6"/>
                        <path d="M6.3 4.3l4.3 4.3M13.4 11.4l4.3 4.3"/>
                        <path d="M17.7 4.3l-4.3 4.3M10.6 11.4l-4.3 4.3"/>
                        <path d="M12 12l-5 10M12 12l5 10M5 22h14"/>
                    </svg>

                    <h3>Khu vui chơi</h3>

                </div>

                <div class="category-card">

                    <svg class="category-icon"
                         viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="1.7"
                         stroke-linecap="round"
                         aria-hidden="true">
                        <path d="M4 3v6a3 3 0 006 0V3"/>
                        <path d="M7 3v19M19 3c-3 3-4 6-4 10h4M19 3v19"/>
                    </svg>

                    <h3>Ẩm thực</h3>

                </div>

            </div>

        </div>

    </section>

    <section class="section section-white">

        <div class="container">

            <div class="section-heading">

                <h2>Địa điểm nổi bật</h2>

                <p>
                    Những điểm đến hấp dẫn dành cho hành trình của bạn
                </p>

            </div>

            <div class="place-grid">

                <article class="place-card">

                    <div class="place-image-wrapper">

                        <img class="place-image"
                             src="${pageContext.request.contextPath}/assets/images/my-khe.jpg"
                             alt="Biển Mỹ Khê"
                             loading="lazy"
                             onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/images/default.jpg';">

                        <span class="place-category">
                            Biển và đảo
                        </span>

                    </div>

                    <div class="place-body">

                        <h3>Biển Mỹ Khê</h3>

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

                            Đà Nẵng

                        </p>

                        <p class="place-description">
                            Bãi biển nổi tiếng với bờ cát trắng,
                            làn nước trong xanh và không gian
                            thiên nhiên tuyệt đẹp.
                        </p>

                        <button class="btn"
                                type="button"
                                disabled
                                title="Chờ tích hợp dữ liệu địa điểm">
                            Xem chi tiết
                        </button>

                    </div>

                </article>

                <article class="place-card">

                    <div class="place-image-wrapper">

                        <img class="place-image"
                             src="${pageContext.request.contextPath}/assets/images/hoi-an.jpg"
                             alt="Phố cổ Hội An"
                             loading="lazy"
                             onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/images/default.jpg';">

                        <span class="place-category">
                            Văn hóa và kiến trúc
                        </span>

                    </div>

                    <div class="place-body">

                        <h3>Phố cổ Hội An</h3>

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

                            Hội An

                        </p>

                        <p class="place-description">
                            Khám phá vẻ đẹp cổ kính của những
                            ngôi nhà vàng, những con phố nhỏ
                            và không gian đèn lồng đầy màu sắc.
                        </p>

                        <button class="btn"
                                type="button"
                                disabled
                                title="Chờ tích hợp dữ liệu địa điểm">
                            Xem chi tiết
                        </button>

                    </div>

                </article>

                <article class="place-card">

                    <div class="place-image-wrapper">

                        <img class="place-image"
                             src="${pageContext.request.contextPath}/assets/images/dai-noi-hue.jpg"
                             alt="Đại Nội Huế"
                             loading="lazy"
                             onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/images/default.jpg';">

                        <span class="place-category">
                            Di tích lịch sử
                        </span>

                    </div>

                    <div class="place-body">

                        <h3>Đại Nội Huế</h3>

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

                            Thành phố Huế

                        </p>

                        <p class="place-description">
                            Tìm hiểu lịch sử, văn hóa và vẻ đẹp
                            kiến trúc cung đình tại vùng đất
                            cố đô của Việt Nam.
                        </p>

                        <button class="btn"
                                type="button"
                                disabled
                                title="Chờ tích hợp dữ liệu địa điểm">
                            Xem chi tiết
                        </button>

                    </div>

                </article>

            </div>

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
