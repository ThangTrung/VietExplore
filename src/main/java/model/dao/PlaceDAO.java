package model.dao;

import java.sql.*;

import java.util.*;
import model.bean.*;
import util.*;
public class PlaceDAO {
	public List<Place> getAllPlaces() throws SQLException{
		List<Place> result = new ArrayList<>();
		try(Connection conn = DBConnection.getConnection();
			PreparedStatement pstm = conn.prepareStatement("SELECT * FROM places");	
			ResultSet rs = pstm.executeQuery()) {
			
			while(rs.next()) {
				Place place = new Place();
				place.setId(rs.getInt("id"));
				place.setUserId(rs.getInt("user_id"));
				place.setCategoryId(rs.getInt("category_id"));
				place.setName(rs.getString("name"));
				place.setProvince(rs.getString("province"));
				place.setAddress(rs.getString("address"));
				place.setDescription(rs.getString("description"));
				place.setImageUrl(rs.getString("image_url"));
				place.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
				
				result.add(place);
			}
			
		}
		return result;
	}
	
	public Place getPlaceById(int id) throws SQLException{
		Place result = null;
		try(Connection conn = DBConnection.getConnection();
			PreparedStatement pstm = conn.prepareStatement("SELECT * FROM places WHERE id = ?");	
			) {
			
			pstm.setInt(1, id);	
			
			try(ResultSet rs = pstm.executeQuery()) {
				if (rs.next()) {
					result = new Place();
					
					result.setId(rs.getInt("id"));
					result.setUserId(rs.getInt("user_id"));
					result.setCategoryId(rs.getInt("category_id"));
					result.setName(rs.getString("name"));
					result.setProvince(rs.getString("province"));
					result.setAddress(rs.getString("address"));
					result.setDescription(rs.getString("description"));
					result.setImageUrl(rs.getString("image_url"));
					result.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
				}
				
			}
		}
		return result;
	}
	
	public boolean insertPlace(Place place) throws SQLException{
		String sql = "INSERT INTO places "
				+ "(user_id, category_id, "
				+ "name, province, address, "
				+ "description, image_url) "
				+ "VALUES (?, ?, ?, ?, ?, ?, ?)";
		
		try(Connection conn = DBConnection.getConnection();
			PreparedStatement pstm = conn.prepareStatement(sql)) {
			
			pstm.setInt(1, place.getUserId());
			pstm.setInt(2, place.getCategoryId());
			pstm.setString(3, place.getName());
			pstm.setString(4, place.getProvince());
			pstm.setString(5, place.getAddress());
			pstm.setString(6, place.getDescription());
			String img = place.getImageUrl();
			if (img == null || img.trim().isEmpty()) {
			    pstm.setNull(7, java.sql.Types.VARCHAR);
			} else {
			    pstm.setString(7, img.trim());
			}
			
			return pstm.executeUpdate() > 0;
		}

	}
	
	public List<Place> searchPlaces(String keyword, Integer categoryId) throws SQLException {
	    List<Place> result = new ArrayList<>();

	    StringBuilder sql = new StringBuilder("SELECT * FROM places WHERE 1=1");
	    List<Object> params = new ArrayList<>();

	    if (keyword != null && !keyword.trim().isEmpty()) {
	        sql.append(" AND (name LIKE ? OR province LIKE ? OR address LIKE ? OR description LIKE ?)");
	        String like = "%" + keyword.trim() + "%";
	        params.add(like);
	        params.add(like);
	        params.add(like);
	        params.add(like);
	    }

	    if (categoryId != null) {
	        sql.append(" AND category_id = ?");
	        params.add(categoryId);
	    }

	    sql.append(" ORDER BY created_at DESC");

	    try (Connection conn = DBConnection.getConnection();
	         PreparedStatement pstm = conn.prepareStatement(sql.toString())) {

	        for (int i = 0; i < params.size(); i++) {
	            pstm.setObject(i + 1, params.get(i));
	        }

	        try (ResultSet rs = pstm.executeQuery()) {
	            while (rs.next()) {
	                Place place = new Place();
	                place.setId(rs.getInt("id"));
	                place.setUserId(rs.getInt("user_id"));
	                place.setCategoryId(rs.getInt("category_id"));
	                place.setName(rs.getString("name"));
	                place.setProvince(rs.getString("province"));
	                place.setAddress(rs.getString("address"));
	                place.setDescription(rs.getString("description"));
	                place.setImageUrl(rs.getString("image_url"));
	                place.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
	                result.add(place);
	            }
	        }
	    }

	    return result;
	}
	
	public List<Place> getPlacesByUserId(int userId) throws SQLException{
		List<Place> result = new ArrayList<>();
		try(Connection conn = DBConnection.getConnection();
			PreparedStatement pstm = conn.prepareStatement("SELECT * FROM places WHERE user_id = ?"))	
			{
				pstm.setInt(1, userId);
				try(ResultSet rs = pstm.executeQuery()) {
					while(rs.next()) {
						Place place = new Place();
						place.setId(rs.getInt("id"));
						place.setUserId(rs.getInt("user_id"));
						place.setCategoryId(rs.getInt("category_id"));
						place.setName(rs.getString("name"));
						place.setProvince(rs.getString("province"));
						place.setAddress(rs.getString("address"));
						place.setDescription(rs.getString("description"));
						place.setImageUrl(rs.getString("image_url"));
						place.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
						
						result.add(place);
					}
				}
			
			
			
		}
		return result;
	}
	
	public boolean updatePlace(Place place) throws SQLException {
		String sql = "UPDATE places "
				+ "SET user_id = ?, category_id = ?, "
				+ "name = ?, province = ?, address = ?, "
				+ "description = ?, image_url = ? "
				+ "WHERE id = ?";
		try(Connection conn = DBConnection.getConnection();
			PreparedStatement pstm = conn.prepareStatement(sql)) {
			pstm.setInt(1, place.getUserId());
			pstm.setInt(2, place.getCategoryId());
			pstm.setString(3, place.getName());
			pstm.setString(4, place.getProvince());
			pstm.setString(5, place.getAddress());
			pstm.setString(6, place.getDescription());
			String img = place.getImageUrl();
			if (img == null || img.trim().isEmpty()) {
			    pstm.setNull(7, java.sql.Types.VARCHAR);
			} else {
			    pstm.setString(7, img.trim());
			}
			pstm.setInt(8, place.getId());
			return pstm.executeUpdate() > 0;
		}
	}
	
	public boolean deletePlace(int id) throws SQLException {
		try(Connection conn = DBConnection.getConnection();
			PreparedStatement pstm = conn.prepareStatement("DELETE FROM places WHERE id = ?")) {
			
			pstm.setInt(1, id);
			return pstm.executeUpdate() > 0;
			
		}
	}
}
