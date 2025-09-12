package com.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.db.DBConnect;

@WebServlet("/EditJobServlet")
public class EditJobServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get form data
            int id = Integer.parseInt(request.getParameter("id"));
            String title = request.getParameter("title");
            String description = request.getParameter("description");
            String location = request.getParameter("location");
            int salary = Integer.parseInt(request.getParameter("salary"));
            int experience = Integer.parseInt(request.getParameter("experience"));
            String skills = request.getParameter("skills");

            // Get DB connection
            Connection con = DBConnect.getConn();
            String sql = "UPDATE jobs SET title=?, description=?, location=?, salary=?, experience=?, skills=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            // Set values
            ps.setString(1, title);
            ps.setString(2, description);
            ps.setString(3, location);
            ps.setInt(4, salary);
            ps.setInt(5, experience);
            ps.setString(6, skills);
            ps.setInt(7, id);

            int updated = ps.executeUpdate();
            con.close();

            if(updated > 0) {
                // Redirect to jobs list page after successful update
                response.sendRedirect("employer/jobs_list.jsp");
            } else {
                response.getWriter().println("Error: Job not updated!");
            }

        } catch(Exception e) {
            e.printStackTrace();
            response.getWriter().println("Exception: " + e.getMessage());
        }
    }
}

