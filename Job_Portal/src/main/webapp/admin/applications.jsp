<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Job Application Management System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: #f5f7fa;
            color: #333;
            line-height: 1.6;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
            margin-left: 280px;
        }
        
        header {
            background: linear-gradient(135deg, #3498db, #2c3e50);
            color: white;
            padding: 20px 0;
            border-radius: 8px;
            margin-bottom: 30px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        
        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 20px;
            margin-left: 280px;
        }
        
        h1 {
            font-size: 28px;
            font-weight: 600;
        }
        
        .controls {
            display: flex;
            justify-content: space-between;
            margin-bottom: 25px;
            flex-wrap: wrap;
            gap: 15px;
        }
        
        .search-box {
            flex: 1;
            min-width: 300px;
            position: relative;
        }
        
        .search-box input {
            width: 100%;
            padding: 12px 20px;
            padding-left: 45px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
        }
        
        .search-box i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #7f8c8d;
        }
        
        .filter-box {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }
        
        select {
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
            background-color: white;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
            cursor: pointer;
        }
        
        .action-buttons {
            display: flex;
            gap: 10px;
        }
        
        button {
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .btn-primary {
            background-color: #3498db;
            color: white;
        }
        
        .btn-primary:hover {
            background-color: #2980b9;
        }
        
        .btn-success {
            background-color: #2ecc71;
            color: white;
        }
        
        .btn-success:hover {
            background-color: #27ae60;
        }
        
        .btn-danger {
            background-color: #e74c3c;
            color: white;
        }
        
        .btn-danger:hover {
            background-color: #c0392b;
        }
        
        .applications-table {
            background-color: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
            overflow-x: auto;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        th, td {
            padding: 16px 20px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }
        
        th {
            background-color: #f8f9fa;
            font-weight: 600;
            cursor: pointer;
        }
        
        th:hover {
            background-color: #e9ecef;
        }
        
        tr:hover {
            background-color: #f8f9fa;
        }
        
        .status {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-align: center;
            display: inline-block;
        }
        
        .status-applied {
            background-color: #e3f2fd;
            color: #1976d2;
        }
        
        .status-shortlisted {
            background-color: #e8f5e9;
            color: #388e3c;
        }
        
        .status-rejected {
            background-color: #ffebee;
            color: #d32f2f;
        }
        
        .status-hired {
            background-color: #f1f8e9;
            color: #689f38;
        }
        
        .action-cell {
            display: flex;
            gap: 8px;
        }
        
        .action-btn {
            padding: 6px 10px;
            border-radius: 4px;
            font-size: 12px;
        }
        
        .stats {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }
        
        .stat-card {
            flex: 1;
            min-width: 200px;
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            text-align: center;
        }
        
        .stat-number {
            font-size: 32px;
            font-weight: 700;
            margin: 10px 0;
        }
        
        .stat-applied {
            color: #3498db;
        }
        
        .stat-shortlisted {
            color: #2ecc71;
        }
        
        .stat-rejected {
            color: #e74c3c;
        }
        
        .stat-hired {
            color: #f39c12;
        }
        
        .pagination {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 20px;
        }
        
        .pagination button {
            padding: 8px 15px;
            background-color: #f8f9fa;
            border: 1px solid #dee2e6;
        }
        
        .pagination button.active {
            background-color: #3498db;
            color: white;
            border-color: #3498db;
        }
        
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }
            
            .controls {
                flex-direction: column;
            }
            
            .search-box {
                min-width: 100%;
            }
            
            .action-buttons {
                width: 100%;
                justify-content: center;
            }
            
            th, td {
                padding: 12px 15px;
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





    <header>
        <div class="header-content">
            <h1><i class="fas fa-tasks"></i> Application Management System</h1>
            <p>View and manage all job applications in one place</p>
        </div>
    </header>

    <div class="container">
        <div class="stats">
            <div class="stat-card">
                <h3>Total Applications</h3>
                <div class="stat-number">124</div>
                <p>All time applications</p>
            </div>
            <div class="stat-card">
                <h3>Shortlisted</h3>
                <div class="stat-number stat-shortlisted">42</div>
                <p>Currently in process</p>
            </div>
            <div class="stat-card">
                <h3>Rejected</h3>
                <div class="stat-number stat-rejected">35</div>
                <p>Not selected</p>
            </div>
            <div class="stat-card">
                <h3>Hired</h3>
                <div class="stat-number stat-hired">18</div>
                <p>Successfully placed</p>
            </div>
        </div>

        <div class="controls">
            <div class="search-box">
                <i class="fas fa-search"></i>
                <input type="text" id="searchInput" placeholder="Search by job title, employer, or candidate...">
            </div>
            
            <div class="filter-box">
                <select id="statusFilter">
                    <option value="all">All Statuses</option>
                    <option value="Applied">Applied</option>
                    <option value="Shortlisted">Shortlisted</option>
                    <option value="Rejected">Rejected</option>
                    <option value="Hired">Hired</option>
                </select>
                
                <select id="jobFilter">
                    <option value="all">All Jobs</option>
                    <option value="Developer">Developer</option>
                    <option value="Designer">Designer</option>
                    <option value="Manager">Manager</option>
                    <option value="Analyst">Analyst</option>
                </select>
            </div>
            
            <div class="action-buttons">
                <button class="btn-primary" id="exportBtn">
                    <i class="fas fa-download"></i> Export Data
                </button>
                <button class="btn-success" id="forwardBtn">
                    <i class="fas fa-share"></i> Forward to Employer
                </button>
            </div>
        </div>

        <div class="applications-table">
            <table>
                <thead>
                    <tr>
                        <th>Candidate <i class="fas fa-sort"></i></th>
                        <th>Job Title <i class="fas fa-sort"></i></th>
                        <th>Employer <i class="fas fa-sort"></i></th>
                        <th>Applied Date <i class="fas fa-sort"></i></th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>Kranthi Kumar</td>
                        <td>Senior Developer</td>
                        <td>Tech Solutions Inc.</td>
                        <td>2025-06-15</td>
                        <td><span class="status status-applied">Applied</span></td>
                        <td class="action-cell">
                            <button class="action-btn btn-primary"><i class="fas fa-eye"></i></button>
                            <button class="action-btn btn-success"><i class="fas fa-edit"></i></button>
                            <button class="action-btn btn-danger"><i class="fas fa-trash"></i></button>
                        </td>
                    </tr>
                    <tr>
                        <td>Lokesh Chary</td>
                        <td>UX Designer</td>
                        <td>Creative Designs LLC</td>
                        <td>2023-07-02</td>
                        <td><span class="status status-shortlisted">Shortlisted</span></td>
                        <td class="action-cell">
                            <button class="action-btn btn-primary"><i class="fas fa-eye"></i></button>
                            <button class="action-btn btn-success"><i class="fas fa-edit"></i></button>
                            <button class="action-btn btn-danger"><i class="fas fa-trash"></i></button>
                        </td>
                    </tr>
                    <tr>
                        <td>Neha Sana</td>
                        <td>Product Manager</td>
                        <td>Innovate Tech</td>
                        <td>2024-05-18</td>
                        <td><span class="status status-rejected">Rejected</span></td>
                        <td class="action-cell">
                            <button class="action-btn btn-primary"><i class="fas fa-eye"></i></button>
                            <button class="action-btn btn-success"><i class="fas fa-edit"></i></button>
                            <button class="action-btn btn-danger"><i class="fas fa-trash"></i></button>
                        </td>
                    </tr>
                    <tr>
                        <td>Madhu mitha</td>
                        <td>Web Developer</td>
                        <td>web solution co.</td>
                        <td>2025-07-20</td>
                        <td><span class="status status-hired">Hired</span></td>
                        <td class="action-cell">
                            <button class="action-btn btn-primary"><i class="fas fa-eye"></i></button>
                            <button class="action-btn btn-success"><i class="fas fa-edit"></i></button>
                            <button class="action-btn btn-danger"><i class="fas fa-trash"></i></button>
                        </td>
                    </tr>
                    <tr>
                        <td>Harshitha</td>
                        <td>Frontend Developer</td>
                        <td>Web Solutions Ltd.</td>
                        <td>2023-07-12</td>
                        <td><span class="status status-applied">Applied</span></td>
                        <td class="action-cell">
                            <button class="action-btn btn-primary"><i class="fas fa-eye"></i></button>
                            <button class="action-btn btn-success"><i class="fas fa-edit"></i></button>
                            <button class="action-btn btn-danger"><i class="fas fa-trash"></i></button>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="pagination">
            <button class="active">1</button>
            <button>2</button>
            <button>3</button>
            <button><i class="fas fa-chevron-right"></i></button>
        </div>
    </div>

    <script>
        // Basic search functionality
        document.getElementById('searchInput').addEventListener('keyup', function() {
            const searchText = this.value.toLowerCase();
            const rows = document.querySelectorAll('tbody tr');
            
            rows.forEach(row => {
                const text = row.textContent.toLowerCase();
                if (text.includes(searchText)) {
                    row.style.display = '';
                } else {
                    row.style.display = 'none';
                }
            });
        });
        
        // Status filter functionality
        document.getElementById('statusFilter').addEventListener('change', function() {
            const status = this.value;
            const rows = document.querySelectorAll('tbody tr');
            
            rows.forEach(row => {
                const statusCell = row.querySelector('.status').textContent;
                if (status === 'all' || statusCell === status) {
                    row.style.display = '';
                } else {
                    row.style.display = 'none';
                }
            });
        });
        
        // Export button functionality
        document.getElementById('exportBtn').addEventListener('click', function() {
            alert('Exporting application data to CSV file...');
            // In a real application, this would generate and download a CSV file
        });
        
        // Forward button functionality
        document.getElementById('forwardBtn').addEventListener('click', function() {
            alert('Forwarding selected applications to employer...');
            // In a real application, this would open a modal to select applications and employer
        });
        
        // Simple sorting functionality
        const headers = document.querySelectorAll('th');
        headers.forEach(header => {
            header.addEventListener('click', function() {
                const columnIndex = this.cellIndex;
                const table = this.closest('table');
                const tbody = table.querySelector('tbody');
                const rows = Array.from(tbody.querySelectorAll('tr'));
                
                rows.sort((a, b) => {
                    const aText = a.cells[columnIndex].textContent;
                    const bText = b.cells[columnIndex].textContent;
                    return aText.localeCompare(bText);
                });
                
                // Remove existing rows
                while (tbody.firstChild) {
                    tbody.removeChild(tbody.firstChild);
                }
                
                // Add sorted rows
                rows.forEach(row => tbody.appendChild(row));
            });
        });
    </script>
</body>
</html>