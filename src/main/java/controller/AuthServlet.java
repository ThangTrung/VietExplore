package controller;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.bean.User;
import model.bo.UserBO;

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String action = request.getParameter("action");

		if (action == null) {
			action = "login";
		}

		if (!action.equals("login") && !action.equals("register")) {

			response.sendError(HttpServletResponse.SC_NOT_FOUND);
			return;
		}

		HttpSession session = request.getSession(false);

		if (session != null && session.getAttribute("currentUser") != null) {

			response.sendRedirect(request.getContextPath() + "/places?action=home");
			return;
		}

		if (action.equals("login")) {

			request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);

		} else {

			request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
		}
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		String action = request.getParameter("action");

		if ("logout".equals(action)) {
			logout(request, response);
			return;
		}

		if (!"login".equals(action) && !"register".equals(action)) {

			response.sendError(HttpServletResponse.SC_NOT_FOUND);
			return;
		}

		HttpSession session = request.getSession(false);

		if (session != null && session.getAttribute("currentUser") != null) {

			response.sendRedirect(request.getContextPath() + "/places?action=home");
			return;
		}

		try {

			if (action.equals("login")) {
				login(request, response);
			} else {
				register(request, response);
			}

		} catch (IllegalArgumentException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST);

		} catch (SQLException e) {

			getServletContext().log("Lỗi truy xuất tài khoản", e);

			response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
		}
	}

	private void login(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException, SQLException {

		String username = request.getParameter("username");
		String password = request.getParameter("password");

		if (username == null || username.trim().isEmpty() || password == null || password.isEmpty()) {

			request.setAttribute("error", "Vui lòng nhập đầy đủ thông tin");

			request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
			return;
		}

		UserBO userBO = new UserBO();

		User user = userBO.login(username, password);

		if (user == null) {

			request.setAttribute("error", "Sai tên đăng nhập hoặc mật khẩu");

			request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
			return;
		}

		HttpSession oldSession = request.getSession(false);

		if (oldSession != null) {
			oldSession.invalidate();
		}

		HttpSession session = request.getSession();

		session.setAttribute("currentUser", user);

		response.sendRedirect(request.getContextPath() + "/places?action=home");
	}

	private void register(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException, SQLException {

		User user = new User();

		user.setFullname(request.getParameter("fullname"));
		user.setUsername(request.getParameter("username"));
		user.setPassword(request.getParameter("password"));

		String confirmPassword = request.getParameter("confirmPassword");

		UserBO userBO = new UserBO();

		String error = userBO.validateRegistration(user, confirmPassword);

		if (error != null) {

			request.setAttribute("error", error);

			request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
			return;
		}

		if (userBO.register(user)) {

			request.getSession().setAttribute("success", "Đăng ký thành công");

			response.sendRedirect(request.getContextPath() + "/auth?action=login");

		} else {

			request.setAttribute("error", "Tên đăng nhập đã tồn tại");

			request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
		}
	}

	private void logout(HttpServletRequest request, HttpServletResponse response) throws IOException {

		HttpSession session = request.getSession(false);

		if (session != null) {
			session.invalidate();
		}

		response.sendRedirect(request.getContextPath() + "/places?action=home");
	}
}
