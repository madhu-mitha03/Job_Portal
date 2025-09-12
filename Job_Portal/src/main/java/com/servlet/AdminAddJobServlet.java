package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.JobDAO;
import com.db.DBConnect;
import com.entity.Jobs;
import com.entity.User;   // Assuming you already have User entity for admin

@WebServlet("/admin/add_job")
public class AdminAddJobServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();

        try {
            // ✅ Check admin login
            User admin = (User) session.getAttribute("userobj");
            if (admin == null || !"admin".equals(admin.getRole())) {
                session.setAttribute("errorMsg", "Please login as Admin to post a job.");
                resp.sendRedirect("../admin_login.jsp");
                return;
            }

            // ✅ Get form data
            String title = req.getParameter("title");
            String location = req.getParameter("location");
            String category = req.getParameter("category");
            String status = req.getParameter("status");
            String desc = req.getParameter("desc");

            // ✅ Validate fields
            if (title == null || title.trim().isEmpty() ||
                location == null || location.trim().isEmpty() || "Choose...".equals(location) ||
                category == null || category.trim().isEmpty() || "Choose...".equals(category) ||
                status == null || status.trim().isEmpty() ||
                desc == null || desc.trim().isEmpty() )
                {

                session.setAttribute("errorMsg", "All fields are required.");
                resp.sendRedirect("add_job.jsp");
                return;
            }

            // ✅ Create Job object
            Jobs j = new Jobs();
            j.setTitle(title.trim());
            j.setDescription(desc.trim());
            j.setLocation(location.trim());
            j.setStatus(status.trim());
            j.setCategory(category.trim());


            // ✅ Insert into DB
            JobDAO dao = new JobDAO(DBConnect.getConn());
            boolean success = dao.addJob(j);

            if (success) {
                session.setAttribute("succMsg", "Job added successfully by Admin!");
                resp.sendRedirect("admin_dashboard.jsp");
            } else {
                session.setAttribute("errorMsg", "Failed to add job.");
                resp.sendRedirect("add_job.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "Error: " + e.getMessage());
            resp.sendRedirect("add_job.jsp");
        }
    }
}

