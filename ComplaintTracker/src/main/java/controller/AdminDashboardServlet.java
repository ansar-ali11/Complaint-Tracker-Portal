package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Complaint;

@WebServlet("/admin-dashboard")
public class AdminDashboardServlet extends HttpServlet{

	 protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	        try {
	            Connection conn = util.DBConnectionUtil.getConn();
	            String sql = "SELECT * FROM complaints ORDER BY created_at DESC";
	            PreparedStatement stmt = conn.prepareStatement(sql);
	            ResultSet rs = stmt.executeQuery();
	            List<Complaint> complaints = new ArrayList<>();
	            while (rs.next()) {
	                Complaint c = new Complaint();
	                c.setId(rs.getInt("id"));
	                c.setUserId(rs.getInt("user_id"));
	                c.setTitle(rs.getString("title"));
	                c.setDescription(rs.getString("description"));
	                c.setFileUrl(rs.getString("file_url"));
	                c.setStatus(rs.getString("status"));
	                c.setCreatedAt(rs.getTimestamp("created_at"));
	                complaints.add(c);
	            }
	            request.setAttribute("complaints", complaints);
	            request.getRequestDispatcher("admin-dashboard.jsp").forward(request, response);
	        } catch (Exception e) {
	            throw new ServletException(e);
	        }
	    }
}
