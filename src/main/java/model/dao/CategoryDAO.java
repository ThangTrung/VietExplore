package main.java.model.dao;

import java.sql.*;
import java.util.*;

import main.java.model.bean.Category;
import main.java.util.DBConnection;

public class CategoryDAO {
	public List<Category> getAllUsers() throws SQLException{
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
