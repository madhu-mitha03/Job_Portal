<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.entity.Jobs" %>
<%@ page import="com.DAO.JobDAO" %>
<%@ page import="com.db.DBConnect" %>
<%@ page import="com.entity.User" %>
<%
    User user = (User) session.getAttribute("userobj");
    if (user == null || !"jobseeker".equalsIgnoreCase(user.getRole())) {
        session.setAttribute("errorMsg", "Please login as Jobseeker...");
        response.sendRedirect("login.jsp");
        return;
    }
    
    JobDAO dao = new JobDAO(DBConnect.getConn());
    List<Jobs> list = dao.getAllJobs();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Dashboard - CareerConnect</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #4361ee;
            --primary-dark: #3a56d4;
            --secondary: #6c757d;
            --accent: #ff6b6b;
            --light: #f8f9fa;
            --dark: #212529;
            --success: #28a745;
            --warning: #ffc107;
            --danger: #dc3545;
            --gray: #6c757d;
            --light-gray: #e9ecef;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }
        
        body {
            background: #f8f9fa;
            color: #334155;
            line-height: 1.6;
        }
        
        /* Header Styles - Same as home.jsp */
        header {
            background-color: rgba(255, 255, 255, 0.95);
            box-shadow: 0 2px 15px rgba(0, 0, 0, 0.1);
            position: sticky;
            top: 0;
            z-index: 100;
            backdrop-filter: blur(10px);
        }
        
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 0;
        }
        
        .logo {
            font-size: 28px;
            font-weight: 700;
            color: var(--primary);
            text-decoration: none;
            display: flex;
            align-items: center;
        }
        
        .logo i {
            margin-right: 10px;
            color: var(--accent);
        }
        
        .nav-links {
            display: flex;
            list-style: none;
        }
        
        .nav-links li {
            margin-left: 30px;
            position: relative;
        }
        
        .nav-links a {
            text-decoration: none;
            color: var(--dark);
            font-weight: 500;
            transition: color 0.3s;
            padding: 5px 0;
        }
        
        .nav-links a:hover, .nav-links a.active {
            color: var(--primary);
        }
        
        .nav-links a::after {
            content: '';
            position: absolute;
            width: 0;
            height: 3px;
            bottom: 0;
            left: 0;
            background-color: var(--primary);
            transition: width 0.3s;
            border-radius: 3px;
        }
        
        .nav-links a:hover::after, .nav-links a.active::after {
            width: 100%;
        }
        
        .auth-buttons {
            display: flex;
            align-items: center;
        }
        
        .btn {
            padding: 10px 20px;
            border-radius: 30px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
            text-align: center;
        }
        
        .btn-logout {
            color: var(--primary);
            border: 2px solid var(--primary);
            margin-left: 15px;
        }
        
        .btn-logout:hover {
            background-color: var(--primary);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.3);
        }
        
        .navbar-text {
            color: var(--dark);
            font-weight: 500;
            margin-right: 15px;
        }
        
        /* Dashboard Layout */
        .dashboard-container {
            display: grid;
            grid-template-columns: 250px 1fr;
            min-height: 100vh;
        }
        
        /* Sidebar Styles */
        .sidebar {
            background: var(--primary);
            color: white;
            padding: 20px 0;
            position: fixed;
            width: 250px;
            height: 100%;
            overflow-y: auto;
        }
        
        .profile-summary {
            text-align: center;
            padding: 20px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .profile-img {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid white;
            margin-bottom: 15px;
        }
        
        .profile-summary h3 {
            margin: 10px 0 5px;
            font-size: 18px;
        }
        
        .profile-summary p {
            font-size: 14px;
            color: rgba(255, 255, 255, 0.8);
        }
        
        .nav-menu {
            list-style: none;
            padding: 20px 0;
        }
        
        .nav-item {
            padding: 12px 25px;
            display: flex;
            align-items: center;
            transition: all 0.3s;
            cursor: pointer;
        }
        
        .nav-item:hover, .nav-item.active {
            background: rgba(255, 255, 255, 0.1);
            border-left: 4px solid var(--accent);
        }
        
        .nav-item i {
            margin-right: 10px;
            font-size: 18px;
        }
        
        /* Main Content Styles */
        .main-content {
            grid-column: 2;
            padding: 20px 30px;
        }
        
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 1px solid var(--light-gray);
        }
        
        .search-bar {
            display: flex;
            width: 70%;
        }
        
        .search-bar input {
            flex: 1;
            padding: 10px 15px;
            border: 1px solid var(--light-gray);
            border-radius: 4px 0 0 4px;
            font-size: 16px;
        }
        
        .search-bar button {
            padding: 10px 20px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 0 4px 4px 0;
            cursor: pointer;
        }
        
        .user-actions {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .notification-bell {
            position: relative;
            cursor: pointer;
            font-size: 1.2rem;
            color: var(--dark);
        }
        
        .notification-badge {
            position: absolute;
            top: -5px;
            right: -5px;
            background: var(--danger);
            color: white;
            border-radius: 50%;
            width: 18px;
            height: 18px;
            font-size: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        /* Dashboard Sections */
        .dashboard-section {
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            padding: 20px;
            margin-bottom: 25px;
        }
        
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid var(--light-gray);
        }
        
        .section-title {
            font-size: 18px;
            color: var(--dark);
            font-weight: 600;
        }
        
        .view-all {
            color: var(--primary);
            text-decoration: none;
            font-size: 14px;
        }
        
        /* Profile Info */
        .profile-info {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }
        
        .info-card {
            padding: 15px;
            background: var(--light);
            border-radius: 6px;
        }
        
        .info-card h4 {
            margin-bottom: 10px;
            color: var(--gray);
            font-size: 14px;
        }
        
        .info-card p {
            font-size: 16px;
            color: var(--dark);
        }
        
        .status-badge {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
        }
        
        .status-uploaded {
            background: rgba(40, 167, 69, 0.15);
            color: var(--success);
        }
        
        .status-missing {
            background: rgba(220, 53, 69, 0.15);
            color: var(--danger);
        }
        
        /* Job Cards */
        .job-cards {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }
        
        .job-card {
            border: 1px solid var(--light-gray);
            border-radius: 8px;
            padding: 20px;
            transition: transform 0.3s;
        }
        
        .job-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }
        
        .job-card-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
        }
        
        .company-logo-container {
            width: 50px;
            height: 50px;
            flex-shrink: 0;
        }
        
        .company-logo {
            width: 100%;
            height: 100%;
            object-fit: contain;
            border-radius: 4px;
            background: var(--light);
            padding: 5px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 12px;
            color: var(--primary);
            text-align: center;
            border: 1px solid var(--light-gray);
        }
        
        .job-title {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 5px;
            color: var(--dark);
        }
        
        .company-name {
            font-size: 14px;
            color: var(--gray);
        }
        
        .job-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin: 15px 0;
        }
        
        .job-tag {
            padding: 5px 10px;
            background: var(--light);
            border-radius: 4px;
            font-size: 12px;
            color: var(--gray);
        }
        
        .job-actions {
            display: flex;
            justify-content: space-between;
            margin-top: 15px;
        }
        
        .btn-primary {
            background: var(--primary);
            color: white;
            padding: 8px 15px;
            border-radius: 4px;
            font-size: 14px;
            cursor: pointer;
            border: none;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
            text-align: center;
        }
        
        .btn-primary:hover {
            background: var(--primary-dark);
        }
        
        .btn-outline {
            background: transparent;
            border: 1px solid var(--primary);
            color: var(--primary);
            padding: 8px 15px;
            border-radius: 4px;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
            text-align: center;
        }
        
        .btn-outline:hover {
            background: var(--primary);
            color: white;
        }
        
        /* Tables */
        .table-responsive {
            overflow-x: auto;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        th, td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid var(--light-gray);
        }
        
        th {
            background: var(--light);
            font-weight: 600;
            color: var(--gray);
        }
        
        tr:hover {
            background: #f8f9fa;
        }
        
        .status-pending {
            color: var(--warning);
        }
        
        .status-shortlisted {
            color: var(--success);
        }
        
        .status-rejected {
            color: var(--danger);
        }
        
        .status-hired {
            color: var(--primary);
        }
        
        /* Notifications */
        .notification-list {
            list-style: none;
        }
        
        .notification-item {
            padding: 15px;
            border-bottom: 1px solid var(--light-gray);
            display: flex;
            align-items: flex-start;
            gap: 15px;
        }
        
        .notification-item:last-child {
            border-bottom: none;
        }
        
        .notification-icon {
            background: var(--light);
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary);
        }
        
        .notification-content {
            flex: 1;
        }
        
        .notification-content p {
            margin-bottom: 5px;
        }
        
        .notification-time {
            font-size: 12px;
            color: var(--gray);
        }
        
        /* Resources */
        .resource-cards {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 20px;
        }
        
        .resource-card {
            border: 1px solid var(--light-gray);
            border-radius: 8px;
            overflow: hidden;
            transition: transform 0.3s;
        }
        
        .resource-card:hover {
            transform: translateY(-5px);
        }
        
        .resource-img {
            height: 150px;
            background: var(--light);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary);
            font-size: 40px;
        }
        
        .resource-content {
            padding: 15px;
        }
        
        .resource-content h3 {
            font-size: 16px;
            margin-bottom: 10px;
        }
        
        .resource-content p {
            font-size: 14px;
            color: var(--gray);
            margin-bottom: 15px;
        }
        
        /* Quick Stats */
        .quick-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 25px;
        }
        
        .stat-card {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            text-align: center;
        }
        
        .stat-number {
            font-size: 24px;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 5px;
        }
        
        .stat-label {
            font-size: 14px;
            color: var(--gray);
        }
        
        /* Responsive Design */
        @media (max-width: 992px) {
            .dashboard-container {
                grid-template-columns: 1fr;
            }
            
            .sidebar {
                position: relative;
                width: 100%;
                height: auto;
            }
            
            .main-content {
                grid-column: 1;
            }
            
            .profile-info, .job-cards, .resource-cards {
                grid-template-columns: 1fr;
            }
        }
        
        @media (max-width: 768px) {
            .header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            
            .search-bar {
                width: 100%;
            }
            
            .user-actions {
                align-self: flex-end;
            }
        }
    </style>
</head>
<body>
    <!-- Header with Navigation - Same as home.jsp -->
    <header>
        <div class="container">
            <nav class="navbar">
                <a href="home.jsp" class="logo">
                    <i class="fas fa-handshake"></i>CareerConnect
                </a>
                <ul class="nav-links">
                    <li><a href="home.jsp">Home</a></li>
                    <li><a href="jobs.jsp">Jobs</a></li>
                    <li><a href="career_resources.jsp">Career Resources</a></li>
                    <li><a href="user_dashboard.jsp" class="active">Dashboard</a></li>
                    <li><a href="profile.jsp" id="profileLink">Profile</a></li>
                </ul>
                <div class="auth-buttons">
                    <span class="navbar-text" id="welcomeText">Welcome, <%= user.getName() %></span>
                    <a href="logout.jsp" class="btn btn-logout">Logout</a>
                </div>
            </nav>
        </div>
    </header>

    <div class="dashboard-container">
        <!-- Sidebar -->
        <div class="sidebar">
            <div class="profile-summary">
                <img src="https://ui-avatars.com/api/?name=<%= user.getName() %>&background=random" alt="Profile" class="profile-img">
                <h3><%= user.getName() %></h3>
                <p><%= user.getQualification() != null ? user.getQualification() : "Job Seeker" %></p>
            </div>
            
            <ul class="nav-menu">
                <li class="nav-item active"><i class="fas fa-home"></i> Dashboard</li>
                <li class="nav-item"><i class="fas fa-briefcase"></i> Find Jobs</li>
                <li class="nav-item"><i class="fas fa-file-alt"></i> Applications</li>
                <li class="nav-item"><i class="fas fa-bookmark"></i> Saved Jobs</li>
                <li class="nav-item"><i class="fas fa-bell"></i> Notifications</li>
                <li class="nav-item"><i class="fas fa-cog"></i> Settings</li>
                <li class="nav-item"><i class="fas fa-question-circle"></i> Help Center</li>
                <li class="nav-item"><i class="fas fa-sign-out-alt"></i> Logout</li>
            </ul>
        </div>
        
        <!-- Main Content -->
        <div class="main-content">
            <div class="header">
                <div class="search-bar">
                    <input type="text" placeholder="Search jobs by title, company, or location...">
                    <button><i class="fas fa-search"></i> Search</button>
                </div>
                
                <div class="user-actions">
                    <div class="notification-bell">
                        <i class="fas fa-bell"></i>
                        <span class="notification-badge">3</span>
                    </div>
                    <a href="profile.jsp" class="btn btn-outline"><i class="fas fa-user-edit"></i> Edit Profile</a>
                </div>
            </div>

            <!-- Quick Stats -->
            <div class="quick-stats">
                <div class="stat-card">
                    <div class="stat-number">12</div>
                    <div class="stat-label">Jobs Applied</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">3</div>
                    <div class="stat-label">Interviews</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">5</div>
                    <div class="stat-label">Saved Jobs</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">2</div>
                    <div class="stat-label">Profile Views</div>
                </div>
            </div>
            
            <!-- Profile Overview Section -->
            <div class="dashboard-section">
                <div class="section-header">
                    <h2 class="section-title">Profile Overview</h2>
                    <a href="profile.jsp" class="view-all">View / Edit Profile</a>
                </div>
                
                <div class="profile-info">
                    <div class="info-card">
                        <h4>Full Name</h4>
                        <p><%= user.getName() %></p>
                    </div>
                    
                    <div class="info-card">
                        <h4>Email Address</h4>
                        <p><%= user.getEmail() %></p>
                    </div>
                    
                    <div class="info-card">
                        <h4>Qualification</h4>
                        <p><%= user.getQualification() != null ? user.getQualification() : "Not specified" %></p>
                    </div>
                    
                    <div class="info-card">
                        <h4>Resume Status</h4>
                        <p><span class="status-badge status-uploaded">Uploaded</span></p>
                    </div>
                </div>
            </div>
            
            <!-- Job Recommendations Section -->
            <div class="dashboard-section">
                <div class="section-header">
                    <h2 class="section-title">Recommended Jobs For You</h2>
                    <a href="jobs.jsp" class="view-all">View All Jobs</a>
                </div>
                
                <div class="job-cards">
                    <%
                        if (list != null && !list.isEmpty()) {
                            for (Jobs j : list) {
                                String companyName = j.getCompany() != null ? j.getCompany() : "Company";
                                String initials = companyName.length() > 0 ? companyName.substring(0, 1).toUpperCase() : "C";
                                if (companyName.contains(" ")) {
                                    String[] words = companyName.split(" ");
                                    initials = words[0].substring(0, 1) + words[words.length-1].substring(0, 1);
                                    initials = initials.toUpperCase();
                                }
                    %>
                    <div class="job-card">
                        <div class="job-card-header">
                            <div>
                                <h3 class="job-title"><%= j.getTitle() %></h3>
                                <p class="company-name"><%= companyName %></p>
                            </div>
                            <div class="company-logo-container">
                                <div class="company-logo" data-company="<%= companyName %>">
                                    <%= initials %>
                                </div>
                            </div>
                        </div>
                        
                        <div class="job-tags">
                            <span class="job-tag"><%= j.getLocation() != null ? j.getLocation() : "Remote" %></span>
                            <span class="job-tag"><%= j.getCategory() != null ? j.getCategory() : "Full-time" %></span>
                            <span class="job-tag"><%= j.getSalary() != null ? j.getSalary() : "Negotiable" %></span>
                        </div>
                        
                        <p><%= j.getDescription() != null && j.getDescription().length() > 100 ? j.getDescription().substring(0, 100) + "..." : j.getDescription() %></p>
                        
                        <div class="job-actions">
                            <a href="view_job.jsp?id=<%= j.getId() %>" class="btn btn-outline">View Details</a>
                            <a href="apply_job.jsp?id=<%= j.getId() %>" class="btn btn-primary">Apply Now</a>
                        </div>
                    </div>
                    <% 
                            }
                        } else {
                    %>
                    <div class="col-12">
                        <p class="text-center">No jobs available at the moment. Check back later!</p>
                    </div>
                    <% } %>
                </div>
            </div>
            
            <!-- Applied Jobs Section -->
            <div class="dashboard-section">
                <div class="section-header">
                    <h2 class="section-title">Your Job Applications</h2>
                    <a href="applications.jsp" class="view-all">View History</a>
                </div>
                
                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>Position</th>
                                <th>Company</th>
                                <th>Date Applied</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Software Engineer</td>
                                <td>TechCorp International</td>
                                <td>May 15, 2023</td>
                                <td class="status-shortlisted">Shortlisted</td>
                                <td><a href="#">View</a></td>
                            </tr>
                            <tr>
                                <td>Product Manager</td>
                                <td>Innovate Labs</td>
                                <td>April 28, 2023</td>
                                <td class="status-pending">Pending</td>
                                <td><a href="#">View</a></td>
                            </tr>
                            <tr>
                                <td>Data Analyst</td>
                                <td>InfoSystems</td>
                                <td>April 10, 2023</td>
                                <td class="status-rejected">Rejected</td>
                                <td><a href="#">View</a></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
            
            <!-- Notifications Section -->
            <div class="dashboard-section">
                <div class="section-header">
                    <h2 class="section-title">Notifications & Alerts</h2>
                    <a href="notifications.jsp" class="view-all">View All</a>
                </div>
                
                <ul class="notification-list">
                    <li class="notification-item">
                        <div class="notification-icon">
                            <i class="fas fa-briefcase"></i>
                        </div>
                        <div class="notification-content">
                            <p><strong>New job posting:</strong> Full Stack Developer at WebTech Solutions matches your profile.</p>
                            <span class="notification-time">2 hours ago</span>
                        </div>
                    </li>
                    <li class="notification-item">
                        <div class="notification-icon">
                            <i class="fas fa-envelope"></i>
                        </div>
                        <div class="notification-content">
                            <p><strong>Message from employer:</strong> TechCorp International wants to schedule an interview.</p>
                            <span class="notification-time">1 day ago</span>
                        </div>
                    </li>
                    <li class="notification-item">
                        <div class="notification-icon">
                            <i class="fas fa-check-circle"></i>
                        </div>
                        <div class="notification-content">
                            <p><strong>Application update:</strong> Your application for UX Designer at Creative Minds has been viewed.</p>
                            <span class="notification-time">2 days ago</span>
                        </div>
                    </li>
                </ul>
            </div>
            
            <!-- Career Resources Section -->
            <div class="dashboard-section">
                <div class="section-header">
                    <h2 class="section-title">Career Resources</h2>
                    <a href="career_resources.jsp" class="view-all">Browse All Resources</a>
                </div>
                
                <div class="resource-cards">
                    <div class="resource-card">
                        <div class="resource-img">
                            <i class="fas fa-file-alt"></i>
                        </div>
                        <div class="resource-content">
                            <h3>Resume Writing Tips</h3>
                            <p>Learn how to create a resume that stands out to employers.</p>
                            <a href="#" class="btn btn-outline">Read More</a>
                        </div>
                    </div>
                    
                    <div class="resource-card">
                        <div class="resource-img">
                            <i class="fas fa-comments"></i>
                        </div>
                        <div class="resource-content">
                            <h3>Interview Preparation</h3>
                            <p>Prepare for your next job interview with our comprehensive guide.</p>
                            <a href="#" class="btn btn-outline">Read More</a>
                        </div>
                    </div>
                    
                    <div class="resource-card">
                        <div class="resource-img">
                            <i class="fas fa-chart-line"></i>
                        </div>
                        <div class="resource-content">
                            <h3>Career Guidance</h3>
                            <p>Plan your career path with expert advice and resources.</p>
                            <a href="#" class="btn btn-outline">Read More</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="bg-dark text-white text-center py-4 mt-4">
        <div class="container">
            <p>© 2025 CareerConnect. All rights reserved.</p>
        </div>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Simple JavaScript for interactive elements
        document.addEventListener('DOMContentLoaded', function() {
            // Navigation active state
            const navItems = document.querySelectorAll('.nav-item');
            navItems.forEach(item => {
                item.addEventListener('click', function() {
                    navItems.forEach(i => i.classList.remove('active'));
                    this.classList.add('active');
                    
                    // Simulate navigation (in real app, this would redirect)
                    const text = this.textContent.trim();
                    if(text.includes('Logout')) {
                        window.location.href = 'logout.jsp';
                    }
                });
            });
            
            // Notification bell click
            const notificationBell = document.querySelector('.notification-bell');
            notificationBell.addEventListener('click', function() {
                alert('Notifications panel would open here.');
            });
            
            // Apply now buttons
            const applyButtons = document.querySelectorAll('.btn-primary');
            applyButtons.forEach(button => {
                button.addEventListener('click', function(e) {
                    if (!confirm('Are you sure you want to apply for this job?')) {
                        e.preventDefault();
                    }
                });
            });

            // Search functionality
            const searchButton = document.querySelector('.search-bar button');
            searchButton.addEventListener('click', function() {
                const searchTerm = document.querySelector('.search-bar input').value;
                if(searchTerm.trim() !== '') {
                    alert(`Searching for: ${searchTerm}`);
                    // In real implementation, this would submit a form or make an AJAX request
                }
            });
        });
    </script>
</body>
</html>