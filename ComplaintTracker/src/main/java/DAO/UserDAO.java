package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import model.User;
import util.DBConnectionUtil;

public class UserDAO {

	 public static boolean registerUser(User user) throws Exception {
	        Connection conn = DBConnectionUtil.getConn();
	        String sql = "INSERT INTO users(name, email, password, role) VALUES (?, ?, ?, ?)";
	        PreparedStatement stmt = conn.prepareStatement(sql);
	        stmt.setString(1, user.getName());
	        stmt.setString(2, user.getEmail());
	        stmt.setString(3, user.getPassword());
	        stmt.setString(4, user.getRole());
	        return stmt.executeUpdate() > 0;
	    }
	 
	 public static User login(String email, String password) throws Exception {
	        Connection conn = DBConnectionUtil.getConn();
	        String sql = "SELECT * FROM users WHERE email=? AND password=?";
	        PreparedStatement stmt = conn.prepareStatement(sql);
	        stmt.setString(1, email);
	        stmt.setString(2, password);
	        ResultSet rs = stmt.executeQuery();
	        if (rs.next()) {
	            User user = new User();
	            user.setId(rs.getInt("id"));
	            user.setName(rs.getString("name"));
	            user.setEmail(rs.getString("email"));
	            user.setRole(rs.getString("role"));
	            return user;
	        }
	        return null;
	    }
	 
	 public static User getUserByEmail(String email) throws SQLException {
		    String sql = "SELECT id, name, email, role FROM users WHERE email = ?";
		    
		    try (Connection conn = DBConnectionUtil.getConn();
		         PreparedStatement stmt = conn.prepareStatement(sql)) {
		        
		        stmt.setString(1, email);
		        ResultSet rs = stmt.executeQuery();
		        
		        if (rs.next()) {
		            User user = new User();
		            user.setId(rs.getInt("id"));
		            user.setName(rs.getString("name"));
		            user.setEmail(rs.getString("email"));
		            user.setRole(rs.getString("role"));
		            return user;
		        }
		        return null;
		    }
		}

	 public static boolean emailExists(String email) throws SQLException {
	        String sql = "SELECT 1 FROM users WHERE email = ?";
	        
	        try (Connection conn = DBConnectionUtil.getConn();
	             PreparedStatement stmt = conn.prepareStatement(sql)) {
	            
	            stmt.setString(1, email);
	            try (ResultSet rs = stmt.executeQuery()) {
	                return rs.next(); // Returns true if email exists
	            }
	        }
	    }

		
}
