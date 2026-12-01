package model.dao;

import java.sql.*;
import java.util.*;

import model.bean.*;
import util.DBConnection;

public class UserDAO {
	public List<User> getAllUsers() throws SQLException{
		List<User> result = new ArrayList<>();
		try(Connection conn = DBConnection.getConnection();
			PreparedStatement pstm = conn.prepareStatement("SELECT * FROM users");	
			ResultSet rs = pstm.executeQuery()) {
			
			while(rs.next()) {
				User user = new User();
				user.setId(rs.getInt("id"));
				user.setUsername(rs.getString("username"));
				user.setRole(rs.getString("role"));
				user.setFullname(rs.getString("fullname"));
				
				result.add(user);
			}
			
		}
		return result;
	}
	
	public User getUserById(int id) throws SQLException{
		User result = null;
		try(Connection conn = DBConnection.getConnection();
			PreparedStatement pstm = conn.prepareStatement("SELECT * FROM users WHERE id = ?");	
			) {
			
			pstm.setInt(1, id);	
			
			try(ResultSet rs = pstm.executeQuery()) {
				if (rs.next()) {
					result = new User();
					
					result.setId(rs.getInt("id"));
					result.setUsername(rs.getString("username"));
					result.setRole(rs.getString("role"));
					result.setFullname(rs.getString("fullname"));
				}
				
			}
		}
		return result;
	}
	
	public User getUserByUsername(String username) throws SQLException{
		User result = null;
		try(Connection conn = DBConnection.getConnection();
			PreparedStatement pstm = conn.prepareStatement("SELECT * FROM users WHERE username = ?");	
			) {
			
			pstm.setString(1, username);	
			
			try(ResultSet rs = pstm.executeQuery()) {
				if (rs.next()) {
					result = new User();
					
					result.setId(rs.getInt("id"));
					result.setUsername(rs.getString("username"));
					result.setPassword(rs.getString("password"));
					result.setRole(rs.getString("role"));
					result.setFullname(rs.getString("fullname"));
				}
				
			}
		}
		return result;
	}
	
	public boolean insertUser(User user) throws SQLException{
		String sql = "INSERT INTO users (username, password, role, fullname) VALUES (?, ?, ?, ?)";
		try(Connection conn = DBConnection.getConnection();
			PreparedStatement pstm = conn.prepareStatement(sql)) {
			pstm.setString(1, user.getUsername());
			pstm.setString(2, user.getPassword());
			pstm.setString(3, user.getRole());
			pstm.setString(4, user.getFullname());
			
			return pstm.executeUpdate() > 0;
			
		} catch (SQLIntegrityConstraintViolationException e) {
	       //username da ton tai 
	        return false;
	    }
	}
}
