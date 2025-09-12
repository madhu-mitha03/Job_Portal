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
    <title>CareerConnect - Find Your Dream Job</title>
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
            --success: #20bf6b;
        }
        
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            color: var(--dark);
            line-height: 1.6;
            min-height: 100vh;
        }
        
        .container {
            width: 100%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 15px;
        }
        
        /* Header Styles */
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
        
        .btn-login {
            color: var(--primary);
            border: 2px solid var(--primary);
            margin-right: 15px;
        }
        
        .btn-login:hover {
            background-color: var(--primary);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.3);
        }
        
        .btn-signup {
            background-color: var(--primary);
            color: white;
            border: 2px solid var(--primary);
        }
        
        .btn-signup:hover {
            background-color: var(--primary-dark);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.3);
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
        
        /* Hero Section */
        .hero {
            padding: 100px 0 80px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        
        .hero::before {
            content: '';
            position: absolute;
            top: -100px;
            right: -100px;
            width: 400px;
            height: 400px;
            background: linear-gradient(135deg, rgba(67, 97, 238, 0.1) 0%, rgba(255, 107, 107, 0.1) 100%);
            border-radius: 50%;
            z-index: -1;
        }
        
        .hero::after {
            content: '';
            position: absolute;
            bottom: -100px;
            left: -100px;
            width: 400px;
            height: 400px;
            background: linear-gradient(135deg, rgba(32, 191, 107, 0.1) 0%, rgba(67, 97, 238, 0.1) 100%);
            border-radius: 50%;
            z-index: -1;
        }
        
        .hero h1 {
            font-size: 3.5rem;
            margin-bottom: 20px;
            color: var(--dark);
            font-weight: 700;
        }
        
        .hero p {
            font-size: 1.3rem;
            max-width: 700px;
            margin: 0 auto 40px;
            color: var(--secondary);
        }
        
        .hero-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
        }
        
        /* Features Section */
        .features {
            padding: 80px 0;
            background-color: white;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            margin: 0 20px;
        }
        
        .section-title {
            text-align: center;
            margin-bottom: 60px;
        }
        
        .section-title h2 {
            font-size: 2.5rem;
            color: var(--dark);
            margin-bottom: 15px;
            position: relative;
            display: inline-block;
        }
        
        .section-title h2::after {
            content: '';
            position: absolute;
            width: 80px;
            height: 4px;
            background: var(--primary);
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            border-radius: 2px;
        }
        
        .section-title p {
            color: var(--secondary);
            max-width: 600px;
            margin: 0 auto;
        }
        
        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            margin-top: 50px;
        }
        
        .feature-card {
            background: var(--light);
            padding: 30px;
            border-radius: 15px;
            text-align: center;
            transition: transform 0.3s, box-shadow 0.3s;
            border: 1px solid rgba(67, 97, 238, 0.1);
        }
        
        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
        }
        
        .feature-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 30px;
        }
        
        .feature-card h3 {
            margin-bottom: 15px;
            color: var(--dark);
        }
        
        .feature-card p {
            color: var(--secondary);
        }
        
        /* Job Search Section */
        .job-search {
            padding: 80px 0;
            background: linear-gradient(135deg, #4361ee 0%, #3a56d4 100%);
            color: white;
            border-radius: 20px;
            margin: 40px 20px;
            position: relative;
            overflow: hidden;
        }
        
        .job-search::before {
            content: '';
            position: absolute;
            top: -50px;
            right: -50px;
            width: 200px;
            height: 200px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
        }
        
        .job-search::after {
            content: '';
            position: absolute;
            bottom: -50px;
            left: -50px;
            width: 200px;
            height: 200px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
        }
        
        .search-container {
            max-width: 800px;
            margin: 0 auto;
            position: relative;
            z-index: 2;
        }
        
        .search-box {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.2);
        }
        
        .search-title {
            text-align: center;
            margin-bottom: 30px;
            color: var(--dark);
        }
        
        .search-form {
            display: grid;
            grid-template-columns: 1fr 1fr auto;
            gap: 15px;
        }
        
        .search-input {
            padding: 15px;
            border: 2px solid #e9ecef;
            border-radius: 10px;
            font-size: 16px;
            transition: border-color 0.3s;
        }
        
        .search-input:focus {
            outline: none;
            border-color: var(--primary);
        }
        
        .search-btn {
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 10px;
            padding: 15px 25px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.3s;
        }
        
        .search-btn:hover {
            background: var(--primary-dark);
        }
        
        .quick-filters {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 20px;
        }
        
        .filter-btn {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 14px;
            cursor: pointer;
            transition: background 0.3s;
            backdrop-filter: blur(10px);
        }
        
        .filter-btn:hover {
            background: rgba(255, 255, 255, 0.3);
        }
        
        /* Job Listings */
        .job-listings {
            padding: 80px 0;
        }
        
        .jobs-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 30px;
            margin-top: 50px;
        }
        
        .job-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s, box-shadow 0.3s;
            border: 1px solid rgba(0, 0, 0, 0.05);
        }
        
        .job-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.12);
        }
        
        .job-header {
            padding: 25px 25px 15px;
            border-bottom: 1px solid #e9ecef;
        }
        
        .job-title {
            font-size: 1.5rem;
            color: var(--dark);
            margin-bottom: 10px;
        }
        
        .job-company {
            color: var(--primary);
            font-weight: 500;
            margin-bottom: 5px;
        }
        
        .job-location {
            color: var(--secondary);
            display: flex;
            align-items: center;
            gap: 5px;
        }
        
        .job-body {
            padding: 20px 25px;
        }
        
        .job-details {
            display: flex;
            justify-content: space-between;
            margin-bottom: 20px;
        }
        
        .job-detail {
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        
        .detail-value {
            font-weight: 600;
            color: var(--dark);
            font-size: 1.1rem;
        }
        
        .detail-label {
            font-size: 0.9rem;
            color: var(--secondary);
        }
        
        .job-footer {
            padding: 15px 25px 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .job-salary {
            font-weight: 700;
            color: var(--success);
            font-size: 1.2rem;
        }
        
        .apply-btn {
            background: var(--primary);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 30px;
            font-weight: 500;
            cursor: pointer;
            transition: background 0.3s;
        }
        
        .apply-btn:hover {
            background: var(--primary-dark);
        }
        
        /* Stats Section */
        .stats {
            padding: 80px 0;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            border-radius: 20px;
            margin: 40px 20px;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
            text-align: center;
        }
        
        .stat-item h3 {
            font-size: 3rem;
            color: var(--primary);
            margin-bottom: 10px;
            font-weight: 700;
        }
        
        .stat-item p {
            color: var(--secondary);
            font-size: 1.1rem;
        }
        
        /* CTA Section */
        .cta {
            padding: 100px 0;
            text-align: center;
            background: linear-gradient(135deg, #4361ee 0%, #3a56d4 100%);
            color: white;
            border-radius: 20px;
            margin: 40px 20px;
            position: relative;
            overflow: hidden;
        }
        
        .cta::before {
            content: '';
            position: absolute;
            top: -50px;
            right: -50px;
            width: 200px;
            height: 200px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
        }
        
        .cta::after {
            content: '';
            position: absolute;
            bottom: -50px;
            left: -50px;
            width: 200px;
            height: 200px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
        }
        
        .cta h2 {
            font-size: 2.5rem;
            margin-bottom: 20px;
            position: relative;
            z-index: 2;
        }
        
        .cta p {
            max-width: 600px;
            margin: 0 auto 40px;
            font-size: 1.2rem;
            position: relative;
            z-index: 2;
        }
        
        .cta-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
            position: relative;
            z-index: 2;
        }
        
        .btn-light {
            background: white;
            color: var(--primary);
            border: 2px solid white;
        }
        
        .btn-light:hover {
            background: transparent;
            color: white;
        }
        
        .btn-outline-light {
            background: transparent;
            color: white;
            border: 2px solid white;
        }
        
        .btn-outline-light:hover {
            background: white;
            color: var(--primary);
        }
        
        /* Footer */
        footer {
            background-color: var(--dark);
            color: white;
            padding: 80px 0 30px;
            margin-top: 80px;
        }
        
        .footer-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 40px;
            margin-bottom: 50px;
        }
        
        .footer-brand h3 {
            font-size: 1.8rem;
            margin-bottom: 20px;
            color: white;
        }
        
        .footer-brand p {
            color: #adb5bd;
            margin-bottom: 20px;
        }
        
        .social-links {
            display: flex;
            gap: 15px;
        }
        
        .social-links a {
            width: 40px;
            height: 40px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            transition: background 0.3s;
        }
        
        .social-links a:hover {
            background: var(--primary);
        }
        
        .footer-links h4 {
            font-size: 1.2rem;
            margin-bottom: 20px;
            color: white;
        }
        
        .footer-links ul {
            list-style: none;
            padding: 0;
        }
        
        .footer-links li {
            margin-bottom: 10px;
        }
        
        .footer-links a {
            color: #adb5bd;
            text-decoration: none;
            transition: color 0.3s;
        }
        
        .footer-links a:hover {
            color: white;
        }
        
        .footer-bottom {
            text-align: center;
            padding-top: 30px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            color: #adb5bd;
        }
        
        /* Responsive Design */
        @media (max-width: 992px) {
            .hero h1 {
                font-size: 2.8rem;
            }
            
            .search-form {
                grid-template-columns: 1fr;
            }
            
            .nav-links {
                display: none;
            }
            
            .mobile-menu-btn {
                display: block;
            }
        }
        
        @media (max-width: 768px) {
            .hero h1 {
                font-size: 2.2rem;
            }
            
            .hero p {
                font-size: 1.1rem;
            }
            
            .hero-buttons, .cta-buttons {
                flex-direction: column;
                align-items: center;
            }
            
            .section-title h2 {
                font-size: 2rem;
            }
            
            .feature-card, .job-card {
                padding: 20px;
            }
        }
        
        @media (max-width: 576px) {
            .hero {
                padding: 80px 0 60px;
            }
            
            .hero h1 {
                font-size: 1.8rem;
            }
            
            .features, .job-search, .job-listings, .stats, .cta {
                margin: 20px 10px;
            }
        }
    </style>
</head>
<body>
    <!-- Header with Navigation -->
    <header>
        <div class="container">
            <nav class="navbar">
                <a href="home.jsp" class="logo">
                    <i class="fas fa-handshake"></i>CareerConnect
                </a>
                <ul class="nav-links">
                    <li><a href="home.jsp" class="active">Home</a></li>
                    <li><a href="jobs.jsp">Jobs</a></li>
                    <li><a href="career_resources.jsp">Career Resources</a></li>
                    <li><a href="user_dashboard.jsp">Dashboard</a></li>
                    <li><a href="profile.jsp" id="profileLink">Profile</a></li>
                </ul>
                <div class="auth-buttons">
                    <span class="navbar-text" id="welcomeText">Welcome, <%= user.getName() %></span>
                    <a href="logout.jsp" class="btn btn-logout">Logout</a>
                </div>
            </nav>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="hero">
        <div class="container">
            <h1>Find Your Dream Job With CareerConnect</h1>
            <p>Discover thousands of job opportunities from top companies and take the next step in your career journey</p>
            <div class="hero-buttons">
                <a href="jobs.jsp" class="btn btn-signup">Start Job Search</a>
                <a href="profile.jsp" class="btn btn-login">Update Profile</a>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features">
        <div class="container">
            <div class="section-title">
                <h2>Why Choose CareerConnect</h2>
                <p>We provide the tools and resources you need to find your perfect job match</p>
            </div>
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-search"></i>
                    </div>
                    <h3>Smart Job Search</h3>
                    <p>Advanced filters and AI-powered recommendations to find jobs that match your skills and preferences</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-building"></i>
                    </div>
                    <h3>Top Companies</h3>
                    <p>Get access to exclusive job openings from leading companies across various industries</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-file-alt"></i>
                    </div>
                    <h3>Resume Builder</h3>
                    <p>Create a professional resume that stands out to employers with our easy-to-use tools</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Job Search Section -->
    <section class="job-search">
        <div class="container">
            <div class="search-container">
                <div class="search-box">
                    <div class="search-title">
                        <h3>Find Your Dream Job</h3>
                        <p>Search from thousands of job openings</p>
                    </div>
                    <form class="search-form" action="jobs.jsp" method="get">
                        <input type="text" class="search-input" name="keywords" placeholder="Job title, skills, or company">
                        <input type="text" class="search-input" name="location" placeholder="City, state, or remote">
                        <button type="submit" class="search-btn">Search Jobs</button>
                    </form>
                    <div class="quick-filters">
                        <button class="filter-btn">Remote</button>
                        <button class="filter-btn">Full-time</button>
                        <button class="filter-btn">Part-time</button>
                        <button class="filter-btn">Internship</button>
                        <button class="filter-btn">Entry Level</button>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Job Listings Section -->
    <section class="job-listings">
        <div class="container">
            <div class="section-title">
                <h2>Featured Job Opportunities</h2>
                <p>Handpicked opportunities from top employers</p>
            </div>
            <div class="jobs-grid">
                <div class="job-card">
                    <div class="job-header">
                        <h3 class="job-title">Senior Software Engineer</h3>
                        <p class="job-company">TechSolutions Inc.</p>
                        <p class="job-location"><i class="fas fa-map-marker-alt"></i> Bangalore, India</p>
                    </div>
                    <div class="job-body">
                        <div class="job-details">
                            <div class="job-detail">
                                <span class="detail-value">5+ years</span>
                                <span class="detail-label">Experience</span>
                            </div>
                            <div class="job-detail">
                                <span class="detail-value">Full-time</span>
                                <span class="detail-label">Employment</span>
                            </div>
                            <div class="job-detail">
                                <span class="detail-value">Senior</span>
                                <span class="detail-label">Level</span>
                            </div>
                        </div>
                    </div>
                    <div class="job-footer">
                        <span class="job-salary">₹25-35 LPA</span>
                        <button class="apply-btn">Apply Now</button>
                    </div>
                </div>
                <div class="job-card">
                    <div class="job-header">
                        <h3 class="job-title">Product Manager</h3>
                        <p class="job-company">InnovateTech</p>
                        <p class="job-location"><i class="fas fa-map-marker-alt"></i> Hyderabad, India</p>
                    </div>
                    <div class="job-body">
                        <div class="job-details">
                            <div class="job-detail">
                                <span class="detail-value">4+ years</span>
                                <span class="detail-label">Experience</span>
                            </div>
                            <div class="job-detail">
                                <span class="detail-value">Full-time</span>
                                <span class="detail-label">Employment</span>
                            </div>
                            <div class="job-detail">
                                <span class="detail-value">Mid-level</span>
                                <span class="detail-label">Level</span>
                            </div>
                        </div>
                    </div>
                    <div class="job-footer">
                        <span class="job-salary">₹20-30 LPA</span>
                        <button class="apply-btn">Apply Now</button>
                    </div>
                </div>
                <div class="job-card">
                    <div class="job-header">
                        <h3 class="job-title">UX/UI Designer</h3>
                        <p class="job-company">CreativeMinds</p>
                        <p class="job-location"><i class="fas fa-map-marker-alt"></i> Remote</p>
                    </div>
                    <div class="job-body">
                        <div class="job-details">
                            <div class="job-detail">
                                <span class="detail-value">3+ years</span>
                                <span class="detail-label">Experience</span>
                            </div>
                            <div class="job-detail">
                                <span class="detail-value">Contract</span>
                                <span class="detail-label">Employment</span>
                            </div>
                            <div class="job-detail">
                                <span class="detail-value">Mid-level</span>
                                <span class="detail-label">Level</span>
                            </div>
                        </div>
                    </div>
                    <div class="job-footer">
                        <span class="job-salary">₹15-25 LPA</span>
                        <button class="apply-btn">Apply Now</button>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="stats">
        <div class="container">
            <div class="stats-grid">
                <div class="stat-item">
                    <h3>50,000+</h3>
                    <p>Job Opportunities</p>
                </div>
                <div class="stat-item">
                    <h3>5,000+</h3>
                    <p>Companies</p>
                </div>
                <div class="stat-item">
                    <h3>1M+</h3>
                    <p>Job Seekers</p>
                </div>
                <div class="stat-item">
                    <h3>95%</h3>
                    <p>Success Rate</p>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="cta">
        <div class="container">
            <h2>Ready to Take the Next Step in Your Career?</h2>
            <p>Join thousands of professionals who have found their dream jobs through CareerConnect</p>
            <div class="cta-buttons">
                <a href="profile.jsp" class="btn btn-light">Create Your Profile</a>
                <a href="profile.jsp" class="btn btn-outline-light">Upload Your Resume</a>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="footer-grid">
                <div class="footer-brand">
                    <h3>CareerConnect</h3>
                    <p>Connecting talent with opportunity. Find your dream job with our advanced job search platform.</p>
                    <div class="social-links">
                        <a href="#"><i class="fab fa-facebook-f"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-linkedin-in"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                    </div>
                </div>
                <div class="footer-links">
                    <h4>For Job Seekers</h4>
                    <ul>
                        <li><a href="jobs.jsp">Browse Jobs</a></li>
                        <li><a href="career_resources.jsp">Career Resources</a></li>
                        <li><a href="profile.jsp">Resume Builder</a></li>
                        <li><a href="profile.jsp">Job Alerts</a></li>
                    </ul>
                </div>
                <div class="footer-links">
                    <h4>For Employers</h4>
                    <ul>
                        <li><a href="#">Post a Job</a></li>
                        <li><a href="#">Search Resumes</a></li>
                        <li><a href="#">Recruiting Solutions</a></li>
                        <li><a href="#">Pricing</a></li>
                    </ul>
                </div>
                <div class="footer-links">
                    <h4>Company</h4>
                    <ul>
                        <li><a href="#">About Us</a></li>
                        <li><a href="#">Contact</a></li>
                        <li><a href="#">Privacy Policy</a></li>
                        <li><a href="#">Terms of Service</a></li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">
                <p>© 2023 CareerConnect. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script>
        // Simple animation for stats counting
        document.addEventListener('DOMContentLoaded', function() {
        
            const statItems = document.querySelectorAll('.stat-item h3');
            
            statItems.forEach(stat => {
                const target = parseInt(stat.textContent);
                let count = 0;
                const duration = 2000;
                const increment = target / (duration / 16);
                
                const updateCount = () => {
                    if (count < target) {
                        count += increment;
                        stat.textContent = Math.round(count) + '+';
                        setTimeout(updateCount, 16);
                    } else {
                        stat.textContent = target + '+';
                    }
                };
                
                updateCount();
            });
        	const userName = '<%= user.getName() %>';
            document.getElementById('profileLink').href = 'profile.jsp?name=' + encodeURIComponent(userName);
        });
        
    </script>
</body>
</html>