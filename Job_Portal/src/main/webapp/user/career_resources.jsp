<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.entity.User" %>
<%
    User user = (User) session.getAttribute("userobj");
    if (user == null) {
        session.setAttribute("errorMsg", "Please login first...");
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Career Resources - CareerConnect</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }
        :root {
            --primary: #4361ee;
            --primary-dark: #3a56d4;
            --secondary: #6c757d;
            --accent: #ff6b6b;
            --light: #f8f9fa;
            --dark: #212529;
        }
        body {
            background: #f8f9fa;
            color: #334155;
            line-height: 1.6;
        }
        /* Navbar Styles (from user_navbar.jsp, adapted for authenticated users) */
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
        /* Existing career_resources.jsp styles */
        .resource-section {
            padding: 30px 0;
        }
        .resource-card {
            height: 100%;
        }
        .video-embed {
            width: 100%;
            height: 315px;
        }
        /* Responsive Design */
        @media (max-width: 992px) {
            .nav-links {
                display: none;
            }
        }
        @media (max-width: 576px) {
            .container {
                padding: 0 10px;
            }
            .video-embed {
                height: 200px;
            }
        }
    </style>
</head>
<body>
    <!-- Authenticated Navbar (Adapted from user_navbar.jsp) -->
    <header>
        <div class="container">
            <nav class="navbar">
                <a href="home.jsp" class="logo">
                    <i class="fas fa-handshake"></i>CareerConnect
                </a>
                <ul class="nav-links">
                    <li><a href="home.jsp">Home</a></li>
                    <li><a href="jobs.jsp">Jobs</a></li>
                    <li><a href="career_resources.jsp" class="active">Career Resources</a></li>
                    <li><a href="user_dashboard.jsp">Dashboard</a></li>
                    <li><a href="profile.jsp">Profile</a></li>
                </ul>
                <div class="auth-buttons">
                    <span class="navbar-text">Welcome, <%= user.getName() %></span>
                    <a href="logout.jsp" class="btn btn-logout">Logout</a>
                </div>
            </nav>
        </div>
    </header>

    <!-- Career Resources Content (Retained from original career_resources.jsp) -->
    <div class="container mt-5">
        <h2 class="mb-4 text-center">Career Resources</h2>
        <div class="resource-section">
            <h4>📄 Resume Writing Tips</h4>
            <ul>
                <li>Keep it concise and tailored to the job.</li>
                <li>Use strong action verbs and highlight achievements.</li>
                <li>Always proofread for spelling and grammar.</li>
            </ul>
        </div>
        <div class="resource-section">
            <h4>🎤 Interview Preparation Articles</h4>
            <ul>
                <li><a href="#" target="_blank">Top 10 Common Interview Questions & Answers</a></li>
                <li><a href="#" target="_blank">How to Handle Behavioral Interviews</a></li>
                <li><a href="#" target="_blank">Best Attire for Interviews (Online & Offline)</a></li>
            </ul>
        </div>
        <div class="resource-section">
            <h4>📈 Latest Industry Trends</h4>
            <p>The job market is evolving with increased demand for remote work, AI skills, and full-stack developers. Stay updated through newsletters and tech blogs.</p>
        </div>
        <div class="resource-section">
            <h4>📝 Blog Articles</h4>
            <div class="row">
                <div class="col-md-6">
                    <div class="card resource-card p-3">
                        <h5>How to Choose the Right Career Path</h5>
                        <p>Explore your strengths and research roles that align with your passion.</p>
                        <a href="#" class="btn btn-sm btn-primary">Read More</a>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card resource-card p-3">
                        <h5>Using LinkedIn to Get Noticed by Recruiters</h5>
                        <p>Tips to optimize your profile and network with professionals.</p>
                        <a href="#" class="btn btn-sm btn-primary">Read More</a>
                    </div>
                </div>
            </div>
        </div>
        <div class="resource-section mt-5">
            <h4>🎥 Watch: Job Search Strategies</h4>
            <div class="embed-responsive embed-responsive-16by9">
                <iframe class="embed-responsive-item video-embed" src="https://www.youtube.com/embed/VTRj7E_CK6s" allowfullscreen></iframe>
            </div>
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