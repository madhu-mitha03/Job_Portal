<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reports & Analytics Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
            margin-left: 280px;
        }
        
        header {
            background: linear-gradient(135deg, #2c3e50 0%, #4ca1af 100%);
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
        
        .date-filter {
            display: flex;
            gap: 10px;
            align-items: center;
            background: rgba(255, 255, 255, 0.2);
            padding: 10px 15px;
            border-radius: 6px;
        }
        
        .date-filter select, .date-filter input {
            padding: 8px 12px;
            border: none;
            border-radius: 4px;
        }
        
        .tabs {
            display: flex;
            background: white;
            border-radius: 8px;
            overflow: hidden;
            margin-bottom: 25px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
        
        .tab {
            padding: 15px 25px;
            cursor: pointer;
            text-align: center;
            flex: 1;
            transition: all 0.3s ease;
            font-weight: 600;
        }
        
        .tab.active {
            background: #2c3e50;
            color: white;
        }
        
        .tab:hover:not(.active) {
            background: #f0f0f0;
        }
        
        .tab-content {
            display: none;
        }
        
        .tab-content.active {
            display: block;
        }
        
        .card {
            background: white;
            border-radius: 8px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
        
        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        
        h2 {
            font-size: 22px;
            color: #2d3748;
        }
        
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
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
            background-color: #27ae60;
            color: white;
        }
        
        .btn-success:hover {
            background-color: #219653;
        }
        
        .btn-danger {
            background-color: #e74c3c;
            color: white;
        }
        
        .btn-danger:hover {
            background-color: #c0392b;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }
        
        th {
            background-color: #f8f9fa;
            font-weight: 600;
            color: #2d3748;
        }
        
        tr:hover {
            background-color: #f8f9fa;
        }
        
        .stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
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
            color: #f39c12;
        }
        
        .stat-rejected {
            color: #e74c3c;
        }
        
        .stat-hired {
            color: #27ae60;
        }
        
        .chart-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(500px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .chart-card {
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
        
        .chart {
            position: relative;
            height: 300px;
            width: 100%;
        }
        
        .data-table {
            overflow-x: auto;
        }
        
        .export-options {
            display: flex;
            gap: 15px;
            margin-top: 20px;
        }
        
        .progress-bar {
            height: 10px;
            background: #f0f0f0;
            border-radius: 5px;
            overflow: hidden;
            margin-top: 5px;
        }
        
        .progress {
            height: 100%;
            border-radius: 5px;
        }
        
        .progress-success {
            background: #27ae60;
        }
        
        .progress-warning {
            background: #f39c12;
        }
        
        .progress-danger {
            background: #e74c3c;
        }
        
        @media (max-width: 768px) {
            .tabs {
                flex-direction: column;
            }
            
            .chart-container {
                grid-template-columns: 1fr;
            }
            
            .header-content {
                flex-direction: column;
                gap: 15px;
                
            }
            
            .date-filter {
                width: 100%;
                justify-content: center;
            }
.tab-content {
    display: none;
}
.tab-content.active {
    display: block;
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
            <li><a href="category_management.jsp"><i class="fas fa-layer-group"></i> <span>Category Management</span></a></li>
            <li><a href="reports.jsp"><i class="fas fa-chart-bar"></i> <span>Reports</span></a></li>
            <li><a href="payments.jsp"><i class="fas fa-credit-card"></i> <span>Payments & Plans</span></a></li>
            <li><a href="settings.jsp"><i class="fas fa-cog"></i> <span>Settings</span></a></li>
            <li><a href="notifications.jsp"><i class="fas fa-bell"></i> <span>Notifications</span></a></li>
            <li><a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> <span>Logout</span></a></li>
        </ul>
    </div>
      




    <header>
        <div class="header-content">
            <h1><i class="fas fa-chart-line"></i> Reports & Analytics Dashboard</h1>
            <div class="date-filter">
                <span>Time Period:</span>
                <select id="timePeriod">
                    <option value="7">Last 7 Days</option>
                    <option value="30" selected>Last 30 Days</option>
                    <option value="90">Last Quarter</option>
                    <option value="365">Last Year</option>
                    <option value="custom">Custom Range</option>
                </select>
                <input type="date" id="startDate" value="2023-06-01">
                <span>to</span>
                <input type="date" id="endDate" value="2023-07-31">
            </div>
        </div>
    </header>

    <div class="container">
        <div class="tabs">
            <div class="tab active" data-tab="overview">Overview</div>
            <div class="tab" data-tab="users">User Reports</div>
            <div class="tab" data-tab="jobs">Job Reports</div>
            <div class="tab" data-tab="applications">Application Reports</div>
        </div>

        <!-- Overview Tab -->
        <div class="tab-content active" id="overview-tab">
            <div class="stats">
                <div class="stat-card">
                    <h3>Total Users</h3>
                    <div class="stat-number">5,842</div>
                    <p>+12% from last month</p>
                </div>
                <div class="stat-card">
                    <h3>Job Posts</h3>
                    <div class="stat-number">1,247</div>
                    <p>+8% from last month</p>
                </div>
                <div class="stat-card">
                    <h3>Applications</h3>
                    <div class="stat-number">8,962</div>
                    <p>+15% from last month</p>
                </div>
                <div class="stat-card">
                    <h3>Hiring Rate</h3>
                    <div class="stat-number">18.5%</div>
                    <p>+2.3% from last month</p>
                </div>
            </div>

            <div class="chart-container">
                <div class="chart-card">
                    <h2>User Registration Trend</h2>
                    <div class="chart">
                        <canvas id="userGrowthChart"></canvas>
                    </div>
                </div>
                <div class="chart-card">
                    <h2>Job Statistics</h2>
                    <div class="chart">
                        <canvas id="jobStatsChart"></canvas>
                    </div>
                </div>
            </div>

            <div class="chart-container">
                <div class="chart-card">
                    <h2>Application Status Distribution</h2>
                    <div class="chart">
                        <canvas id="applicationPieChart"></canvas>
                    </div>
                </div>
                <div class="chart-card">
                    <h2>Top Job Categories</h2>
                    <div class="chart">
                        <canvas id="categoryChart"></canvas>
                    </div>
                </div>
            </div>
        </div>

        <!-- User Reports Tab -->
        <div class="tab-content" id="users-tab">
            <div class="card">
                <div class="card-header">
                    <h2>User Registration Reports</h2>
                    <div class="export-options">
                        <button class="btn btn-primary"><i class="fas fa-file-excel"></i> Export to Excel</button>
                        <button class="btn btn-danger"><i class="fas fa-file-pdf"></i> Export to PDF</button>
                    </div>
                </div>
                <div class="chart">
                    <canvas id="userRegistrationChart"></canvas>
                </div>
                
                <div class="data-table">
                    <table>
                        <thead>
                            <tr>
                                <th>Date</th>
                                <th>Job Seekers</th>
                                <th>Employers</th>
                                <th>Total</th>
                                <th>Growth Rate</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>July 2023</td>
                                <td>524</td>
                                <td>42</td>
                                <td>566</td>
                                <td>+12.4%</td>
                            </tr>
                            <tr>
                                <td>June 2023</td>
                                <td>467</td>
                                <td>38</td>
                                <td>505</td>
                                <td>+8.6%</td>
                            </tr>
                            <tr>
                                <td>May 2023</td>
                                <td>432</td>
                                <td>35</td>
                                <td>467</td>
                                <td>+7.2%</td>
                            </tr>
                            <tr>
                                <td>April 2023</td>
                                <td>402</td>
                                <td>32</td>
                                <td>434</td>
                                <td>+5.8%</td>
                            </tr>
                            <tr>
                                <td>March 2023</td>
                                <td>381</td>
                                <td>30</td>
                                <td>411</td>
                                <td>+4.3%</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Job Reports Tab -->
        <div class="tab-content" id="jobs-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Job Posting Reports</h2>
                    <div class="export-options">
                        <button class="btn btn-primary"><i class="fas fa-file-excel"></i> Export to Excel</button>
                        <button class="btn btn-danger"><i class="fas fa-file-pdf"></i> Export to PDF</button>
                    </div>
                </div>
                <div class="chart">
                    <canvas id="jobPostingChart"></canvas>
                </div>
                
                <div class="data-table">
                    <table>
                        <thead>
                            <tr>
                                <th>Category</th>
                                <th>Active Jobs</th>
                                <th>Expired Jobs</th>
                                <th>Total Posts</th>
                                <th>Avg. Applications/Job</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Information Technology</td>
                                <td>324</td>
                                <td>128</td>
                                <td>452</td>
                                <td>24.3</td>
                            </tr>
                            <tr>
                                <td>Healthcare</td>
                                <td>187</td>
                                <td>76</td>
                                <td>263</td>
                                <td>18.7</td>
                            </tr>
                            <tr>
                                <td>Finance & Banking</td>
                                <td>156</td>
                                <td>64</td>
                                <td>220</td>
                                <td>22.1</td>
                            </tr>
                            <tr>
                                <td>Marketing</td>
                                <td>132</td>
                                <td>58</td>
                                <td>190</td>
                                <td>15.4</td>
                            </tr>
                            <tr>
                                <td>Education</td>
                                <td>98</td>
                                <td>42</td>
                                <td>140</td>
                                <td>12.8</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Application Reports Tab -->
        <div class="tab-content" id="applications-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Application Reports</h2>
                    <div class="export-options">
                        <button class="btn btn-primary"><i class="fas fa-file-excel"></i> Export to Excel</button>
                        <button class="btn btn-danger"><i class="fas fa-file-pdf"></i> Export to PDF</button>
                    </div>
                </div>
                <div class="chart">
                    <canvas id="applicationTrendChart"></canvas>
                </div>
                
                <div class="data-table">
                    <table>
                        <thead>
                            <tr>
                                <th>Status</th>
                                <th>Count</th>
                                <th>Percentage</th>
                                <th>Trend</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Applied</td>
                                <td>5,842</td>
                                <td>65.2%</td>
                                <td>
                                    <div class="progress-bar">
                                        <div class="progress progress-warning" style="width: 65.2%"></div>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td>Shortlisted</td>
                                <td>1,752</td>
                                <td>19.5%</td>
                                <td>
                                    <div class="progress-bar">
                                        <div class="progress progress-primary" style="width: 19.5%"></div>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td>Rejected</td>
                                <td>1,253</td>
                                <td>14.0%</td>
                                <td>
                                    <div class="progress-bar">
                                        <div class="progress progress-danger" style="width: 14%"></div>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td>Hired</td>
                                <td>1,115</td>
                                <td>12.4%</td>
                                <td>
                                    <div class="progress-bar">
                                        <div class="progress progress-success" style="width: 12.4%"></div>
                                    </div>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
            
            <div class="card">
                <div class="card-header">
                    <h2>Hiring Statistics</h2>
                </div>
                <div class="data-table">
                    <table>
                        <thead>
                            <tr>
                                <th>Metric</th>
                                <th>This Month</th>
                                <th>Last Month</th>
                                <th>Change</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Total Applications</td>
                                <td>2,842</td>
                                <td>2,521</td>
                                <td>+12.7%</td>
                            </tr>
                            <tr>
                                <td>Shortlist Rate</td>
                                <td>19.5%</td>
                                <td>18.2%</td>
                                <td>+1.3%</td>
                            </tr>
                            <tr>
                                <td>Hiring Rate</td>
                                <td>12.4%</td>
                                <td>11.8%</td>
                                <td>+0.6%</td>
                            </tr>
                            <tr>
                                <td>Avg. Time to Hire</td>
                                <td>23 days</td>
                                <td>25 days</td>
                                <td>-2 days</td>
                            </tr>
                            <tr>
                                <td>Avg. Applications per Job</td>
                                <td>21.4</td>
                                <td>19.8</td>
                                <td>+1.6</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Tab functionality
        document.querySelectorAll('.tab').forEach(tab => {
            tab.addEventListener('click', () => {
                // Remove active class from all tabs and contents
                document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
                document.querySelectorAll('.tab-content').forEach(c => c.classList.remove('active'));
                
                // Add active class to clicked tab
                tab.classList.add('active');
                
                // Show corresponding content
                const tabName = tab.getAttribute('data-tab');
                const content = document.getElementById(tabName + "-tab");

                if (content) {
                    content.classList.add('active');
                } else {
                    console.error("No content found for tab:", tabName);
                }
//                document.getElementById(`${tabName}-tab`).classList.add('active');
            });
        });
        
        // Initialize charts
        document.addEventListener('DOMContentLoaded', function() {
            // User Growth Chart
            const userGrowthCtx = document.getElementById('userGrowthChart').getContext('2d');
            new Chart(userGrowthCtx, {
                type: 'line',
                data: {
                    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'],
                    datasets: [{
                        label: 'Job Seekers',
                        data: [1200, 1450, 1820, 2100, 2450, 2850, 3240],
                        borderColor: '#3498db',
                        backgroundColor: 'rgba(52, 152, 219, 0.1)',
                        fill: true,
                        tension: 0.3
                    }, {
                        label: 'Employers',
                        data: [240, 280, 310, 340, 380, 410, 450],
                        borderColor: '#2ecc71',
                        backgroundColor: 'rgba(46, 204, 113, 0.1)',
                        fill: true,
                        tension: 0.3
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        title: {
                            display: true,
                            text: 'User Growth Over Time'
                        }
                    }
                }
            });
            
            // Job Stats Chart
            const jobStatsCtx = document.getElementById('jobStatsChart').getContext('2d');
            new Chart(jobStatsCtx, {
                type: 'bar',
                data: {
                    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'],
                    datasets: [{
                        label: 'Posted',
                        data: [210, 240, 285, 310, 350, 390, 420],
                        backgroundColor: '#3498db'
                    }, {
                        label: 'Active',
                        data: [180, 210, 250, 280, 320, 360, 390],
                        backgroundColor: '#2ecc71'
                    }, {
                        label: 'Expired',
                        data: [30, 35, 40, 45, 50, 55, 60],
                        backgroundColor: '#e74c3c'
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        title: {
                            display: true,
                            text: 'Job Statistics by Month'
                        }
                    }
                }
            });
            
            // Application Pie Chart
            const applicationPieCtx = document.getElementById('applicationPieChart').getContext('2d');
            new Chart(applicationPieCtx, {
                type: 'pie',
                data: {
                    labels: ['Applied', 'Shortlisted', 'Rejected', 'Hired'],
                    datasets: [{
                        data: [65.2, 19.5, 14.0, 12.4],
                        backgroundColor: [
                            '#3498db',
                            '#f39c12',
                            '#e74c3c',
                            '#2ecc71'
                        ]
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'right'
                        },
                        title: {
                            display: true,
                            text: 'Application Status Distribution'
                        }
                    }
                }
            });
            
            // Category Chart
            const categoryCtx = document.getElementById('categoryChart').getContext('2d');
            new Chart(categoryCtx, {
                type: 'doughnut',
                data: {
                    labels: ['IT', 'Healthcare', 'Finance', 'Marketing', 'Education', 'Other'],
                    datasets: [{
                        data: [35, 20, 15, 12, 10, 8],
                        backgroundColor: [
                            '#3498db',
                            '#2ecc71',
                            '#f39c12',
                            '#9b59b6',
                            '#e74c3c',
                            '#34495e'
                        ]
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'right'
                        },
                        title: {
                            display: true,
                            text: 'Jobs by Category'
                        }
                    }
                }
            });
            
            // User Registration Chart
            const userRegistrationCtx = document.getElementById('userRegistrationChart').getContext('2d');
            new Chart(userRegistrationCtx, {
                type: 'line',
                data: {
                    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'],
                    datasets: [{
                        label: 'Total Users',
                        data: [1440, 1730, 2130, 2440, 2830, 3260, 3690],
                        borderColor: '#3498db',
                        backgroundColor: 'rgba(52, 152, 219, 0.1)',
                        fill: true,
                        tension: 0.3
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        title: {
                            display: true,
                            text: 'Total User Growth'
                        }
                    }
                }
            });
            
            // Job Posting Chart
            const jobPostingCtx = document.getElementById('jobPostingChart').getContext('2d');
            new Chart(jobPostingCtx, {
                type: 'bar',
                data: {
                    labels: ['IT', 'Healthcare', 'Finance', 'Marketing', 'Education'],
                    datasets: [{
                        label: 'Active Jobs',
                        data: [324, 187, 156, 132, 98],
                        backgroundColor: '#2ecc71'
                    }, {
                        label: 'Expired Jobs',
                        data: [128, 76, 64, 58, 42],
                        backgroundColor: '#e74c3c'
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        title: {
                            display: true,
                            text: 'Jobs by Category'
                        }
                    }
                }
            });
            
            // Application Trend Chart
            const applicationTrendCtx = document.getElementById('applicationTrendChart').getContext('2d');
            new Chart(applicationTrendCtx, {
                type: 'line',
                data: {
                    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'],
                    datasets: [{
                        label: 'Applications',
                        data: [1250, 1450, 1850, 2100, 2450, 2950, 3450],
                        borderColor: '#3498db',
                        backgroundColor: 'rgba(52, 152, 219, 0.1)',
                        fill: true,
                        tension: 0.3
                    }, {
                        label: 'Hires',
                        data: [150, 180, 220, 260, 300, 350, 430],
                        borderColor: '#2ecc71',
                        backgroundColor: 'rgba(46, 204, 113, 0.1)',
                        fill: true,
                        tension: 0.3
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        title: {
                            display: true,
                            text: 'Application and Hiring Trends'
                        }
                    }
                }
            });
        });
        
        // Export buttons
        document.querySelectorAll('.export-options .btn').forEach(button => {
            button.addEventListener('click', function() {
                const format = this.textContent.includes('Excel') ? 'Excel' : 'PDF';
                const tab = this.closest('.tab-content').id.replace('-tab', '').replace('applications', 'Application');
                const title = tab.charAt(0).toUpperCase() + tab.slice(1) + ' Report';
                
                alert(`Generating ${format} export for ${title}`);
                // In a real application, this would generate and download the file
            });
        });
        
        // Date filter functionality
        document.getElementById('timePeriod').addEventListener('change', function() {
            // Use a different variable name instead of 'this'
            const selectedPeriod = this;
            
            if (selectedPeriod.value === 'custom') {
                document.getElementById('startDate').style.display = 'inline-block';
                document.getElementById('endDate').style.display = 'inline-block';
            } else {
                document.getElementById('startDate').style.display = 'none';
                document.getElementById('endDate').style.display = 'none';
                
                // In a real application, this would update the charts based on the selected time period
                alert(`Loading data for the last ${selectedPeriod.value} days`);
            }
        });
        
        // Alternative approach for event handlers that avoids 'this' issues
        function handleTimePeriodChange(event) {
            const selectedValue = event.target.value;
            
            if (selectedValue === 'custom') {
                document.getElementById('startDate').style.display = 'inline-block';
                document.getElementById('endDate').style.display = 'inline-block';
            } else {
                document.getElementById('startDate').style.display = 'none';
                document.getElementById('endDate').style.display = 'none';
                
                alert(`Loading data for the last ${selectedValue} days`);
            }
        }
        
        // Add event listener using the alternative approach
        document.getElementById('timePeriod').addEventListener('change', handleTimePeriodChange);
    </script>
</body>
</html>