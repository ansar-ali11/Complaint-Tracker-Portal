package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Complaint;
import util.DBConnectionUtil;

public class ComplaintDAO {

    public boolean submitComplaint(Complaint complaint) throws Exception {
        Connection conn = DBConnectionUtil.getConn();
        String sql = "INSERT INTO complaints(user_id, title, description, file_url, status, created_at) VALUES (?, ?, ?, ?, ?, NOW())";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setInt(1, complaint.getUserId());
        stmt.setString(2, complaint.getTitle());
        stmt.setString(3, complaint.getDescription());
        stmt.setString(4, complaint.getFileUrl());
        stmt.setString(5, complaint.getStatus());
        return stmt.executeUpdate() > 0;
    }

    public List<Complaint> getComplaintsByUserId(int userId) throws Exception {
        Connection conn = DBConnectionUtil.getConn();
        String sql = "SELECT * FROM complaints WHERE user_id = ? ORDER BY created_at DESC";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setInt(1, userId);
        ResultSet rs = stmt.executeQuery();
        List<Complaint> list = new ArrayList<>();
        while (rs.next()) {
            Complaint c = new Complaint();
            c.setId(rs.getInt("id"));
            c.setTitle(rs.getString("title"));
            c.setDescription(rs.getString("description"));
            c.setFileUrl(rs.getString("file_url"));
            c.setStatus(rs.getString("status"));
            c.setCreatedAt(rs.getTimestamp("created_at"));
            list.add(c);
        }
        return list;
    }

    // ✅ Add this method for admin to update complaint status
    public static void updateStatus(int complaintId, String status) throws Exception {
        Connection conn = DBConnectionUtil.getConn();
        String sql = "UPDATE complaints SET status=? WHERE id=?";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setString(1, status);
        stmt.setInt(2, complaintId);
        stmt.executeUpdate();
    }
    
    public static Complaint getComplaintById(int id) throws Exception {
        Connection conn = DBConnectionUtil.getConn();
        String sql = "SELECT * FROM complaints WHERE id=?";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setInt(1, id);
        ResultSet rs = stmt.executeQuery();

        if (rs.next()) {
            Complaint c = new Complaint();
            c.setId(rs.getInt("id"));
            c.setUserId(rs.getInt("user_id"));
            c.setTitle(rs.getString("title"));
            c.setDescription(rs.getString("description"));
            c.setFileUrl(rs.getString("file_url"));
            c.setStatus(rs.getString("status"));
            c.setCreatedAt(rs.getTimestamp("created_at"));
            return c;
        }

        return null;
    }

}
