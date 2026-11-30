<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<footer class="site-footer">
    <div class="container">

        <div class="footer-grid">

            <div>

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

                <p>
                    VietExplore là website chia sẻ thông tin
                    và những địa điểm du lịch hấp dẫn tại Việt Nam.
                </p>

                <p>
                    Chia sẻ hành trình - Kết nối đam mê.
                </p>

            </div>

            <div>
                <h3>Khám phá</h3>

                <ul class="footer-links">

                    <li>
                        <a href="${pageContext.request.contextPath}/places?action=home">
                            Trang chủ
                        </a>
                    </li>

                    <li>
                        <a href="${pageContext.request.contextPath}/places">
                            Địa điểm du lịch
                        </a>
                    </li>

                    
					<c:choose>
					
					    <c:when test="${empty sessionScope.currentUser}">
					
					        <li>
					            <a href="${pageContext.request.contextPath}/auth?action=register">
					                Tham gia cộng đồng
					            </a>
					        </li>
					
					    </c:when>
					
					    <c:otherwise>
					
					        <li>
					            <a href="${pageContext.request.contextPath}/places?action=create">
					                Chia sẻ địa điểm
					            </a>
					        </li>
					
					    </c:otherwise>
					
					</c:choose>


                </ul>
            </div>

            <div>

                <h3>Về dự án</h3>

                <p>Đề tài 15 - Công nghệ Web</p>

                <p>Website chia sẻ địa điểm du lịch</p>

                <p>Trường Đại học Bách khoa</p>

                <p>Đại học Đà Nẵng</p>

            </div>

        </div>

        <div class="footer-bottom">
            &copy; 2026 VietExplore - Khám phá Việt Nam.
        </div>

    </div>
</footer>

<script src="${pageContext.request.contextPath}/assets/js/main.js"></script>

</body>
</html>
