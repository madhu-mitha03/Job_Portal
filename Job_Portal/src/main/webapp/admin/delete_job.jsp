<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.DAO.JobDAO" %>
<%@ page import="com.db.DBConnect" %>
<%@ page import="com.entity.Employer" %>
<%@ page import="javax.servlet.http.*" %>

<%
    try {
        // Check employer login
        Employer employer = (Employer) session.getAttribute("employerObj");
        if (employer == null) {
            session.setAttribute("errorMsg", "Please login as Employer to delete jobs.");
            response.sendRedirect("../employer_login.jsp");
            return;
        }

        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.trim().isEmpty()) {
            int id = Integer.parseInt(idStr);

            JobDAO dao = new JobDAO(DBConnect.getConn());
            boolean result = dao.deleteJob(id, employer.getId()); // pass employerId

            if (result) {
                session.setAttribute("succMsg", "Job deleted successfully.");
            } else {
                session.setAttribute("errorMsg", "Failed to delete job. Try again.");
            }
        } else {
            session.setAttribute("errorMsg", "Invalid job ID.");
        }

        response.sendRedirect("view_jobs.jsp");
    } catch (Exception e) {
        e.printStackTrace();
        session.setAttribute("errorMsg", "Server error occurred.");
        response.sendRedirect("view_jobs.jsp");
    }
%>
