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
import model.bean.Place;
import model.bean.User;
import model.bo.CategoryBO;
import model.bo.PlaceBO;
import model.bo.UserBO;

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

		try {

			if (action.equals("home")) {

				showHome(request, response);

			} else if (action.equals("list")) {

				showList(request, response);

			} else if (action.equals("detail")) {

				showDetail(request, response);

			} else if (action.equals("create") || action.equals("edit") || action.equals("myplaces")) {

				User currentUser = requireUser(request, response);

				if (currentUser == null) {
					return;
				}

				if (action.equals("create")) {

					showForm(request, response, new Place());

				} else if (action.equals("edit")) {

					showEdit(request, response, currentUser);

				} else {

					showMyPlaces(request, response, currentUser);
				}

			} else {

				response.sendError(HttpServletResponse.SC_NOT_FOUND);
			}

		} catch (SecurityException e) {

			response.sendError(HttpServletResponse.SC_FORBIDDEN);

		} catch (IllegalArgumentException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST);

		} catch (SQLException e) {

			getServletContext().log("Lỗi truy xuất địa điểm", e);

			response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
		}
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		String action = request.getParameter("action");

		if (!"create".equals(action) && !"update".equals(action) && !"delete".equals(action)) {

			response.sendError(HttpServletResponse.SC_NOT_FOUND);
			return;
		}

		User currentUser = requireUser(request, response);

		if (currentUser == null) {
			return;
		}

		try {

			if (action.equals("create")) {

				savePlace(request, response, currentUser, false);

			} else if (action.equals("update")) {

				savePlace(request, response, currentUser, true);

			} else {

				deletePlace(request, response, currentUser);
			}

		} catch (SecurityException e) {

			response.sendError(HttpServletResponse.SC_FORBIDDEN);

		} catch (IllegalArgumentException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST);

		} catch (SQLException e) {

			getServletContext().log("Lỗi xử lý địa điểm", e);

			response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
		}
	}

	private void showHome(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException, SQLException {

		PlaceBO placeBO = new PlaceBO();
		CategoryBO categoryBO = new CategoryBO();

		request.setAttribute("places", placeBO.getAllPlaces());

		request.setAttribute("categories", categoryBO.getAllCategories());

		request.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(request, response);
	}

	private void showList(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException, SQLException {

		String keyword = getInput(request, "keyword");
		String category = getInput(request, "categoryId");

		Integer categoryId = null;

		if (!category.isEmpty()) {

			categoryId = Integer.parseInt(category);

			if (categoryId <= 0) {
				response.sendError(HttpServletResponse.SC_BAD_REQUEST);
				return;
			}
		}

		PlaceBO placeBO = new PlaceBO();
		CategoryBO categoryBO = new CategoryBO();

		List<Place> places;

		if (keyword.isEmpty() && categoryId == null) {

			places = placeBO.getAllPlaces();

		} else {

			places = placeBO.searchPlaces(keyword, categoryId);
		}

		request.setAttribute("places", places);

		request.setAttribute("categories", categoryBO.getAllCategories());

		request.setAttribute("keyword", keyword);
		request.setAttribute("categoryId", categoryId);

		request.getRequestDispatcher("/WEB-INF/views/places.jsp").forward(request, response);
	}

	private void showDetail(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException, SQLException {

		int id = getId(request);

		PlaceBO placeBO = new PlaceBO();
		CategoryBO categoryBO = new CategoryBO();
		UserBO userBO = new UserBO();

		Place place = placeBO.getPlaceById(id);

		if (place == null) {
			response.sendError(HttpServletResponse.SC_NOT_FOUND);
			return;
		}

		User author = userBO.getUserById(place.getUserId());

		if (author != null) {
			request.setAttribute("authorName", author.getFullname());
		}

		request.setAttribute("place", place);

		request.setAttribute("categories", categoryBO.getAllCategories());

		request.getRequestDispatcher("/WEB-INF/views/detail.jsp").forward(request, response);
	}

	private void showForm(HttpServletRequest request, HttpServletResponse response, Place place)
			throws ServletException, IOException, SQLException {

		CategoryBO categoryBO = new CategoryBO();

		request.setAttribute("place", place);

		request.setAttribute("categories", categoryBO.getAllCategories());

		request.getRequestDispatcher("/WEB-INF/views/place-form.jsp").forward(request, response);
	}

	private void showEdit(HttpServletRequest request, HttpServletResponse response, User currentUser)
			throws ServletException, IOException, SQLException {

		int id = getId(request);

		PlaceBO placeBO = new PlaceBO();

		Place place = placeBO.getPlaceById(id);

		if (place == null) {
			response.sendError(HttpServletResponse.SC_NOT_FOUND);
			return;
		}

		if (!placeBO.canManage(currentUser, place)) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		showForm(request, response, place);
	}

	private void savePlace(HttpServletRequest request, HttpServletResponse response, User currentUser, boolean isUpdate)
			throws ServletException, IOException, SQLException {

		PlaceBO placeBO = new PlaceBO();

		Place place;

		if (isUpdate) {

			int id = getId(request);

			place = placeBO.getPlaceById(id);

			if (place == null) {
				response.sendError(HttpServletResponse.SC_NOT_FOUND);
				return;
			}

			if (!placeBO.canManage(currentUser, place)) {
				response.sendError(HttpServletResponse.SC_FORBIDDEN);
				return;
			}

		} else {

			place = new Place();
		}

		place.setName(getInput(request, "name"));
		place.setProvince(getInput(request, "province"));
		place.setAddress(getInput(request, "address"));
		place.setDescription(getInput(request, "description"));
		place.setImageUrl(getInput(request, "imageUrl"));

		int categoryId;

		try {

			categoryId = Integer.parseInt(getInput(request, "categoryId"));

		} catch (NumberFormatException e) {

			categoryId = 0;
		}

		place.setCategoryId(categoryId);

		String error = placeBO.validatePlace(place);

		if (error != null) {

			request.setAttribute("error", error);

			showForm(request, response, place);
			return;
		}

		boolean result;

		if (isUpdate) {

			result = placeBO.updatePlace(place, currentUser);

		} else {

			result = placeBO.insertPlace(place, currentUser);
		}

		if (!result) {

			if (isUpdate) {

				error = "Cập nhật địa điểm thất bại";

			} else {

				error = "Thêm địa điểm thất bại";
			}

			request.setAttribute("error", error);

			showForm(request, response, place);
			return;
		}

		if (isUpdate) {

			request.getSession().setAttribute("success", "Cập nhật địa điểm thành công");

		} else {

			request.getSession().setAttribute("success", "Thêm địa điểm thành công");
		}

		redirectAfterSave(request, response, currentUser);
	}

	private void deletePlace(HttpServletRequest request, HttpServletResponse response, User currentUser)
			throws IOException, SQLException {

		int id = getId(request);

		PlaceBO placeBO = new PlaceBO();

		Place place = placeBO.getPlaceById(id);

		if (place == null) {
			response.sendError(HttpServletResponse.SC_NOT_FOUND);
			return;
		}

		if (!placeBO.canManage(currentUser, place)) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		if (!placeBO.deletePlace(id, currentUser)) {

			response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
			return;
		}

		request.getSession().setAttribute("success", "Xóa địa điểm thành công");

		redirectAfterSave(request, response, currentUser);
	}

	private void showMyPlaces(HttpServletRequest request, HttpServletResponse response, User currentUser)
			throws ServletException, IOException, SQLException {

		PlaceBO placeBO = new PlaceBO();
		CategoryBO categoryBO = new CategoryBO();

		request.setAttribute("places", placeBO.getPlacesByUserId(currentUser.getId()));

		request.setAttribute("categories", categoryBO.getAllCategories());

		request.getRequestDispatcher("/WEB-INF/views/my-places.jsp").forward(request, response);
	}

	private User requireUser(HttpServletRequest request, HttpServletResponse response) throws IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("currentUser") == null) {

			response.sendRedirect(request.getContextPath() + "/auth?action=login");

			return null;
		}

		User currentUser = (User) session.getAttribute("currentUser");

		if (!"USER".equals(currentUser.getRole()) && !"ADMIN".equals(currentUser.getRole())) {

			response.sendError(HttpServletResponse.SC_FORBIDDEN);

			return null;
		}

		return currentUser;
	}

	private String getInput(HttpServletRequest request, String name) {

		String value = request.getParameter(name);

		if (value == null) {
			return "";
		}

		return value.trim();
	}

	private int getId(HttpServletRequest request) {

		int id = Integer.parseInt(getInput(request, "id"));

		if (id <= 0) {
			throw new NumberFormatException();
		}

		return id;
	}

	private void redirectAfterSave(HttpServletRequest request, HttpServletResponse response, User currentUser)
			throws IOException {

		if ("ADMIN".equals(currentUser.getRole())) {

			response.sendRedirect(request.getContextPath() + "/admin");

		} else {

			response.sendRedirect(request.getContextPath() + "/places?action=myplaces");
		}
	}
}
