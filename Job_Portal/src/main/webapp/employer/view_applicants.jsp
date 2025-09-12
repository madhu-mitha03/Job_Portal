<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Applications</title>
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
        
        .section-title {
            padding-left: 12px;
            margin-bottom: 20px;
            font-weight: 600;
            color: var(--text-primary);
            border-left: 4px solid var(--primary);
        }
        
        .status-badge {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
        }
        
        .bg-new {
            background-color: #cce7ff;
            color: #004085;
        }
        
        .bg-reviewed {
            background-color: #e8f4ff;
            color: #0066cc;
        }
        
        .bg-shortlisted {
            background-color: #d4edda;
            color: #155724;
        }
        
        .bg-rejected {
            background-color: #f8d7da;
            color: #721c24;
        }
        
        .application-item {
            border-left: 3px solid transparent;
            transition: all 0.2s ease;
            padding: 15px;
            border-bottom: 1px solid #edf2f7;
        }
        
        .application-item:hover {
            border-left-color: var(--primary);
            background-color: #f8fafc;
        }
        
        .filter-btn {
            border-radius: 20px;
            padding: 5px 15px;
            margin: 0 5px 5px 0;
            font-size: 0.85rem;
        }
        
        .resume-btn {
            background-color: #e8f4ff;
            color: #0066cc;
            border: none;
            border-radius: 20px;
            padding: 5px 15px;
            font-size: 0.85rem;
        }
        
        .resume-btn:hover {
            background-color: #cce7ff;
        }
        
        .dropdown-menu {
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            border: none;
            padding: 10px;
        }
        
        .dropdown-item {
            border-radius: 5px;
            padding: 8px 12px;
            margin: 2px 0;
        }
        
        .dropdown-item:hover {
            background-color: #f0f8ff;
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
                    <li class="nav-item"><a class="nav-link" href="employer_dashboard.jsp">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="add_job.jsp">Post Job</a></li>
                    <li class="nav-item"><a class="nav-link active" href="view_applications.jsp">View Applicants</a></li>
                    <li class="nav-item"><a class="nav-link" href="profile.jsp">Profile</a></li>
                </ul>
                <span class="navbar-text text-white me-3">
                    <i class="fas fa-user-circle me-1"></i> Welcome, Employer Name
                </span>
                <a href="#" class="btn btn-outline-light btn-sm">
                    <i class="fas fa-sign-out-alt me-1"></i> Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="row mb-4">
            <div class="col-12">
                <h2 class="section-title">Job Applications</h2>
                <p class="text-muted">Manage applications for your job postings</p>
            </div>
        </div>

        <!-- Job Selector -->
        <div class="row mb-4">
            <div class="col-12">
                <div class="card dashboard-card">
                    <div class="card-body">
                        <h5 class="card-title mb-3">Select Job</h5>
                        <div class="row">
                            <div class="col-md-6">
                                <select class="form-select" id="jobSelect">
                                    <option selected>Senior Frontend Developer</option>
                                    <option>UX/UI Designer</option>
                                    <option>Backend Engineer</option>
                                    <option>Product Manager</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <div class="d-flex flex-wrap">
                                    <button class="btn btn-outline-primary filter-btn active">All</button>
                                    <button class="btn btn-outline-primary filter-btn">New</button>
                                    <button class="btn btn-outline-primary filter-btn">Reviewed</button>
                                    <button class="btn btn-outline-primary filter-btn">Shortlisted</button>
                                    <button class="btn btn-outline-primary filter-btn">Rejected</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Applications List -->
        <div class="row">
            <div class="col-12">
                <div class="card dashboard-card">
                    <div class="card-header bg-white border-0 d-flex justify-content-between align-items-center">
                        <h5 class="section-title mb-0">Applications for Senior Frontend Developer</h5>
                        <span class="badge bg-primary rounded-pill">8 applications</span>
                    </div>
                    <div class="card-body p-0">
                        <!-- Application Item -->
                        <div class="application-item">
                            <div class="d-md-flex justify-content-between align-items-start">
                                <div class="flex-grow-1">
                                    <h5 class="mb-1">Michael Chen</h5>
                                    <p class="mb-2 text-muted">michael.chen@example.com � +1 (555) 123-4567</p>
                                    <p class="mb-2">Applied: 2 days ago</p>
                                    <button class="btn resume-btn">
                                        <i class="fas fa-file-pdf me-1"></i> View Resume
                                    </button>
                                </div>
                                <div class="d-flex align-items-center mt-2 mt-md-0">
                                    <span class="status-badge bg-new me-3">New</span>
                                    <div class="dropdown">
                                        <button class="btn btn-sm btn-outline-secondary dropdown-toggle" type="button" data-bs-toggle="dropdown">
                                            Change Status
                                        </button>
                                        <ul class="dropdown-menu">
                                            <li><a class="dropdown-item" href="#">Mark as Reviewed</a></li>
                                            <li><a class="dropdown-item" href="#">Shortlist</a></li>
                                            <li><a class="dropdown-item text-danger" href="#">Reject</a></li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                        <!-- Application Item -->
                        <div class="application-item">
                            <div class="d-md-flex justify-content-between align-items-start">
                                <div class="flex-grow-1">
                                    <h5 class="mb-1">Sarah Johnson</h5>
                                    <p class="mb-2 text-muted">sarah.j@example.com � +1 (555) 987-6543</p>
                                    <p class="mb-2">Applied: 3 days ago</p>
                                    <button class="btn resume-btn">
                                        <i class="fas fa-file-pdf me-1"></i> View Resume
                                    </button>
                                </div>
                                <div class="d-flex align-items-center mt-2 mt-md-0">
                                    <span class="status-badge bg-reviewed me-3">Reviewed</span>
                                    <div class="dropdown">
                                        <button class="btn btn-sm btn-outline-secondary dropdown-toggle" type="button" data-bs-toggle="dropdown">
                                            Change Status
                                        </button>
                                        <ul class="dropdown-menu">
                                            <li><a class="dropdown-item" href="#">Mark as New</a></li>
                                            <li><a class="dropdown-item" href="#">Shortlist</a></li>
                                            <li><a class="dropdown-item text-danger" href="#">Reject</a></li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                        <!-- Application Item -->
                        <div class="application-item">
                            <div class="d-md-flex justify-content-between align-items-start">
                                <div class="flex-grow-1">
                                    <h5 class="mb-1">David Wilson</h5>
                                    <p class="mb-2 text-muted">david.wilson@example.com � +1 (555) 456-7890</p>
                                    <p class="mb-2">Applied: 4 days ago</p>
                                    <button class="btn resume-btn">
                                        <i class="fas fa-file-pdf me-1"></i> View Resume
                                    </button>
                                    <button class="btn resume-btn ms-2">
                                        <i class="fas fa-linkedin me-1"></i> LinkedIn
                                    </button>
                                </div>
                                <div class="d-flex align-items-center mt-2 mt-md-0">
                                    <span class="status-badge bg-shortlisted me-3">Shortlisted</span>
                                    <div class="dropdown">
                                        <button class="btn btn-sm btn-outline-secondary dropdown-toggle" type="button" data-bs-toggle="dropdown">
                                            Change Status
                                        </button>
                                        <ul class="dropdown-menu">
                                            <li><a class="dropdown-item" href="#">Mark as New</a></li>
                                            <li><a class="dropdown-item" href="#">Mark as Reviewed</a></li>
                                            <li><a class="dropdown-item text-danger" href="#">Reject</a></li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                        <!-- Application Item -->
                        <div class="application-item">
                            <div class="d-md-flex justify-content-between align-items-start">
                                <div class="flex-grow-1">
                                    <h5 class="mb-1">Emily Rodriguez</h5>
                                    <p class="mb-2 text-muted">emily.r@example.com � +1 (555) 234-5678</p>
                                    <p class="mb-2">Applied: 5 days ago</p>
                                    <button class="btn resume-btn">
                                        <i class="fas fa-file-pdf me-1"></i> View Resume
                                    </button>
                                </div>
                                <div class="d-flex align-items-center mt-2 mt-md-0">
                                    <span class="status-badge bg-rejected me-3">Rejected</span>
                                    <div class="dropdown">
                                        <button class="btn btn-sm btn-outline-secondary dropdown-toggle" type="button" data-bs-toggle="dropdown">
                                            Change Status
                                        </button>
                                        <ul class="dropdown-menu">
                                            <li><a class="dropdown-item" href="#">Mark as New</a></li>
                                            <li><a class="dropdown-item" href="#">Mark as Reviewed</a></li>
                                            <li><a class="dropdown-item" href="#">Shortlist</a></li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="card-footer bg-white border-0">
                        <nav aria-label="Application pagination">
                            <ul class="pagination justify-content-center mb-0">
                                <li class="page-item disabled">
                                    <a class="page-link" href="#">Previous</a>
                                </li>
                                <li class="page-item active"><a class="page-link" href="#">1</a></li>
                                <li class="page-item"><a class="page-link" href="#">2</a></li>
                                <li class="page-item">
                                    <a class="page-link" href="#">Next</a>
                                </li>
                            </ul>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Simple JavaScript for filter buttons
        document.querySelectorAll('.filter-btn').forEach(button => {
            button.addEventListener('click', function() {
                document.querySelectorAll('.filter-btn').forEach(btn => {
                    btn.classList.remove('active');
                });
                this.classList.add('active');
            });
        });
        
        // Change status functionality
        document.querySelectorAll('.dropdown-item').forEach(item => {
            item.addEventListener('click', function(e) {
                e.preventDefault();
                const statusAction = this.textContent;
                const statusBadge = this.closest('.application-item').querySelector('.status-badge');
                
                if (statusAction.includes('Reviewed')) {
                    statusBadge.className = 'status-badge bg-reviewed me-3';
                    statusBadge.textContent = 'Reviewed';
                } else if (statusAction.includes('Shortlist')) {
                    statusBadge.className = 'status-badge bg-shortlisted me-3';
                    statusBadge.textContent = 'Shortlisted';
                } else if (statusAction.includes('Reject')) {
                    statusBadge.className = 'status-badge bg-rejected me-3';
                    statusBadge.textContent = 'Rejected';
                } else if (statusAction.includes('New')) {
                    statusBadge.className = 'status-badge bg-new me-3';
                    statusBadge.textContent = 'New';
                }
            });
        });
    </script>
</body>
</html>