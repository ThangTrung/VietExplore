package model.bo;

import java.sql.SQLException;
import java.util.List;

import model.bean.Category;
import model.bean.Place;
import model.bean.User;
import model.dao.PlaceDAO;

public class PlaceBO {

	private PlaceDAO placeDAO = new PlaceDAO();
	private CategoryBO categoryBO = new CategoryBO();

	public List<Place> getAllPlaces() throws SQLException {

		return placeDAO.getAllPlaces();
	}

	public Place getPlaceById(int id) throws SQLException {

		return placeDAO.getPlaceById(id);
	}

	public List<Place> searchPlaces(String keyword, Integer categoryId) throws SQLException {

		return placeDAO.searchPlaces(keyword, categoryId);
	}

	public List<Place> getPlacesByUserId(int userId) throws SQLException {

		return placeDAO.getPlacesByUserId(userId);
	}

	public boolean canManage(User actor, Place place) {

		if (actor == null || place == null) {
			return false;
		}

		if ("ADMIN".equals(actor.getRole())) {
			return true;
		}

		return "USER".equals(actor.getRole()) && actor.getId() == place.getUserId();
	}

	public String validatePlace(Place place) throws SQLException {

		if (place == null || place.getName() == null || place.getName().trim().isEmpty() || place.getProvince() == null
				|| place.getProvince().trim().isEmpty() || place.getAddress() == null
				|| place.getAddress().trim().isEmpty() || place.getDescription() == null
				|| place.getDescription().trim().isEmpty()) {

			return "Vui lòng nhập đầy đủ thông tin";
		}

		if (place.getName().length() > 200 || place.getProvince().length() > 100 || place.getAddress().length() > 255
				|| (place.getImageUrl() != null && place.getImageUrl().length() > 500)) {

			return "Thông tin nhập vượt quá độ dài cho phép";
		}

		List<Category> categories = categoryBO.getAllCategories();

		for (Category category : categories) {

			if (category.getId() == place.getCategoryId()) {
				return null;
			}
		}

		return "Danh mục không hợp lệ";
	}

	public boolean insertPlace(Place place, User actor) throws SQLException {

		if (actor == null || (!"USER".equals(actor.getRole()) && !"ADMIN".equals(actor.getRole()))) {

			throw new SecurityException();
		}

		String error = validatePlace(place);

		if (error != null) {
			throw new IllegalArgumentException(error);
		}

		place.setUserId(actor.getId());

		return placeDAO.insertPlace(place);
	}

	public boolean updatePlace(Place place, User actor) throws SQLException {

		if (place == null) {
			throw new IllegalArgumentException();
		}

		Place oldPlace = placeDAO.getPlaceById(place.getId());

		if (oldPlace == null) {
			return false;
		}

		if (!canManage(actor, oldPlace)) {
			throw new SecurityException();
		}

		String error = validatePlace(place);

		if (error != null) {
			throw new IllegalArgumentException(error);
		}

		place.setUserId(oldPlace.getUserId());

		return placeDAO.updatePlace(place);
	}

	public boolean deletePlace(int id, User actor) throws SQLException {

		Place place = placeDAO.getPlaceById(id);

		if (place == null) {
			return false;
		}

		if (!canManage(actor, place)) {
			throw new SecurityException();
		}

		return placeDAO.deletePlace(id);
	}
}
