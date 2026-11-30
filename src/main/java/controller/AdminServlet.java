
package controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Place;
import model.PlaceDAO;
import model.UserDAO;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("currentUser") == null) {

			response.sendRedirect(request.getContextPath() + "/auth?action=login");
			return;
		}

		User currentUser = (User) session.getAttribute("currentUser");

		if (!"ADMIN".equals(currentUser.getRole())) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		String action = request.getParameter("action");

		if (action == null) {
			action = "places";
		}

		try {
			if (action.equals("places")) {
				showPlaces(request, response);

			} else if (action.equals("users")) {
				showUsers(request, response);

			} else {
				response.sendError(HttpServletResponse.SC_NOT_FOUND);
			}

		} catch (SQLException e) {
			getServletContext().log("Lỗi truy xuất dữ liệu quản trị", e);
			response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
		}
	}

	private void showPlaces(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException, SQLException {

		PlaceDAO placeDAO = new PlaceDAO();

		List<Place> places = placeDAO.getAllPlaces();

		request.setAttribute("places", places);

		request.getRequestDispatcher("/WEB-INF/views/admin-places.jsp").forward(request, response);
	}

	private void showUsers(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException, SQLException {

		UserDAO userDAO = new UserDAO();

		List<User> users = userDAO.getAllUsers();

		for (User user : users) {
			user.setPassword(null);
		}

		request.setAttribute("users", users);

		request.getRequestDispatcher("/WEB-INF/views/admin-users.jsp").forward(request, response);
	}
}
