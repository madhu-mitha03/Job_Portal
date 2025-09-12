<%@ page import="java.util.List, java.sql.Connection, java.text.SimpleDateFormat" %>
<%@ page import="com.DAO.UserDAO, com.entity.User" %>
<%@ page import="com.db.DBConnect" %>
<%@ page import="java.util.*" %>


<%
    // Get DB connection directly (no need for application attribute)
    Connection conn = DBConnect.getConn();
    UserDAO dao = new UserDAO(conn);

    // Job Seekers
    List<User> jobSeekers = dao.getAllUsersByRole("JobSeeker");
    int totalJobSeekers = dao.getTotalUsers("JobSeeker");
    int activeJobSeekers = dao.getActiveUsers("JobSeeker");
    int pendingJobSeekers = dao.getPendingUsers("JobSeeker");
    int blockedJobSeekers = dao.getBlockedUsers("JobSeeker");

    // Employers
    List<User> employers = dao.getAllUsersByRole("Employer");
    int totalEmployers = dao.getTotalUsers("Employer");
    int activeEmployers = dao.getActiveUsers("Employer");
    int pendingEmployers = dao.getPendingUsers("Employer");
    int blockedEmployers = dao.getBlockedUsers("Employer");

    // Filters
    List<String> skills = dao.getAllSkills();

    // Date formatter
    SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy");
%>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #3498db;
            --secondary-color: #2c3e50;
            --success-color: #2ecc71;
            --warning-color: #f39c12;
            --danger-color: #e74c3c;
            --light-bg: #f8f9fa;
            --jobseeker-color: #3498db;
            --employer-color: #9b59b6;
        }
        
        body {
            background-color: #f5f7f9;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            color: #333;
        }
        
        .user-management-container {
            margin-left: 280px;
            padding: 30px;
            transition: margin-left 0.3s ease;
        }
        
        @media (max-width: 992px) {
            .user-management-container {
                margin-left: 0;
                padding: 20px;
            }
        }
        
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eaecef;
        }
        
        .page-title {
            color: var(--secondary-color);
            font-weight: 600;
            margin: 0;
        }
        
        .user-type-tabs {
            display: flex;
            margin-bottom: 25px;
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }
        
        .user-tab {
            flex: 1;
            padding: 15px 20px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            font-weight: 500;
        }
        
        .user-tab.active {
            color: white;
        }
        
        .jobseeker-tab.active {
            background: linear-gradient(135deg, var(--jobseeker-color), #2980b9);
        }
        
        .employer-tab.active {
            background: linear-gradient(135deg, var(--employer-color), #8e44ad);
        }
        
        .user-tab:not(.active):hover {
            background-color: #f8f9fa;
        }
        
        .filter-section {
            background-color: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 25px;
        }
        
        .filter-row {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }
        
        .search-box {
            position: relative;
            flex: 1;
            min-width: 250px;
        }
        
        .search-box input {
            width: 100%;
            padding: 12px 15px 12px 40px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            transition: all 0.3s;
        }
        
        .search-box input:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
        }
        
        .search-box i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #95a5a6;
        }
        
        .filter-control {
            flex: 1;
            min-width: 180px;
        }
        
        .filter-control select {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 6px;
            background-color: white;
            font-size: 14px;
            color: #2c3e50;
            appearance: none;
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23555' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 10px center;
            background-size: 16px;
        }
        
        .filter-control select:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
        }
        
        .stats-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            display: flex;
            align-items: center;
            transition: transform 0.3s ease;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
        }
        
        .stat-icon {
            width: 60px;
            height: 60px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            margin-right: 15px;
        }
        
        .icon-jobseeker {
            background-color: rgba(52, 152, 219, 0.1);
            color: var(--jobseeker-color);
        }
        
        .icon-employer {
            background-color: rgba(155, 89, 182, 0.1);
            color: var(--employer-color);
        }
        
        .icon-success {
            background-color: rgba(46, 204, 113, 0.1);
            color: var(--success-color);
        }
        
        .icon-warning {
            background-color: rgba(243, 156, 18, 0.1);
            color: var(--warning-color);
        }
        
        .stat-info h3 {
            margin: 0;
            font-size: 24px;
            font-weight: 600;
        }
        
        .stat-info p {
            margin: 5px 0 0;
            color: #7f8c8d;
            font-size: 14px;
        }
        
        .users-table-container {
            background-color: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 30px;
        }
        
        .table-header {
            padding: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #eaecef;
        }
        
        .table-title {
            margin: 0;
            font-weight: 600;
            color: var(--secondary-color);
        }
        
        .users-table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .users-table th {
            background-color: #f8f9fa;
            padding: 15px;
            text-align: left;
            font-weight: 600;
            color: #2c3e50;
            border-bottom: 2px solid #eaecef;
        }
        
        .users-table td {
            padding: 15px;
            border-bottom: 1px solid #eaecef;
            color: #34495e;
        }
        
        .users-table tr:hover {
            background-color: #f8f9fa;
        }
        
        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
        }
        
        .status-active {
            background-color: #e7f6ec;
            color: #0b9b4e;
        }
        
        .status-pending {
            background-color: #fef5e6;
            color: #e68a00;
        }
        
        .status-blocked {
            background-color: #fbe7e9;
            color: #e12d39;
        }
        
        .user-info {
            display: flex;
            align-items: center;
        }
        
        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: var(--primary-color);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            margin-right: 10px;
        }
        
        .action-buttons {
            display: flex;
            gap: 8px;
        }
        
        .btn-action {
            padding: 6px 10px;
            border-radius: 4px;
            border: none;
            cursor: pointer;
            font-size: 13px;
            transition: all 0.2s;
        }
        
        .btn-view {
            background-color: var(--primary-color);
            color: white;
        }
        
        .btn-edit {
            background-color: var(--warning-color);
            color: white;
        }
        
        .btn-delete {
            background-color: var(--danger-color);
            color: white;
        }
        
        .btn-approve {
            background-color: var(--success-color);
            color: white;
        }
        
        .btn-reject {
            background-color: #95a5a6;
            color: white;
        }
        
        .btn-block {
            background-color: #e74c3c;
            color: white;
        }
        
        .btn-reset {
            background-color: #9b59b6;
            color: white;
        }
        
        .btn-action:hover {
            opacity: 0.85;
            transform: translateY(-1px);
        }
        
        .pagination-container {
            padding: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .pagination-info {
            color: #7f8c8d;
            font-size: 14px;
        }
        
        .pagination {
            margin: 0;
        }
        
        .page-item.active .page-link {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .page-link {
            color: var(--secondary-color);
        }
        
        .user-content {
            display: none;
        }
        
        .user-content.active {
            display: block;
        }
        
        @media (max-width: 768px) {
            .filter-row {
                flex-direction: column;
                gap: 10px;
            }
            
            .search-box, .filter-control {
                min-width: 100%;
            }
            
            .users-table {
                display: block;
                overflow-x: auto;
            }
            
            .stats-cards {
                grid-template-columns: 1fr;
            }
            
            .action-buttons {
                flex-wrap: wrap;
            }
        }
    </style>
</head>
<body>
      
       <!-- Include Sidebar -->
    <%@ include file="sidebar.jsp" %>
    <!-- Sidebar -->
    <div class="sidebar">
        <h2>Admin Panel</h2>
        <ul>
            <li><a href="admin_dashboard.jsp"><i class="fas fa-tachometer-alt"></i> <span>Dashboard</span></a></li>
            <li><a href="user_management.jsp" class="active"><i class="fas fa-users"></i> <span>User Management</span></a></li>
            <li><a href="job_management.jsp"><i class="fas fa-briefcase"></i> <span>Job Management</span></a></li>
            <li><a href="applications.jsp"><i class="fas fa-file-alt"></i> <span>Applications</span></a></li>
            <li><a href="cms.jsp"><i class="fas fa-edit"></i> <span>CMS / Content</span></a></li>
            <li><a href="category_mgmt.jsp"><i class="fas fa-layer-group"></i> <span>Category Mgmt</span></a></li>
            <li><a href="reports.jsp"><i class="fas fa-chart-bar"></i> <span>Reports</span></a></li>
            <li><a href="payments.jsp"><i class="fas fa-credit-card"></i> <span>Payments & Plans</span></a></li>
            <li><a href="settings.jsp"><i class="fas fa-cog"></i> <span>Settings</span></a></li>
            <li><a href="notifications.jsp"><i class="fas fa-bell"></i> <span>Notifications</span></a></li>
            <li><a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> <span>Logout</span></a></li>
        </ul>
    </div>
      
      
      <div class="user-management-container">
    <div class="page-header">
        <h1 class="page-title">User Management</h1>
        <button class="btn btn-primary">
            <i class="fas fa-plus me-2"></i>Add New User
        </button>
    </div>

    <!-- User Type Tabs -->
    <div class="user-type-tabs">
        <div class="user-tab jobseeker-tab active" data-target="jobseekers">
            <i class="fas fa-user-graduate me-2"></i>Job Seekers
        </div>
        <div class="user-tab employer-tab" data-target="employers">
            <i class="fas fa-building me-2"></i>Employers
        </div>
    </div>

    <!-- Job Seekers Section -->
    <div id="jobseekers" class="user-content active">
        <!-- Filters -->
        <div class="filter-section">
            <div class="filter-row">
                <div class="search-box"><i class="fas fa-search"></i><input type="text" placeholder="Search job seekers..."></div>
                <div class="filter-control">
                    <select>
                        <option>All Statuses</option>
                        <option>Active</option>
                        <option>Pending</option>
                        <option>Blocked</option>
                    </select>
                </div>
               
                <div class="filter-control">
                    <select>
                        <option>All Skills</option>
                        <% for(String skill : skills){ %><option><%= skill %></option><% } %>
                    </select>
                </div>
            </div>
        </div>

        <!-- Stats Cards -->
        <div class="stats-cards">
            <div class="stat-card"><div class="stat-icon icon-jobseeker"><i class="fas fa-user-graduate"></i></div><div class="stat-info"><h3><%= totalJobSeekers %></h3><p>Total Job Seekers</p></div></div>
            <div class="stat-card"><div class="stat-icon icon-success"><i class="fas fa-check-circle"></i></div><div class="stat-info"><h3><%= activeJobSeekers %></h3><p>Active Job Seekers</p></div></div>
            <div class="stat-card"><div class="stat-icon icon-warning"><i class="fas fa-pause-circle"></i></div><div class="stat-info"><h3><%= pendingJobSeekers %></h3><p>Pending Approval</p></div></div>
            <div class="stat-card"><div class="stat-icon icon-warning"><i class="fas fa-ban"></i></div><div class="stat-info"><h3><%= blockedJobSeekers %></h3><p>Blocked Accounts</p></div></div>
        </div>

        <!-- Users Table -->
        <div class="users-table-container">
            <div class="table-header">
                <h3 class="table-title">Job Seekers</h3>
                <div>
                    <button class="btn btn-sm btn-outline-secondary me-2"><i class="fas fa-file-export me-1"></i>Export</button>
                    <button class="btn btn-sm btn-outline-secondary"><i class="fas fa-filter me-1"></i>Filter</button>
                </div>
            </div>

            <table class="users-table">
                <thead>
                    <tr><th>User</th><th>Email</th><th>Location</th><th>Skills</th><th>Status</th><th>Joined</th><th>Actions</th></tr>
                </thead>
                <tbody>
                    <% for(User u : jobSeekers){ %>
                    <tr>
                        <td class="user-info">
                            <div class="user-avatar"><%= u.getName()!=null&&u.getName().length()>=2?u.getName().substring(0,2).toUpperCase():"NA" %></div>
                            <%= u.getName() %>
                        </td>
                        <td><%= u.getEmail() %></td>
                        <td><%= u.getSkills() %></td>
                        <td><span class="status-badge <%= "Active".equals(u.getStatus())?"status-active":"Pending".equals(u.getStatus())?"status-pending":"status-blocked" %>"><%= u.getStatus() %></span></td>
                        <td><%= u.getJoined()!=null?sdf.format(u.getJoined()):"-" %></td>
                        <td>
                            <div class="action-buttons">
                                <button class="btn-action btn-view" title="View"><i class="fas fa-eye"></i></button>
                                <button class="btn-action btn-edit" title="Edit"><i class="fas fa-edit"></i></button>
                                <button class="btn-action btn-reset" title="Reset"><i class="fas fa-key"></i></button>
                                <% if("Pending".equals(u.getStatus())){ %>
                                    <button class="btn-action btn-approve" title="Approve"><i class="fas fa-check"></i></button>
                                    <button class="btn-action btn-reject" title="Reject"><i class="fas fa-times"></i></button>
                                <% } else if("Blocked".equals(u.getStatus())){ %>
                                    <button class="btn-action btn-approve" title="Unblock"><i class="fas fa-check"></i></button>
                                    <button class="btn-action btn-delete" title="Delete"><i class="fas fa-trash"></i></button>
                                <% } else { %>
                                    <button class="btn-action btn-block" title="Block"><i class="fas fa-ban"></i></button>
                                <% } %>
                            </div>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
       
       <div class="pagination-container">
                    <div class="pagination-info">
                        Showing 1 to 4 of 356 entries
                    </div>
                    <nav>
                        <ul class="pagination">
                            <li class="page-item disabled"><a class="page-link" href="#">Previous</a></li>
                            <li class="page-item active"><a class="page-link" href="#">1</a></li>
                            <li class="page-item"><a class="page-link" href="#">2</a></li>
                            <li class="page-item"><a class="page-link" href="#">3</a></li>
                            <li class="page-item"><a class="page-link" href="#">Next</a></li>
                        </ul>
                    </nav>
                </div>
       
    <!-- Employers Section -->
    <div id="employers" class="user-content">
        <!-- Filters -->
        <div class="filter-section">
            <div class="filter-row">
                <div class="search-box"><i class="fas fa-search"></i><input type="text" placeholder="Search employers..."></div>
                <div class="filter-control">
                    <select>
                        <option>All Statuses</option>
                        <option>Active</option>
                        <option>Pending</option>
                        <option>Blocked</option>
                    </select>
                </div>
                <div class="filter-control">
                    <select>
                        <option>All Industries</option>
                        <option>Technology</option>
                        <option>Finance</option>
                        <option>Healthcare</option>
                        <option>Education</option>
                    </select>
                </div>
                
            </div>
        </div>

        <!-- Stats Cards -->
        <div class="stats-cards">
            <div class="stat-card"><div class="stat-icon icon-employer"><i class="fas fa-building"></i></div><div class="stat-info"><h3><%= totalEmployers %></h3><p>Total Employers</p></div></div>
            <div class="stat-card"><div class="stat-icon icon-success"><i class="fas fa-check-circle"></i></div><div class="stat-info"><h3><%= activeEmployers %></h3><p>Verified Employers</p></div></div>
            <div class="stat-card"><div class="stat-icon icon-warning"><i class="fas fa-pause-circle"></i></div><div class="stat-info"><h3><%= pendingEmployers %></h3><p>Pending Verification</p></div></div>
            <div class="stat-card"><div class="stat-icon icon-warning"><i class="fas fa-ban"></i></div><div class="stat-info"><h3><%= blockedEmployers %></h3><p>Blocked Companies</p></div></div>
        </div>

        <!-- Users Table -->
        <div class="users-table-container">
            <div class="table-header">
                <h3 class="table-title">Employers</h3>
                <div>
                    <button class="btn btn-sm btn-outline-secondary me-2"><i class="fas fa-file-export me-1"></i>Export</button>
                    <button class="btn btn-sm btn-outline-secondary"><i class="fas fa-filter me-1"></i>Filter</button>
                </div>
            </div>

            <table class="users-table">
                <thead>
                    <tr><th>Company</th><th>Email</th><th>Industry</th><th>Jobs Posted</th><th>Status</th><th>Joined</th><th>Actions</th></tr>
                </thead>
                <tbody>
                    <% for(User u : employers){ %>
                    <tr>
                        <td class="user-info">
                            <div class="user-avatar"><%= u.getName()!=null&&u.getName().length()>=2?u.getName().substring(0,2).toUpperCase():"NA" %></div>
                            <%= u.getName() %>
                        </td>
                        <td><%= u.getEmail() %></td>
                        <td><%= u.getIndustry() %></td>
                        <td><%= u.getJobsPosted() %></td>
                        <td><span class="status-badge <%= "Active".equals(u.getStatus())?"status-active":"Pending".equals(u.getStatus())?"status-pending":"status-blocked" %>"><%= u.getStatus() %></span></td>
                        <td><%= u.getJoined() != null ? sdf.format(u.getJoined()) : "-" %></td>
                        
                        <td>
                            <div class="action-buttons">
                                <button class="btn-action btn-view" title="View"><i class="fas fa-eye"></i></button>
                                <button class="btn-action btn-edit" title="Edit"><i class="fas fa-edit"></i></button>
                                <% if("Pending".equals(u.getStatus())){ %>
                                    <button class="btn-action btn-approve" title="Approve"><i class="fas fa-check"></i></button>
                                    <button class="btn-action btn-reject" title="Reject"><i class="fas fa-times"></i></button>
                                <% } else if("Blocked".equals(u.getStatus())){ %>
                                    <button class="btn-action btn-approve" title="Unblock"><i class="fas fa-check"></i></button>
                                    <button class="btn-action btn-delete" title="Delete"><i class="fas fa-trash"></i></button>
                                <% } else { %>
                                    <button class="btn-action btn-block" title="Block"><i class="fas fa-ban"></i></button>
                                <% } %>
                            </div>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
       
      
</div>

<script>
document.querySelectorAll('.user-tab').forEach(tab=>{
    tab.addEventListener('click',()=>{
        document.querySelectorAll('.user-tab').forEach(t=>t.classList.remove('active'));
        tab.classList.add('active');
        document.querySelectorAll('.user-content').forEach(c=>c.classList.remove('active'));
        document.getElementById(tab.getAttribute('data-target')).classList.add('active');
    });
});
</script>
      
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>