package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp; // ✅ import for Timestamp
import java.util.ArrayList;
import java.util.List;

import com.entity.User;

public class UserDAO {

    private Connection conn;

    public UserDAO(Connection conn) {
        this.conn = conn;
    }

    // Register new user
    public boolean register(User u) {
        boolean f = false;
        try {

            String sql = "INSERT INTO users(name, email, password, qualification, role, resume_path, profile_picture,skills, status, created_at, industry, jobs_posted) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, u.getName());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getPassword());
            ps.setString(4, u.getQualification());
            ps.setString(5, u.getRole());
            ps.setString(6, u.getResumePath());
            ps.setString(7, u.getProfilePicture());
            ps.setString(8, u.getSkills());
            ps.setString(9, u.getStatus());
            ps.setTimestamp(10, u.getCreatedAt());
            ps.setString(11, u.getIndustry());
            ps.setInt(12, u.getJobsPosted());
            int i = ps.executeUpdate();
            if (i == 1) {
				f = true;
			}
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }


 // Login user
    public User login(String email, String password) throws SQLException {
        User u = null;
        String sql = "SELECT * FROM users WHERE email = ? AND password = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, email);
        ps.setString(2, password);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            u = mapResultSetToUser(rs);
        }
        return u;
    }

    // Get user by ID
    public User getUserById(int userId) {
        User u = null;
        try {
            String sql = "SELECT * FROM users WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                u = mapResultSetToUser(rs);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return u;
    }

    // Helper method to map ResultSet to User
    private User mapResultSetToUser(ResultSet rs) throws SQLException {
        User u = new User();
        u.setId(rs.getInt("id"));
        u.setName(rs.getString("name"));
        u.setEmail(rs.getString("email"));
        u.setPassword(rs.getString("password"));
        u.setQualification(rs.getString("qualification"));
        u.setRole(rs.getString("role"));
        u.setResumePath(rs.getString("resume_path"));
        u.setProfilePicture(rs.getString("profile_picture"));
//        u.setLocation(rs.getString("location"));
        u.setSkills(rs.getString("skills"));
        u.setStatus(rs.getString("status"));

        Timestamp joined = rs.getTimestamp("created_at"); // ✅ use getTimestamp
        if (joined != null) {
        u.setJoined(joined);
        }

        u.setIndustry(rs.getString("industry"));
        u.setJobsPosted(rs.getInt("jobs_posted"));

        return u;
    }

    // Update user profile
    public boolean updateUserProfile(User u) {
        boolean f = false;
        try {
            String sql = "UPDATE users SET name = ?, email = ?, qualification = ?, profile_picture = ? WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, u.getName());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getQualification());
            ps.setString(4, u.getProfilePicture());
            ps.setInt(5, u.getId());
            f = ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    // Check if email exists
    public boolean isEmailExists(String email, int excludeUserId) {
        try {
            String sql = "SELECT COUNT(*) FROM users WHERE email = ? AND id != ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setInt(2, excludeUserId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
				return rs.getInt(1) > 0;
			}
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Update resume path
    public boolean updateResumePath(int userId, String resumePath) {
        boolean f = false;
        try {
            String sql = "UPDATE users SET resume_path = ? WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, resumePath);
            ps.setInt(2, userId);
            f = ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    // Get all users by role
    public List<User> getAllUsersByRole(String role) throws SQLException {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM users WHERE role = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, role);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            list.add(mapResultSetToUser(rs));
        }
        return list;
    }

    // Stats
    public int getTotalUsers(String role) throws SQLException {
        String sql = "SELECT COUNT(*) FROM users WHERE role=?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, role);
        ResultSet rs = ps.executeQuery();
        return rs.next() ? rs.getInt(1) : 0;
    }

    public int getTotalUsers() throws SQLException {
        String sql = "SELECT COUNT(*) FROM users";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        return rs.next() ? rs.getInt(1) : 0;
    }

    public int getActiveUsers(String role) throws SQLException {
        String sql = "SELECT COUNT(*) FROM users WHERE role=? AND status='Active'";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, role);
        ResultSet rs = ps.executeQuery();
        return rs.next() ? rs.getInt(1) : 0;
    }

    public int getPendingUsers(String role) throws SQLException {
        String sql = "SELECT COUNT(*) FROM users WHERE role=? AND status='Pending'";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, role);
        ResultSet rs = ps.executeQuery();
        return rs.next() ? rs.getInt(1) : 0;
    }

    public int getBlockedUsers(String role) throws SQLException {
        String sql = "SELECT COUNT(*) FROM users WHERE role=? AND status='Blocked'";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, role);
        ResultSet rs = ps.executeQuery();
        return rs.next() ? rs.getInt(1) : 0;
    }

    // Filters


    public List<String> getAllSkills() throws SQLException {
        List<String> list = new ArrayList<>();
        String sql = "SELECT DISTINCT skills FROM users WHERE skills IS NOT NULL";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
			list.add(rs.getString("skills"));
		}
        return list;
    }
}
