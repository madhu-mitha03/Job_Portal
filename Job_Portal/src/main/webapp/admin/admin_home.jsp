<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="com.entity.User" %>
<%@ page session="true" %>
<%
    User admin = (User) session.getAttribute("userobj");
    if (admin == null || !"admin".equals(admin.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Home</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
        }
        .content {
            margin-left: 280px; /* Matches sidebar width */
            padding: 20px;
            transition: margin-left 0.3s ease-in-out;
        }
        .content.collapsed {
            margin-left: 0;
        }
        .toggle-btn {
            position: fixed;
            top: 10px;
            left: 10px;
            z-index: 1000;
            display: none;
        }
        @media (max-width: 768px) {
            .content {
                margin-left: 0;
            }
            .content.collapsed {
                margin-left: 250px;
            }
            .toggle-btn {
                display: block;
            }
        }
    </style>
</head>
<body>

    <!-- Sidebar (Included) -->
  
    <%@ include file="/admin/sidebar.jsp" %>
    
    

    <!-- Toggle Button (for mobile view) -->
    <button class="btn btn-dark toggle-btn" onclick="toggleSidebar()">☰</button>

    <!-- Main Content -->
    <div class="content" id="content">
        <h2>Welcome to Admin Panel</h2>
        <p>Welcome, <%= admin.getName() %>! Select an option from the sidebar to manage the system.</p>
    </div>

    <!-- Bootstrap JS and dependencies -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Sidebar Toggle Script -->
    <script>
        function toggleSidebar() {
            const sidebar = document.getElementById('sidebar');  // Make sure sidebar.jsp div has id="sidebar"
            const content = document.getElementById('content');
            sidebar.classList.toggle('collapsed');
            content.classList.toggle('collapsed');
        }
    </script>
</body>
</html>
