
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<main class="page-content">

    <section class="section">

        <div class="container">

            <div class="error-card">

                <div class="error-symbol">!</div>

                <h1>Không thể thực hiện yêu cầu</h1>

                <p>

                    <c:out value="${error}"
                           default="Đã xảy ra lỗi. Vui lòng thử lại sau." />

                </p>

                <div class="error-actions">

                    <a class="btn"
                       href="${pageContext.request.contextPath}/places?action=home">
                        Về trang chủ
                    </a>

                    <a class="btn btn-outline"
                       href="${pageContext.request.contextPath}/places">
                        Khám phá địa điểm
                    </a>

                </div>

            </div>

        </div>

    </section>

</main>

<jsp:include page="footer.jsp" />
