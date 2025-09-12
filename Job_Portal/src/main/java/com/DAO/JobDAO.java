package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.entity.Jobs;

public class JobDAO {

    private final Connection conn;

    public JobDAO(Connection conn) {
        this.conn = conn;
    }

    // Add Job
    public boolean addJob(Jobs j) {
        boolean f = false;
        try {
            if (conn == null) {
                System.out.println("DEBUG: Database connection is null");
                return false;
            }

            String sql = "INSERT INTO jobs (employer_id, title,  description, category,  status, location,  pdate) "
                       + "VALUES (?,?,?,?,?,?,NOW())";

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, j.getEmployerId());
            ps.setString(2, j.getTitle());
//            ps.setString(3, j.getCompany());
            ps.setString(3, j.getDescription());
            ps.setString(4, j.getCategory());
//            ps.setString(6, j.getExperience());
            ps.setString(5, j.getStatus());
            ps.setString(6, j.getLocation());
//            ps.setString(9, j.getSalary());

            int i = ps.executeUpdate();
            if (i == 1) {
                f = true;
                System.out.println("DEBUG: Job inserted successfully → " + j.getTitle());
            }
        } catch (Exception e) {
            System.out.println("DEBUG: Error in addJob: " + e.getMessage());
            e.printStackTrace();
        }
        return f;
    }

    // Get All Jobs
    public List<Jobs> getAllJobs() {
        List<Jobs> list = new ArrayList<>();
        try {
            String sql = "SELECT * FROM jobs ORDER BY id DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Jobs j = extractJob(rs);
                list.add(j);
            }
        } catch (Exception e) {
            System.out.println("DEBUG: Error in getAllJobs: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    // Get Job By ID
    public Jobs getJobById(int id) {
        Jobs j = null;
        try {
            String sql = "SELECT * FROM jobs WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                j = extractJob(rs);
            }
        } catch (Exception e) {
            System.out.println("DEBUG: Error in getJobById: " + e.getMessage());
            e.printStackTrace();
        }
        return j;
    }

    // Update Job
    public boolean updateJob(Jobs j) {
        boolean f = false;
        try {
            String sql = "UPDATE jobs SET title=?, company=?, description=?, category=?, experience=?, status=?, location=?, salary=? "
                       + "WHERE id=? AND employer_id=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, j.getTitle());
//            ps.setString(2, j.getCompany());
            ps.setString(2, j.getDescription());
            ps.setString(3, j.getCategory());
//            ps.setString(5, j.getExperience());
            ps.setString(4, j.getStatus());
            ps.setString(5, j.getLocation());
//            ps.setString(8, j.getSalary());
            ps.setInt(6, j.getId());
            ps.setInt(7, j.getEmployerId());

            int i = ps.executeUpdate();
            if (i == 1) {
                f = true;
                System.out.println("DEBUG: Job updated successfully → " + j.getTitle());
            }
        } catch (Exception e) {
            System.out.println("DEBUG: Error in updateJob: " + e.getMessage());
            e.printStackTrace();
        }
        return f;
    }

    // Delete Job
    public boolean deleteJob(int id, int employerId) {
        boolean f = false;
        try {
            String sql = "DELETE FROM jobs WHERE id=? AND employer_id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ps.setInt(2, employerId);

            int i = ps.executeUpdate();
            if (i == 1) {
                f = true;
                System.out.println("DEBUG: Job deleted successfully → ID " + id);
            }
        } catch (Exception e) {
            System.out.println("DEBUG: Error in deleteJob: " + e.getMessage());
            e.printStackTrace();
        }
        return f;
    }

    // Helper to map ResultSet -> Jobs
    private Jobs extractJob(ResultSet rs) throws Exception {
        Jobs j = new Jobs();
        j.setId(rs.getInt("id"));
        j.setEmployerId(rs.getInt("employer_id"));
        j.setTitle(rs.getString("title"));
//        j.setCompany(rs.getString("company"));
        j.setDescription(rs.getString("description"));
        j.setCategory(rs.getString("category"));
//        j.setExperience(rs.getString("experience"));
        j.setStatus(rs.getString("status"));
        j.setLocation(rs.getString("location"));
//        j.setSalary(rs.getString("salary"));
        j.setPDate(rs.getTimestamp("pdate")); // <-- pass Timestamp directly

        return j;
    }





 // Count total jobs
    public int getTotalJobs() {
        int count = 0;
        try {
            String sql = "SELECT COUNT(*) FROM jobs"; // table name = jobs
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }

 // Count jobs posted today
    public int getJobsPostedToday() {
        int count = 0;
        try {
            String sql = "SELECT COUNT(*) FROM jobs WHERE DATE(pdate) = CURDATE()";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }
}
