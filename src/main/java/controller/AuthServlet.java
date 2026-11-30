
package controller;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.UserDAO;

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

		HttpSession session = request.getSession(false);

		if (session != null && session.getAttribute("currentUser") != null) {
			response.sendRedirect(request.getContextPath() + "/places?action=home");
			return;
		}

		if (action.equals("login")) {
			request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
		} else if (action.equals("register")) {
			request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
		} else {
			response.sendError(HttpServletResponse.SC_NOT_FOUND);
		}
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		String action = request.getParameter("action");

		if (action == null) {
			response.sendError(HttpServletResponse.SC_NOT_FOUND);
			return;
		}

		if (action.equals("logout")) {
			logout(request, response);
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
			} else if (action.equals("register")) {
				register(request, response);
			} else {
				response.sendError(HttpServletResponse.SC_NOT_FOUND);
			}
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

		username = username.trim();

		UserDAO userDAO = new UserDAO();
		User user = userDAO.getUserByUsername(username);

		if (user == null || !password.equals(user.getPassword())) {
			request.setAttribute("error", "Sai tên đăng nhập hoặc mật khẩu");
			request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
			return;
		}

		if (!"USER".equals(user.getRole()) && !"ADMIN".equals(user.getRole())) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		HttpSession oldSession = request.getSession(false);

		if (oldSession != null) {
			oldSession.invalidate();
		}

		user.setPassword(null);

		HttpSession session = request.getSession();
		session.setAttribute("currentUser", user);

		response.sendRedirect(request.getContextPath() + "/places?action=home");
	}

	private void register(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException, SQLException {

		String fullname = request.getParameter("fullname");
		String username = request.getParameter("username");
		String password = request.getParameter("password");
		String confirmPassword = request.getParameter("confirmPassword");

		String error = null;

		if (fullname == null || fullname.trim().isEmpty() || username == null || username.trim().isEmpty()
				|| password == null || password.isEmpty() || confirmPassword == null || confirmPassword.isEmpty()) {

			error = "Vui lòng nhập đầy đủ thông tin";

		} else if (username.trim().length() > 50 || fullname.trim().length() > 100 || password.length() > 100) {

			error = "Thông tin nhập vượt quá độ dài cho phép";

		} else if (!password.equals(confirmPassword)) {

			error = "Mật khẩu xác nhận không khớp";
		}

		if (error != null) {
			request.setAttribute("error", error);
			request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
			return;
		}

		UserDAO userDAO = new UserDAO();

		User user = new User();
		user.setFullname(fullname.trim());
		user.setUsername(username.trim());
		user.setPassword(password);
		user.setRole("USER");

		if (userDAO.insertUser(user)) {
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
