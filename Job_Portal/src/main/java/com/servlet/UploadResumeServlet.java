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

@WebServlet("/UploadResumeServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,  // 1MB
    maxFileSize = 1024 * 1024 * 10,       // 10MB
    maxRequestSize = 1024 * 1024 * 15     // 15MB
)
public class UploadResumeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form data
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        int jobId = Integer.parseInt(request.getParameter("job_id"));

        // File upload handling
        Part filePart = request.getPart("resume");
        String fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();
        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";

        // Create uploads directory if it doesn't exist
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
			uploadDir.mkdir();
		}

        // Save the file on server
        String filePath = "uploads" + File.separator + fileName;
        filePart.write(uploadPath + File.separator + fileName);

        try {
            Connection con = DBConnect.getConn();
            String sql = "INSERT INTO applicants(name, email, resume, job_id) VALUES(?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, filePath); // Store relative path in DB
            ps.setInt(4, jobId);

            int inserted = ps.executeUpdate();
            con.close();

            if(inserted > 0) {
                response.sendRedirect("user/apply_success.jsp"); // Redirect after successful upload
            } else {
                response.getWriter().println("Error: Could not save application!");
            }

        } catch(Exception e) {
            e.printStackTrace();
            response.getWriter().println("Exception: " + e.getMessage());
        }
    }
}

