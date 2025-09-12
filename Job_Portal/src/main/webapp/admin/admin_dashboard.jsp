<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="com.entity.User" %>
<%@ page import="com.DAO.ApplicationDAO" %>
<%@ page import="com.DAO.JobDAO" %>
<%@ page import="com.DAO.UserDAO" %>
<%@ page import="com.db.DBConnect" %>
<%@ page session="true" %>
<%
    User admin = (User) session.getAttribute("userobj");
    if (admin == null || !"admin".equals(admin.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    
 // Create DAO objects
    ApplicationDAO appDao = new ApplicationDAO(DBConnect.getConn());
    JobDAO jobDao = new JobDAO(DBConnect.getConn());
    UserDAO userDao = new UserDAO(DBConnect.getConn());
    
 // Get counts
    int totalJobs = jobDao.getTotalJobs();                // implement in JobDAO
    int totalApplications = appDao.getTotalApplications();
    int activeUsers = userDao.getTotalUsers();            // implement in UserDAO
    int jobsToday = jobDao.getJobsPostedToday();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>

    <%@include file="../all_components/navbar.jsp" %>
     
    
     
     
     

<!-- Dashboard Cards -->
<div class="container mt-4">
    <div class="row">

        <!-- Total Jobs -->
        <div class="col-md-3">
            <div class="card bg-primary text-white">
                <div class="card-body">
                    <h5>Total Jobs</h5>
                    <h2><%= totalJobs %></h2> <!-- replace with dynamic value -->
                </div>
            </div>
        </div>

        <!-- Total Applications -->
        <div class="col-md-3">
            <div class="card bg-success text-white">
                <div class="card-body">
                    <h5>Total Applications</h5>
                    <h2><%= totalApplications %></h2> <!-- replace with dynamic value -->
                </div>
            </div>
        </div>

        <!-- Active Users -->
        <div class="col-md-3">
            <div class="card bg-warning text-dark">
                <div class="card-body">
                    <h5>Active Users</h5>
                    <h2><%= activeUsers %></h2> <!-- replace with dynamic value -->
                </div>
            </div>
        </div>

        <!-- Job Posted Today -->
        <div class="col-md-3">
            <div class="card bg-info text-white">
                <div class="card-body">
                    <h5>Jobs Today</h5>
                    <h2><%= jobsToday %></h2> <!-- replace with dynamic value -->
                </div>
            </div>
        </div>

    </div>

    <!-- Quick Actions -->
    <div class="row mt-5">
        <div class="col-md-12">
            <h4>Quick Actions</h4>
            <a href="add_job.jsp" class="btn btn-primary">Add Job</a>
            <a href="viewjobs.jsp" class="btn btn-secondary">View Jobs</a>         
            <a href="view_applicants.jsp" class="btn btn-success">View Applications</a>
        </div>
    </div>
</div>

</body>
</html>
