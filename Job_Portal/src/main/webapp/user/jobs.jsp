<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.entity.Jobs" %>
<%@ page import="com.DAO.JobDAO" %>
<%@ page import="com.db.DBConnect" %>
<%@ page import="com.entity.User" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<%
    User user = (User) session.getAttribute("userobj");
    if (user == null || !"jobseeker".equalsIgnoreCase(user.getRole())) {
        session.setAttribute("errorMsg", "Please login as Jobseeker first...");
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Available Jobs - Job Portal</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body style="background:#f8f9fa;">
    <!-- Include Authenticated Navbar -->
    <jsp:include page="user_header.jsp" />

    <!-- Main Container -->
    <div class="container mt-4">
        <h3 class="mb-4">Available Jobs</h3>
        <form method="get" class="form-inline mb-4">
            <input type="text" name="title" class="form-control mr-2" placeholder="Search by job title"
                   value="<%= request.getParameter("title") != null ? request.getParameter("title") : "" %>">
            <input type="text" name="location" class="form-control mr-2" placeholder="Location"
                   value="<%= request.getParameter("location") != null ? request.getParameter("location") : "" %>">
            <button type="submit" class="btn btn-primary">Search</button>
            <a href="jobs.jsp" class="btn btn-secondary ml-2">Clear</a>
        </form>
        <div class="row">
            <%
                String searchTitle = request.getParameter("title");
                String searchLocation = request.getParameter("location");
                JobDAO dao = new JobDAO(DBConnect.getConn());
                List<Jobs> allJobs = dao.getAllJobs();
                List<Jobs> filteredJobs = new ArrayList<>();
                if (allJobs != null) {
                    for (Jobs job : allJobs) {
                        boolean matches = true;
                        if (searchTitle != null && !searchTitle.trim().isEmpty()) {
                            if (!job.getTitle().toLowerCase().contains(searchTitle.toLowerCase())) {
                                matches = false;
                            }
                        }
                        if (searchLocation != null && !searchLocation.trim().isEmpty()) {
                            if (!job.getLocation().toLowerCase().contains(searchLocation.toLowerCase())) {
                                matches = false;
                            }
                        }
                        if (matches) {
                            filteredJobs.add(job);
                        }
                    }
                }
                if (!filteredJobs.isEmpty()) {
                    for (Jobs j : filteredJobs) {
            %>
            <div class="col-md-6 mb-4">
                <div class="card shadow h-100">
                    <div class="card-body d-flex flex-column">
                        <h5 class="card-title text-primary"><%= j.getTitle() %></h5>
                        <p class="card-text mb-1"><strong>Company:</strong> <%= j.getCompany() %></p>
                        <p class="card-text mb-1"><strong>Location:</strong> <%= j.getLocation() %></p>
                        <p class="card-text mb-1"><strong>Salary:</strong> ₹<%= j.getSalary() %></p>
                        <p class="card-text mb-1"><strong>Experience:</strong> <%= j.getExperience() %></p>
                        <p class="card-text mb-2"><strong>Category:</strong> <%= j.getCategory() %></p>
                        <p class="card-text mb-2"><small class="text-muted">Posted on: <%= j.getPDate() %></small></p>
                        <div class="mt-auto">
                            <a href="view_job.jsp?id=<%= j.getId() %>" class="btn btn-primary btn-sm">View Details</a>
                            <a href="apply_job.jsp?id=<%= j.getId() %>" class="btn btn-success btn-sm">Apply Now</a>
                        </div>
                    </div>
                </div>
            </div>
            <% 
                    }
                } else {
            %>
                <div class="col-12">
                    <div class="alert alert-warning text-center">No jobs found matching your criteria.</div>
                </div>
            <% } %>
        </div>
    </div>

    <!-- Footer -->
    <footer class="bg-dark text-white text-center py-4">
        <div class="container">
            <p>© 2025 CareerConnect. All rights reserved.</p>
        </div>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>