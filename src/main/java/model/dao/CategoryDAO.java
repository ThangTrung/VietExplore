package model.dao;

import java.sql.*;

import java.util.*;

import model.bean.Category;
import util.DBConnection;

public class CategoryDAO {
	public List<Category> getAllCategories() throws SQLException{
		List<Category> result = new ArrayList<>();
		try(Connection conn = DBConnection.getConnection();
			PreparedStatement pstm = conn.prepareStatement("SELECT * FROM categories");	
			ResultSet rs = pstm.executeQuery()) {
			
			while(rs.next()) {
				Category category = new Category();
				category.setId(rs.getInt("id"));
				category.setName(rs.getString("name"));
	
				result.add(category);
			}
			
		}
		return result;
	}
}
