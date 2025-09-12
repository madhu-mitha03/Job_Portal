package com.servlet;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import com.db.DBConnect;

@WebServlet("/UpdateProfileServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,  // 1MB
    maxFileSize = 1024 * 1024 * 5,        // 5MB
    maxRequestSize = 1024 * 1024 * 10     // 10MB
)
public class UpdateProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact");
        String website = request.getParameter("website");

        // File upload handling
        Part filePart = request.getPart("logo");
        String logoPath = null;
        if(filePart != null && filePart.getSize() > 0){
            String fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";

            File uploadDir = new File(uploadPath);
            if(!uploadDir.exists()) {
				uploadDir.mkdir();
			}

            filePart.write(uploadPath + File.separator + fileName);
            logoPath = "uploads" + File.separator + fileName; // relative path for DB
        }

        try {
            Connection con = DBConnect.getConn();
            String sql;
            if(logoPath != null){
                sql = "UPDATE employers SET name=?, email=?, contact=?, website=?, logo=? WHERE id=?";
            } else {
                sql = "UPDATE employers SET name=?, email=?, contact=?, website=? WHERE id=?";
            }

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, contact);
            ps.setString(4, website);
            if(logoPath != null){
                ps.setString(5, logoPath);
                ps.setInt(6, id);
            } else {
                ps.setInt(5, id);
            }

            int updated = ps.executeUpdate();
            con.close();

            if(updated > 0){
                response.sendRedirect("employer/profile.jsp?success=1"); // redirect after update
            } else {
                response.getWriter().println("Error: Profile not updated!");
            }

        } catch(Exception e){
            e.printStackTrace();
            response.getWriter().println("Exception: " + e.getMessage());
        }
    }
}

