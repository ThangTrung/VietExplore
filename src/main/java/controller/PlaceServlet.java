package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/places")
public class PlaceServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String action = request.getParameter("action");

		if (action == null) {
			action = "list";
		}

		if (action.equals("home")) {
			request.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(request, response);
		} else if (action.equals("list")) {
			request.getRequestDispatcher("/WEB-INF/views/places.jsp").forward(request, response);
		} else if (action.equals("detail")) {
			request.getRequestDispatcher("/WEB-INF/views/detail.jsp").forward(request, response);
		} else if (action.equals("create")) {
			request.getRequestDispatcher("/WEB-INF/views/place-form.jsp").forward(request, response);
		} else if (action.equals("edit")) {
			request.getRequestDispatcher("/WEB-INF/views/place-form.jsp").forward(request, response);
		} else if (action.equals("myplaces")) {
			request.getRequestDispatcher("/WEB-INF/views/my-places.jsp").forward(request, response);
		} else {
			response.sendError(HttpServletResponse.SC_NOT_FOUND);
		}
	}
}