package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.entity.Employer;

public class EmployerDAO {

    private Connection conn;

    public EmployerDAO(Connection conn) {
        this.conn = conn;
    }

    public Employer login(String email, String password) {
        Employer emp = null;
        try {
            String sql = "SELECT * FROM employer WHERE email=? AND password=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                emp = new Employer();
                emp.setId(rs.getInt("id"));
                emp.setName(rs.getString("name"));
                emp.setEmail(rs.getString("email"));
                emp.setCompanyName(rs.getString("company_name"));
                // you can set other fields if needed
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return emp;
    }

}
