package model.bo;

import java.sql.SQLException;
import java.util.List;

import model.bean.User;
import model.dao.UserDAO;

public class UserBO {

	private UserDAO userDAO = new UserDAO();

	public User login(String username, String password) throws SQLException {

		if (username == null || username.trim().isEmpty() || password == null || password.isEmpty()) {
			return null;
		}

		User user = userDAO.getUserByUsername(username.trim());

		if (user == null || !password.equals(user.getPassword())) {
			return null;
		}

		if (!"USER".equals(user.getRole()) && !"ADMIN".equals(user.getRole())) {
			return null;
		}

		user.setPassword(null);

		return user;
	}

	public String validateRegistration(User user, String confirmPassword) {

		if (user == null || user.getFullname() == null || user.getFullname().trim().isEmpty()
				|| user.getUsername() == null || user.getUsername().trim().isEmpty() || user.getPassword() == null
				|| user.getPassword().isEmpty() || confirmPassword == null || confirmPassword.isEmpty()) {

			return "Vui lòng nhập đầy đủ thông tin";
		}

		if (user.getUsername().trim().length() > 50 || user.getFullname().trim().length() > 100
				|| user.getPassword().length() > 100) {

			return "Thông tin nhập vượt quá độ dài cho phép";
		}

		if (!user.getPassword().equals(confirmPassword)) {
			return "Mật khẩu xác nhận không khớp";
		}

		return null;
	}

	public boolean register(User user) throws SQLException {

		if (user == null) {
			throw new IllegalArgumentException();
		}

		String error = validateRegistration(user, user.getPassword());

		if (error != null) {
			throw new IllegalArgumentException(error);
		}

		user.setUsername(user.getUsername().trim());
		user.setFullname(user.getFullname().trim());
		user.setRole("USER");

		return userDAO.insertUser(user);
	}

	public List<User> getAllUsers() throws SQLException {

		List<User> users = userDAO.getAllUsers();

		for (User user : users) {
			user.setPassword(null);
		}

		return users;
	}

	public User getUserById(int id) throws SQLException {

		User user = userDAO.getUserById(id);

		if (user != null) {
			user.setPassword(null);
		}

		return user;
	}
}
