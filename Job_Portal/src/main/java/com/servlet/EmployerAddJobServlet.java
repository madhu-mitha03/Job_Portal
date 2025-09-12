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
import com.entity.Employer;
import com.entity.Jobs;

@WebServlet("/employer/add_job")
public class EmployerAddJobServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();

        try {
            // ✅ Check employer login
            Employer employer = (Employer) session.getAttribute("employerObj");
            if (employer == null) {
                session.setAttribute("errorMsg", "Please login as Employer to post a job.");
                resp.sendRedirect("../employer_login.jsp");
                return;
            }

            // ✅ Get form data
            String title = req.getParameter("title");
            String location = req.getParameter("location");
            String category = req.getParameter("category");
            String status = req.getParameter("status");
            String desc = req.getParameter("desc");
            String company = req.getParameter("company");
            String salary = req.getParameter("salary");
            String experience = req.getParameter("experience");

            // ✅ Validate form fields
            if (title == null || title.trim().isEmpty() ||
                location == null || location.trim().isEmpty() || "Choose...".equals(location) ||
                category == null || category.trim().isEmpty() || "Choose...".equals(category) ||
                status == null || status.trim().isEmpty() ||
                desc == null || desc.trim().isEmpty() ||
                company == null || company.trim().isEmpty() ||
                salary == null || salary.trim().isEmpty() ||
                experience == null || experience.trim().isEmpty()) {

                session.setAttribute("errorMsg", "All fields are required.");
                resp.sendRedirect("add_job.jsp");
                return;
            }

            // ✅ Create job object
            Jobs j = new Jobs();
            j.setTitle(title.trim());
            j.setDescription(desc.trim());
            j.setLocation(location.trim());
            j.setStatus(status.trim());
            j.setCategory(category.trim());
            j.setEmployerId(employer.getId());  // Link job to employer
            j.setCompany(company.trim());
            j.setSalary(salary.trim());
            j.setExperience(experience.trim());

            // ✅ Insert job using DAO
            JobDAO dao = new JobDAO(DBConnect.getConn());
            boolean success = dao.addJob(j);

            if (success) {
                session.setAttribute("succMsg", "Job posted successfully!");
                resp.sendRedirect("employer_dashboard.jsp");
            } else {
                session.setAttribute("errorMsg", "Failed to post job. Try again.");
                resp.sendRedirect("add_job.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "Error: " + e.getMessage());
            resp.sendRedirect("add_job.jsp");
        }
    }
}
