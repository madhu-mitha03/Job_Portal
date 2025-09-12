<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employer Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        :root {
            --primary: #2a9d8f;
            --secondary: #6c757d;
            --success: #4cc9a4;
            --info: #4895ef;
            --warning: #f7b801;
            --danger: #f72585;
            --light: #f8f9fa;
            --dark: #212529;
            --background: #f9fafb;
            --card-bg: #ffffff;
            --text-primary: #2d3748;
            --text-secondary: #718096;
        }
        
        body {
            background-color: var(--background);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: var(--text-primary);
        }
        
        .navbar {
            background: linear-gradient(120deg, #2a9d8f, #3ab7a8);
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .navbar-brand {
            font-weight: 700;
            color: #fff !important;
        }
        
        .dashboard-card {
            border-radius: 12px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.04);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border: none;
            margin-bottom: 20px;
            background-color: var(--card-bg);
        }
        
        .dashboard-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.06);
        }
        
        .card-icon {
            font-size: 1.8rem;
            opacity: 0.9;
            color: var(--primary);
        }
        
        .stat-number {
            font-size: 1.8rem;
            font-weight: 600;
            color: var(--primary);
        }
        
        .quick-action-btn {
            padding: 12px 15px;
            border-radius: 10px;
            font-weight: 500;
            transition: all 0.2s ease;
            background-color: white;
            border: 1px solid #e2e8f0;
            color: var(--text-primary);
            text-align: center;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100%;
        }
        
        .quick-action-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.08);
            background-color: #f7f9fc;
            color: var(--primary);
            text-decoration: none;
        }
        
        .quick-action-btn i {
            font-size: 1.2rem;
            margin-bottom: 8px;
        }
        
        .section-title {
            padding-left: 12px;
            margin-bottom: 20px;
            font-weight: 600;
            color: var(--text-primary);
            border-left: 4px solid var(--primary);
        }
        
        .recent-item {
            border-left: 3px solid transparent;
            transition: all 0.2s ease;
            padding: 15px;
            border-bottom: 1px solid #edf2f7;
        }
        
        .recent-item:hover {
            border-left-color: var(--primary);
            background-color: #f8fafc;
        }
        
        .status-badge {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
        }
        
        .bg-pending {
            background-color: #fff3cd;
            color: #856404;
        }
        
        .bg-reviewed {
            background-color: #cce7ff;
            color: #004085;
        }
        
        .bg-hired {
            background-color: #d4edda;
            color: #155724;
        }
        
        .bg-active {
            background-color: #d4edda;
            color: #155724;
        }
        
        .bg-closed {
            background-color: #f8d7da;
            color: #721c24;
        }
        
        .card-header {
            background-color: white;
            border-bottom: 1px solid #e2e8f0;
        }
        
        .welcome-header {
            background: linear-gradient(120deg, #2a9d8f, #3ab7a8);
            color: white;
            border-radius: 0 0 20px 20px;
            padding: 20px 0 30px 0;
            margin-bottom: -40px;
        }
        
        .stat-card {
            text-align: center;
            padding: 20px 15px;
        }
        
        .stat-card .card-icon {
            margin-bottom: 15px;
        }
        
        .stat-label {
            color: var(--text-secondary);
            font-size: 0.9rem;
            margin-bottom: 5px;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="employer_dashboard.jsp">
                <i class="fas fa-briefcase me-2"></i>JobPortal Employer
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarContent">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item"><a class="nav-link active" href="employer_dashboard.jsp">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="add_job.jsp">Post Job</a></li>
                    <li class="nav-item"><a class="nav-link" href="view_applicants.jsp">View Applicants</a></li>
                    <li class="nav-item"><a class="nav-link" href="manage_jobs.jsp">Manage Jobs</a></li>
                    <li class="nav-item"><a class="nav-link" href="profile.jsp">Profile</a></li>
                </ul>
                <span class="navbar-text text-white me-3">
                    <i class="fas fa-user-circle me-1"></i> Welcome, Employer Name
                </span>
                <a href="<%= request.getContextPath() %>/employer_logout" class="btn btn-outline-light btn-sm">
                    <i class="fas fa-sign-out-alt me-1"></i> Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="welcome-header">
        <div class="container text-center">
            <h2 class="mb-2">Employer Dashboard</h2>
            <p class="opacity-75">Welcome back! Here's your activity overview</p>
        </div>
    </div>

    <div class="container mt-5">
        <!-- Stats Overview Cards -->
        <div class="row mb-4">
            <div class="col-md-3 col-sm-6 mb-3">
                <div class="card dashboard-card stat-card">
                    <div class="card-body">
                        <div class="card-icon">
                            <i class="fas fa-briefcase"></i>
                        </div>
                        <h3 class="stat-number mb-0">12</h3>
                        <p class="stat-label">Total Jobs</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3 col-sm-6 mb-3">
                <div class="card dashboard-card stat-card">
                    <div class="card-body">
                        <div class="card-icon">
                            <i class="fas fa-file-alt"></i>
                        </div>
                        <h3 class="stat-number mb-0">47</h3>
                        <p class="stat-label">Applications</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3 col-sm-6 mb-3">
                <div class="card dashboard-card stat-card">
                    <div class="card-body">
                        <div class="card-icon">
                            <i class="fas fa-clock"></i>
                        </div>
                        <h3 class="stat-number mb-0">8</h3>
                        <p class="stat-label">Pending Review</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3 col-sm-6 mb-3">
                <div class="card dashboard-card stat-card">
                    <div class="card-body">
                        <div class="card-icon">
                            <i class="fas fa-user-check"></i>
                        </div>
                        <h3 class="stat-number mb-0">5</h3>
                        <p class="stat-label">Hired Candidates</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Quick Actions -->
        <div class="row mb-4">
            <div class="col-12">
                <h4 class="section-title">Quick Actions</h4>
            </div>
            <div class="col-md-3 col-6 mb-3">
                <a href="add_job.jsp" class="quick-action-btn">
                    <div>
                        <i class="fas fa-plus-circle text-primary"></i>
                        <p class="mb-0 mt-2">Post Job</p>
                    </div>
                </a>
            </div>
            <div class="col-md-3 col-6 mb-3">
                <a href="manage_jobs.jsp" class="quick-action-btn">
                    <div>
                        <i class="fas fa-tasks text-info"></i>
                        <p class="mb-0 mt-2">Manage Jobs</p>
                    </div>
                </a>
            </div>
            <div class="col-md-3 col-6 mb-3">
                <a href="view_applicants.jsp" class="quick-action-btn">
                    <div>
                        <i class="fas fa-users text-success"></i>
                        <p class="mb-0 mt-2">View Applications</p>
                    </div>
                </a>
            </div>
            <div class="col-md-3 col-6 mb-3">
                <a href="profile.jsp" class="quick-action-btn">
                    <div>
                        <i class="fas fa-cog text-warning"></i>
                        <p class="mb-0 mt-2">Profile Settings</p>
                    </div>
                </a>
            </div>
        </div>

        <div class="row">
            <!-- Recent Jobs -->
            <div class="col-lg-6 mb-4">
                <div class="card dashboard-card">
                    <div class="card-header bg-white border-0 d-flex justify-content-between align-items-center">
                        <h5 class="section-title mb-0">Recent Jobs</h5>
                        <a href="manage_jobs.jsp" class="btn btn-sm btn-outline-primary">View All</a>
                    </div>
                    <div class="card-body p-0">
                        <div class="list-group list-group-flush">
                            <div class="list-group-item recent-item">
                                <div class="d-flex w-100 justify-content-between">
                                    <h6 class="mb-1">Senior Frontend Developer</h6>
                                    <span class="status-badge bg-active">Active</span>
                                </div>
                                <p class="mb-1 text-muted small">Posted: 2 days ago · 12 applications</p>
                            </div>
                            <div class="list-group-item recent-item">
                                <div class="d-flex w-100 justify-content-between">
                                    <h6 class="mb-1">UX/UI Designer</h6>
                                    <span class="status-badge bg-active">Active</span>
                                </div>
                                <p class="mb-1 text-muted small">Posted: 1 week ago · 8 applications</p>
                            </div>
                            <div class="list-group-item recent-item">
                                <div class="d-flex w-100 justify-content-between">
                                    <h6 class="mb-1">Backend Engineer</h6>
                                    <span class="status-badge bg-closed">Closed</span>
                                </div>
                                <p class="mb-1 text-muted small">Posted: 3 weeks ago · 23 applications</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Recent Applications -->
            <div class="col-lg-6 mb-4">
                <div class="card dashboard-card">
                    <div class="card-header bg-white border-0 d-flex justify-content-between align-items-center">
                        <h5 class="section-title mb-0">Recent Applications</h5>
                        <a href="view_applicants.jsp" class="btn btn-sm btn-outline-primary">View All</a>
                    </div>
                    <div class="card-body p-0">
                        <div class="list-group list-group-flush">
                            <div class="list-group-item recent-item">
                                <div class="d-flex w-100 justify-content-between">
                                    <h6 class="mb-1">Lokesh Chary</h6>
                                    <span class="status-badge bg-pending">Pending</span>
                                </div>
                                <p class="mb-1">Senior Frontend Developer</p>
                                <small class="text-muted">Applied: Today</small>
                            </div>
                            <div class="list-group-item recent-item">
                                <div class="d-flex w-100 justify-content-between">
                                    <h6 class="mb-1">Neha Johnson</h6>
                                    <span class="status-badge bg-reviewed">Reviewed</span>
                                </div>
                                <p class="mb-1">UX/UI Designer</p>
                                <small class="text-muted">Applied: 1 day ago</small>
                            </div>
                            <div class="list-group-item recent-item">
                                <div class="d-flex w-100 justify-content-between">
                                    <h6 class="mb-1">Madhumitha</h6>
                                    <span class="status-badge bg-hired">Hired</span>
                                </div>
                                <p class="mb-1">Backend Engineer</p>
                                <small class="text-muted">Applied: 5 days ago</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>