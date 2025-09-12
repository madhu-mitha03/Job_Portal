package com.db;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {



	public static Connection getConn() {
		Connection conn = null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/job_portal",
                "root",
                "@123456789"
            );
        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
	}
}
