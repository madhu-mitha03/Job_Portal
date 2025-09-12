package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.entity.Application;

public class ApplicationDAO {

    private Connection conn;

    public ApplicationDAO(Connection conn) {
        this.conn = conn;
    }

    // ================== Fetch All Applications ==================
    public List<Application> getAllApplications() {
        List<Application> list = new ArrayList<>();
        String sql = "SELECT * FROM applications ORDER BY applied_date DESC";

        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Application app = new Application();
                app.setId(rs.getInt("id"));
                app.setJobTitle(rs.getString("job_title"));
                app.setApplicantName(rs.getString("applicant_name"));
                app.setEmail(rs.getString("email"));
                app.setResumeFile(rs.getString("resume_file"));
                app.setStatus(rs.getString("status"));
                app.setAppliedDate(rs.getTimestamp("applied_date"));
                list.add(app);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // ================== Fetch Application By ID ==================
    public Application getApplicationById(int id) {
        Application app = null;
        String sql = "SELECT * FROM applications WHERE id=?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    app = new Application();
                    app.setId(rs.getInt("id"));
                    app.setJobTitle(rs.getString("job_title"));
                    app.setApplicantName(rs.getString("applicant_name"));
                    app.setEmail(rs.getString("email"));
                    app.setResumeFile(rs.getString("resume_file"));
                    app.setStatus(rs.getString("status"));
                    app.setAppliedDate(rs.getTimestamp("applied_date"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return app;
    }

    // ================== Save New Application ==================
    public boolean addApplication(Application app) {
        boolean f = false;
        String sql = "INSERT INTO applications(job_title, applicant_name, email, resume_file, status, applied_date) VALUES(?,?,?,?,?,NOW())";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, app.getJobTitle());
            ps.setString(2, app.getApplicantName());
            ps.setString(3, app.getEmail());
            ps.setString(4, app.getResumeFile());
            ps.setString(5, app.getStatus());

            int i = ps.executeUpdate();
            if (i == 1) {
                f = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    // ================== Update Status (Approve/Reject) ==================
    public boolean updateStatus(int id, String status) {
        boolean f = false;
        String sql = "UPDATE applications SET status=? WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            int i = ps.executeUpdate();
            if (i == 1) {
                f = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    // ================== Delete Application ==================
    public boolean deleteApplication(int id) {
        boolean f = false;
        String sql = "DELETE FROM applications WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            int i = ps.executeUpdate();
            if (i == 1) {
                f = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    // ================== Get Total Applications ==================
    public int getTotalApplications() {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM applications";
        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }

    // ================== Get Applications Count By Status ==================
    public int getApplicationCountByStatus(String status) {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM applications WHERE status=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    count = rs.getInt(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }
}
