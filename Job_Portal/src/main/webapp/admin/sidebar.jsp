<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="com.entity.User" %>
<%@ page session="true" %>
<%
    
    // Get current page for active menu highlighting
    String currentPage = request.getRequestURI();
    currentPage = currentPage.substring(currentPage.lastIndexOf("/") + 1);
%>

<!-- Sidebar -->
< <div class="sidebar" id="sidebar">
    <h2>
    Admin Panel
    </h2>   
    <ul>  
    
  
    
    
        <li><a href="admin_dashboard.jsp" class="<%= currentPage.equals("admin_dashboard.jsp") ? "active" : "" %>"><i class="fas fa-tachometer-alt"></i> <span>Dashboard</span></a></li>
        <li><a href="user_management.jsp" class="<%= currentPage.equals("user_management.jsp") ? "active" : "" %>"><i class="fas fa-users"></i> <span>User Management</span></a></li>
        <li><a href="job_management.jsp" class="<%= currentPage.equals("job_management.jsp") ? "active" : "" %>"><i class="fas fa-briefcase"></i> <span>Job Management</span></a></li>
        <li><a href="applications.jsp" class="<%= currentPage.equals("applications.jsp") ? "active" : "" %>"><i class="fas fa-file-alt"></i> <span>Applications</span></a></li>
        <li><a href="cms.jsp" class="<%= currentPage.equals("cms.jsp") ? "active" : "" %>"><i class="fas fa-edit"></i> <span>CMS / Content</span></a></li>
        <li><a href="category_mgmt.jsp" class="<%= currentPage.equals("category_mgmt.jsp") ? "active" : "" %>"><i class="fas fa-layer-group"></i> <span>Category Mgmt</span></a></li>
        <li><a href="reports.jsp" class="<%= currentPage.equals("reports.jsp") ? "active" : "" %>"><i class="fas fa-chart-bar"></i> <span>Reports</span></a></li>
        <li><a href="payments.jsp" class="<%= currentPage.equals("payments.jsp") ? "active" : "" %>"><i class="fas fa-credit-card"></i> <span>Payments & Plans</span></a></li>
        <li><a href="settings.jsp" class="<%= currentPage.equals("settings.jsp") ? "active" : "" %>"><i class="fas fa-cog"></i> <span>Settings</span></a></li>
        <li><a href="notifications.jsp" class="<%= currentPage.equals("notifications.jsp") ? "active" : "" %>"><i class="fas fa-bell"></i> <span>Notifications</span></a></li>
        <li><a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> <span>Logout</span></a></li>
    </ul>
</div>

    

    
     

       


<style>
/* Sidebar Styling */
.sidebar {
    width: 280px;
    height: 100vh;
    background: linear-gradient(180deg, #2c3e50 0%, #1a2530 100%);
    color: white;
    position: fixed;
    top: 0;
    left: 0;
    overflow-y: auto;
    transition: all 0.3s ease;
    z-index: 1000;
    box-shadow: 3px 0 15px rgba(0, 0, 0, 0.2);
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.sidebar h2 {
    font-size: 1.5rem;
    padding: 25px 20px;
    margin: 0;
    text-align: center;
    font-weight: 600;
    color: #fff;
    background: rgba(0, 0, 0, 0.2);
    border-bottom: 1px solid rgba(255, 255, 255, 0.1);
    letter-spacing: 0.5px;
}

.sidebar ul {
    list-style: none;
    padding: 15px 0;
    margin: 0;
}

.sidebar ul li {
    margin: 5px 15px;
    position: relative;
}

.sidebar ul li a {
    display: flex;
    align-items: center;
    padding: 14px 20px;
    color: #b8c7ce;
    text-decoration: none;
    font-size: 1rem;
    transition: all 0.3s ease;
    border-radius: 8px;
    position: relative;
    overflow: hidden;
}

.sidebar ul li a::before {
    content: '';
    position: absolute;
    left: 0;
    top: 0;
    height: 100%;
    width: 4px;
    background: #4da6ff;
    opacity: 0;
    transition: opacity 0.3s ease;
}

.sidebar ul li a i {
    margin-right: 15px;
    font-size: 1.2rem;
    width: 24px;
    text-align: center;
    transition: transform 0.3s ease;
}

.sidebar ul li a span {
    flex-grow: 1;
    font-weight: 500;
}

.sidebar ul li a:hover {
    background: rgba(255, 255, 255, 0.08);
    color: #fff;
    transform: translateX(5px);
}

.sidebar ul li a:hover::before {
    opacity: 1;
}

.sidebar ul li a:hover i {
    transform: scale(1.1);
}

.sidebar ul li a.active {
    background: linear-gradient(90deg, rgba(77, 166, 255, 0.2) 0%, transparent 100%);
    color: #4da6ff;
    font-weight: 600;
}

.sidebar ul li a.active::before {
    opacity: 1;
}

/* Logout button special styling */
.sidebar ul li:last-child a {
    margin-top: 20px;
    background: rgba(231, 76, 60, 0.15);
    color: #e74c3c;
    border: 1px solid rgba(231, 76, 60, 0.3);
}

.sidebar ul li:last-child a:hover {
    background: rgba(231, 76, 60, 0.25);
    color: #fff;
}

/* Scrollbar styling */
.sidebar::-webkit-scrollbar {
    width: 6px;
}

.sidebar::-webkit-scrollbar-thumb {
    background: rgba(255, 255, 255, 0.2);
    border-radius: 3px;
}

.sidebar::-webkit-scrollbar-thumb:hover {
    background: rgba(255, 255, 255, 0.3);
}

/* Responsive Design */
@media (max-width: 992px) {
    .sidebar {
        transform: translateX(-280px);
        box-shadow: none;
    }
    
    .sidebar.mobile-visible {
        transform: translateX(0);
        box-shadow: 5px 0 25px rgba(0, 0, 0, 0.3);
    }
}

@media (max-width: 576px) {
    .sidebar {
        width: 100%;
        transform: translateX(-100%);
    }
    
    .sidebar.mobile-visible {
        transform: translateX(0);
    }
}
</style>

