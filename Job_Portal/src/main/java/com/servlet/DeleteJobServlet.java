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

@WebServlet("/deleteJob")
public class DeleteJobServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            int jobId = Integer.parseInt(req.getParameter("id"));

            HttpSession session = req.getSession();
            Employer employer = (Employer) session.getAttribute("employerObj");

            if (employer == null) {
                session.setAttribute("errorMsg", "Please login as employer to delete a job.");
                resp.sendRedirect("employer_login.jsp");
                return;
            }

            int employerId = employer.getId();

            JobDAO dao = new JobDAO(DBConnect.getConn());
            boolean success = dao.deleteJob(jobId, employerId);

            if (success) {
                session.setAttribute("succMsg", "Job deleted successfully.");
            } else {
                session.setAttribute("errorMsg", "Failed to delete job.");
            }

            resp.sendRedirect("employer/view_jobs.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("errorMsg", "Something went wrong.");
            resp.sendRedirect("employer/view_jobs.jsp");
        }
    }
}

