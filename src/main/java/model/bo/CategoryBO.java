package model.bo;

import java.sql.SQLException;
import java.util.List;

import model.bean.Category;
import model.dao.CategoryDAO;

public class CategoryBO {

	private CategoryDAO categoryDAO = new CategoryDAO();

	public List<Category> getAllCategories() throws SQLException {

		return categoryDAO.getAllCategories();
	}
}
