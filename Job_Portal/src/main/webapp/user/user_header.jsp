<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.entity.User" %>
<%
    User user = (User) session.getAttribute("userobj");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
 // Refresh user data from session to ensure latest data
    User currentUser = (User) session.getAttribute("userObj");
%>
<!-- User Header Navbar -->
<head>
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
    </style>
</head>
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
                <li><a href="user_dashboard.jsp">Dashboard</a>
                <li><a href="profile.jsp">Profile</a></li>
            </ul>
            <div class="auth-buttons">
                <span class="navbar-text">Welcome,  <%= (currentUser != null) ? currentUser.getName() :user.getName() %></span>
                <a href="logout.jsp" class="btn btn-logout">Logout</a>
            </div>
        </nav>
    </div>
</header>