<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Job Management</title>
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
            --dark-bg: #343a40;
        }
        
        body {
            background-color: #f5f7f9;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            color: #333;
        }
        
        .job-management-container {
            margin-left: 280px;
            padding: 30px;
            transition: margin-left 0.3s ease;
        }
        
        @media (max-width: 992px) {
            .job-management-container {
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
        
        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
            padding: 10px 20px;
            font-weight: 500;
            border-radius: 6px;
        }
        
        .btn-primary:hover {
            background-color: #2980b9;
            border-color: #2980b9;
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
        
        .icon-primary {
            background-color: rgba(52, 152, 219, 0.1);
            color: var(--primary-color);
        }
        
        .icon-success {
            background-color: rgba(46, 204, 113, 0.1);
            color: var(--success-color);
        }
        
        .icon-warning {
            background-color: rgba(243, 156, 18, 0.1);
            color: var(--warning-color);
        }
        
        .icon-danger {
            background-color: rgba(231, 76, 60, 0.1);
            color: var(--danger-color);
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
        
        .jobs-table-container {
            background-color: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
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
        
        .jobs-table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .jobs-table th {
            background-color: #f8f9fa;
            padding: 15px;
            text-align: left;
            font-weight: 600;
            color: #2c3e50;
            border-bottom: 2px solid #eaecef;
        }
        
        .jobs-table td {
            padding: 15px;
            border-bottom: 1px solid #eaecef;
            color: #34495e;
        }
        
        .jobs-table tr:hover {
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
        
        .status-expired {
            background-color: #fbe7e9;
            color: #e12d39;
        }
        
        .status-featured {
            background-color: #e8f4fd;
            color: #1a73e8;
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
        
        .btn-featured {
            background-color: #9b59b6;
            color: white;
        }
        
        .btn-action:hover {
            opacity: 0.85;
            transform: translateY(-1px);
        }
        
        .employer-info {
            display: flex;
            align-items: center;
        }
        
        .employer-avatar {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            background-color: var(--primary-color);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            margin-right: 10px;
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
        
        @media (max-width: 768px) {
            .filter-row {
                flex-direction: column;
                gap: 10px;
            }
            
            .search-box, .filter-control {
                min-width: 100%;
            }
            
            .jobs-table {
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
    
    
    
    
    
    <!-- Main Content -->
    <div class="job-management-container">
        <!-- Page Header -->
        <div class="page-header">
            <h1 class="page-title">Job Management</h1>
            <button class="btn btn-primary">
                <i class="fas fa-plus me-2"></i>Add New Job
            </button>
        </div>
        
        <!-- Filter Section -->
        <div class="filter-section">
            <div class="filter-row">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" placeholder="Search jobs...">
                </div>
                <div class="filter-control">
                    <select>
                        <option>All Statuses</option>
                        <option>Active</option>
                        <option>Pending Approval</option>
                        <option>Expired</option>
                    </select>
                </div>
                <div class="filter-control">
                    <select>
                        <option>All Types</option>
                        <option>Full-time</option>
                        <option>Part-time</option>
                        <option>Contract</option>
                        <option>Remote</option>
                    </select>
                </div>
                <div class="filter-control">
                    <select>
                        <option>All Employers</option>
                        <option>Tech Solutions Inc.</option>
                        <option>Global Marketing</option>
                        <option>Creative Studios</option>
                        <option>SalesForce Inc.</option>
                    </select>
                </div>
            </div>
        </div>
        
        <!-- Stats Cards -->
        <div class="stats-cards">
            <div class="stat-card">
                <div class="stat-icon icon-primary">
                    <i class="fas fa-briefcase"></i>
                </div>
                <div class="stat-info">
                    <h3>142</h3>
                    <p>Total Jobs</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon icon-success">
                    <i class="fas fa-check-circle"></i>
                </div>
                <div class="stat-info">
                    <h3>98</h3>
                    <p>Active Jobs</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon icon-warning">
                    <i class="fas fa-pause-circle"></i>
                </div>
                <div class="stat-info">
                    <h3>24</h3>
                    <p>Pending Approval</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon icon-danger">
                    <i class="fas fa-times-circle"></i>
                </div>
                <div class="stat-info">
                    <h3>20</h3>
                    <p>Expired Jobs</p>
                </div>
            </div>
        </div>
        
        <!-- Jobs Table -->
        <div class="jobs-table-container">
            <div class="table-header">
                <h3 class="table-title">Job Listings</h3>
                <div>
                    <button class="btn btn-sm btn-outline-secondary me-2">
                        <i class="fas fa-file-export me-1"></i>Export
                    </button>
                    <button class="btn btn-sm btn-outline-secondary">
                        <i class="fas fa-filter me-1"></i>Filter
                    </button>
                </div>
            </div>
            
            <table class="jobs-table">
                <thead>
                    <tr>
                        <th>Job Title</th>
                        <th>Employer</th>
                        <th>Type</th>
                        <th>Applications</th>
                        <th>Status</th>
                        <th>Posted Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>Senior Web Developer</td>
                        <td class="employer-info">
                            <div class="employer-avatar">TS</div>
                            Tech Solutions Inc.
                        </td>
                        <td>Full-time</td>
                        <td>42</td>
                        <td><span class="status-badge status-active">Active</span></td>
                        <td>Aug 15, 2023</td>
                        <td>
                            <div class="action-buttons">
                                <button class="btn-action btn-view" title="View"><i class="fas fa-eye"></i></button>
                                <button class="btn-action btn-edit" title="Edit"><i class="fas fa-edit"></i></button>
                                <button class="btn-action btn-featured" title="Mark as Featured"><i class="fas fa-star"></i></button>
                                <button class="btn-action btn-delete" title="Delete"><i class="fas fa-trash"></i></button>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td>Marketing Manager</td>
                        <td class="employer-info">
                            <div class="employer-avatar">GM</div>
                            Global Marketing
                        </td>
                        <td>Full-time</td>
                        <td>35</td>
                        <td><span class="status-badge status-featured">Featured</span></td>
                        <td>Aug 18, 2023</td>
                        <td>
                            <div class="action-buttons">
                                <button class="btn-action btn-view" title="View"><i class="fas fa-eye"></i></button>
                                <button class="btn-action btn-edit" title="Edit"><i class="fas fa-edit"></i></button>
                                <button class="btn-action btn-featured" title="Remove Featured"><i class="fas fa-star-half-alt"></i></button>
                                <button class="btn-action btn-delete" title="Delete"><i class="fas fa-trash"></i></button>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td>UI/UX Designer</td>
                        <td class="employer-info">
                            <div class="employer-avatar">CS</div>
                            Creative Studios
                        </td>
                        <td>Remote</td>
                        <td>28</td>
                        <td><span class="status-badge status-pending">Pending Approval</span></td>
                        <td>Aug 20, 2023</td>
                        <td>
                            <div class="action-buttons">
                                <button class="btn-action btn-view" title="View"><i class="fas fa-eye"></i></button>
                                <button class="btn-action btn-approve" title="Approve"><i class="fas fa-check"></i></button>
                                <button class="btn-action btn-reject" title="Reject"><i class="fas fa-times"></i></button>
                                <button class="btn-action btn-delete" title="Delete"><i class="fas fa-trash"></i></button>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td>Sales Representative</td>
                        <td class="employer-info">
                            <div class="employer-avatar">SF</div>
                            SalesForce Inc.
                        </td>
                        <td>Part-time</td>
                        <td>19</td>
                        <td><span class="status-badge status-active">Active</span></td>
                        <td>Aug 22, 2023</td>
                        <td>
                            <div class="action-buttons">
                                <button class="btn-action btn-view" title="View"><i class="fas fa-eye"></i></button>
                                <button class="btn-action btn-edit" title="Edit"><i class="fas fa-edit"></i></button>
                                <button class="btn-action btn-featured" title="Mark as Featured"><i class="fas fa-star"></i></button>
                                <button class="btn-action btn-delete" title="Delete"><i class="fas fa-trash"></i></button>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td>Data Analyst</td>
                        <td class="employer-info">
                            <div class="employer-avatar">DI</div>
                            Data Insights Co.
                        </td>
                        <td>Contract</td>
                        <td>31</td>
                        <td><span class="status-badge status-expired">Expired</span></td>
                        <td>Jul 30, 2023</td>
                        <td>
                            <div class="action-buttons">
                                <button class="btn-action btn-view" title="View"><i class="fas fa-eye"></i></button>
                                <button class="btn-action btn-edit" title="Edit"><i class="fas fa-edit"></i></button>
                                <button class="btn-action btn-delete" title="Delete"><i class="fas fa-trash"></i></button>
                            </div>
                        </td>
                    </tr>
                </tbody>
            </table>
            
            <div class="pagination-container">
                <div class="pagination-info">
                    Showing 1 to 5 of 142 entries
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
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>