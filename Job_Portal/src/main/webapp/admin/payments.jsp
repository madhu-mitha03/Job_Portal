<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payments & Subscription Management</title>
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
            background: linear-gradient(135deg, #0f4c75 0%, #1b262c 100%);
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
            background: #0f4c75;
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
            background-color: #3282b8;
            color: white;
        }
        
        .btn-primary:hover {
            background-color: #0f4c75;
        }
        
        .btn-success {
            background-color: #38b000;
            color: white;
        }
        
        .btn-success:hover {
            background-color: #2f9400;
        }
        
        .btn-danger {
            background-color: #e5383b;
            color: white;
        }
        
        .btn-danger:hover {
            background-color: #c0392b;
        }
        
        .btn-warning {
            background-color: #f39c12;
            color: white;
        }
        
        .btn-warning:hover {
            background-color: #e67e22;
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
        
        .action-cell {
            display: flex;
            gap: 10px;
        }
        
        .action-btn {
            padding: 6px 12px;
            border-radius: 4px;
            font-size: 12px;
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
        
        .stat-revenue {
            color: #38b000;
        }
        
        .stat-pending {
            color: #f39c12;
        }
        
        .stat-failed {
            color: #e5383b;
        }
        
        .stat-subscriptions {
            color: #3282b8;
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
        
        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .status-completed {
            background: #e8f5e9;
            color: #388e3c;
        }
        
        .status-pending {
            background: #fff3e0;
            color: #f57c00;
        }
        
        .status-failed {
            background: #ffebee;
            color: #d32f2f;
        }
        
        .status-refunded {
            background: #e8eaf6;
            color: #3949ab;
        }
        
        .pricing-plans {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .plan-card {
            background: white;
            border-radius: 8px;
            padding: 25px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            text-align: center;
            transition: transform 0.3s ease;
        }
        
        .plan-card:hover {
            transform: translateY(-5px);
        }
        
        .plan-card.featured {
            border: 2px solid #3282b8;
            position: relative;
        }
        
        .plan-card.featured::before {
            content: "POPULAR";
            position: absolute;
            top: -12px;
            right: 20px;
            background: #3282b8;
            color: white;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .plan-name {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 10px;
        }
        
        .plan-price {
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 15px;
            color: #0f4c75;
        }
        
        .plan-features {
            list-style: none;
            margin-bottom: 20px;
            text-align: left;
        }
        
        .plan-features li {
            padding: 8px 0;
            border-bottom: 1px solid #eee;
        }
        
        .plan-features li:last-child {
            border-bottom: none;
        }
        
        .plan-features li i {
            color: #38b000;
            margin-right: 10px;
        }
        
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            justify-content: center;
            align-items: center;
            z-index: 1000;
        }
        
        .modal-content {
            background: white;
            border-radius: 8px;
            width: 500px;
            max-width: 90%;
            max-height: 90vh;
            overflow-y: auto;
            padding: 25px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
        }
        
        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .close {
            font-size: 24px;
            cursor: pointer;
            color: #718096;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #2d3748;
        }
        
        input, select, textarea {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 16px;
        }
        
        .modal-footer {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 20px;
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
            
            .action-cell {
                flex-direction: column;
            }
            
            .pricing-plans {
                grid-template-columns: 1fr;
            }
        }
.sidebar {
    position: fixed;
    top: 0;
    left: 0;
    width: 260px;
    height: 100%;
    background: #1b262c;
    color: #fff;
    padding-top: 20px;
    box-shadow: 2px 0 8px rgba(0,0,0,0.1);
}

.sidebar h2 {
    text-align: center;
    margin-bottom: 20px;
    font-size: 20px;
    font-weight: 600;
    color: #f5f7fa;
}

.sidebar ul {
    list-style: none;
}

.sidebar ul li {
    padding: 15px 20px;
}

.sidebar ul li a {
    display: flex;
    align-items: center;
    gap: 12px;
    color: #ddd;
    text-decoration: none;
    font-weight: 500;
    transition: all 0.3s ease;
}

.sidebar ul li a:hover,
.sidebar ul li a.active {
    background: #0f4c75;
    border-radius: 6px;
    color: #fff;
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
            <h1><i class="fas fa-credit-card"></i> Payments & Subscription Management</h1>
            <div class="header-actions">
                <button class="btn btn-primary">
                    <i class="fas fa-sync-alt"></i> Refresh
                </button>
            </div>
        </div>
    </header>

    <div class="container">
        <div class="stats">
            <div class="stat-card">
                <h3>Total Revenue</h3>
                <div class="stat-number stat-revenue">$24,589</div>
                <p>+15% from last month</p>
            </div>
            <div class="stat-card">
                <h3>Active Subscriptions</h3>
                <div class="stat-number stat-subscriptions">1,247</div>
                <p>+8% from last month</p>
            </div>
            <div class="stat-card">
                <h3>Pending Payments</h3>
                <div class="stat-number stat-pending">$3,842</div>
                <p>12 payments awaiting approval</p>
            </div>
            <div class="stat-card">
                <h3>Failed Payments</h3>
                <div class="stat-number stat-failed">$1,235</div>
                <p>-5% from last month</p>
            </div>
        </div>

        <div class="tabs">
            <div class="tab active" data-tab="subscriptions">Subscription Plans</div>
            <div class="tab" data-tab="payments">Payment History</div>
            <div class="tab" data-tab="approvals">Approval Queue</div>
            <div class="tab" data-tab="reports">Revenue Reports</div>
        </div>

        <!-- Subscriptions Tab -->
        <div class="tab-content active" id="subscriptions-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Manage Subscription Plans</h2>
                    <button class="btn btn-primary" id="addPlanBtn">
                        <i class="fas fa-plus"></i> Add New Plan
                    </button>
                </div>
                
                <div class="pricing-plans">
                    <div class="plan-card">
                        <div class="plan-name">Basic</div>
                        <div class="plan-price">$49<span>/month</span></div>
                        <ul class="plan-features">
                            <li><i class="fas fa-check"></i> 5 Job Posts</li>
                            <li><i class="fas fa-check"></i> 30-Day Listing</li>
                            <li><i class="fas fa-check"></i> Basic Analytics</li>
                            <li><i class="fas fa-check"></i> Email Support</li>
                            <li><i class="fas fa-times" style="color: #e74c3c;"></i> Featured Job Listings</li>
                            <li><i class="fas fa-times" style="color: #e74c3c;"></i> Advanced Analytics</li>
                        </ul>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                        </div>
                    </div>
                    
                    <div class="plan-card featured">
                        <div class="plan-name">Premium</div>
                        <div class="plan-price">$99<span>/month</span></div>
                        <ul class="plan-features">
                            <li><i class="fas fa-check"></i> 20 Job Posts</li>
                            <li><i class="fas fa-check"></i> 60-Day Listing</li>
                            <li><i class="fas fa-check"></i> Advanced Analytics</li>
                            <li><i class="fas fa-check"></i> Priority Support</li>
                            <li><i class="fas fa-check"></i> Featured Job Listings</li>
                            <li><i class="fas fa-check"></i> Company Profile Page</li>
                        </ul>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                        </div>
                    </div>
                    
                    <div class="plan-card">
                        <div class="plan-name">Enterprise</div>
                        <div class="plan-price">$199<span>/month</span></div>
                        <ul class="plan-features">
                            <li><i class="fas fa-check"></i> Unlimited Job Posts</li>
                            <li><i class="fas fa-check"></i> 90-Day Listing</li>
                            <li><i class="fas fa-check"></i> Full Analytics Suite</li>
                            <li><i class="fas fa-check"></i> 24/7 Dedicated Support</li>
                            <li><i class="fas fa-check"></i> Featured Job Listings</li>
                            <li><i class="fas fa-check"></i> Custom Branding</li>
                        </ul>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="card">
                <div class="card-header">
                    <h2>Active Subscriptions</h2>
                    <div class="export-options">
                        <button class="btn btn-primary"><i class="fas fa-file-excel"></i> Export to Excel</button>
                        <button class="btn btn-danger"><i class="fas fa-file-pdf"></i> Export to PDF</button>
                    </div>
                </div>
                <div class="data-table">
                    <table>
                        <thead>
                            <tr>
                                <th>Employer</th>
                                <th>Plan</th>
                                <th>Start Date</th>
                                <th>Renewal Date</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Tech Solutions Inc.</td>
                                <td>Premium</td>
                                <td>2023-06-15</td>
                                <td>2023-09-15</td>
                                <td><span class="status-badge status-completed">Active</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-warning action-btn"><i class="fas fa-clock"></i> Extend</button>
                                    <button class="btn btn-danger action-btn"><i class="fas fa-ban"></i> Cancel</button>
                                </td>
                            </tr>
                            <tr>
                                <td>Creative Designs LLC</td>
                                <td>Enterprise</td>
                                <td>2023-07-01</td>
                                <td>2023-10-01</td>
                                <td><span class="status-badge status-completed">Active</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-warning action-btn"><i class="fas fa-clock"></i> Extend</button>
                                    <button class="btn btn-danger action-btn"><i class="fas fa-ban"></i> Cancel</button>
                                </td>
                            </tr>
                            <tr>
                                <td>Data Insights Co.</td>
                                <td>Basic</td>
                                <td>2023-07-10</td>
                                <td>2023-08-10</td>
                                <td><span class="status-badge status-pending">Expiring Soon</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-warning action-btn"><i class="fas fa-clock"></i> Extend</button>
                                    <button class="btn btn-danger action-btn"><i class="fas fa-ban"></i> Cancel</button>
                                </td>
                            </tr>
                            <tr>
                                <td>Web Solutions Ltd.</td>
                                <td>Premium</td>
                                <td>2023-05-20</td>
                                <td>2023-08-20</td>
                                <td><span class="status-badge status-completed">Active</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-warning action-btn"><i class="fas fa-clock"></i> Extend</button>
                                    <button class="btn btn-danger action-btn"><i class="fas fa-ban"></i> Cancel</button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Payments Tab -->
        <div class="tab-content" id="payments-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Payment History</h2>
                    <div class="export-options">
                        <button class="btn btn-primary"><i class="fas fa-file-excel"></i> Export to Excel</button>
                        <button class="btn btn-danger"><i class="fas fa-file-pdf"></i> Export to PDF</button>
                    </div>
                </div>
                <div class="data-table">
                    <table>
                        <thead>
                            <tr>
                                <th>Transaction ID</th>
                                <th>Employer</th>
                                <th>Plan</th>
                                <th>Amount</th>
                                <th>Date</th>
                                <th>Payment Method</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>TXN-7892</td>
                                <td>Tech Solutions Inc.</td>
                                <td>Premium</td>
                                <td>$99.00</td>
                                <td>2023-07-15</td>
                                <td>Credit Card</td>
                                <td><span class="status-badge status-completed">Completed</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-eye"></i> View</button>
                                    <button class="btn btn-danger action-btn"><i class="fas fa-undo"></i> Refund</button>
                                </td>
                            </tr>
                            <tr>
                                <td>TXN-6541</td>
                                <td>Creative Designs LLC</td>
                                <td>Enterprise</td>
                                <td>$199.00</td>
                                <td>2023-07-10</td>
                                <td>PayPal</td>
                                <td><span class="status-badge status-completed">Completed</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-eye"></i> View</button>
                                    <button class="btn btn-danger action-btn"><i class="fas fa-undo"></i> Refund</button>
                                </td>
                            </tr>
                            <tr>
                                <td>TXN-5214</td>
                                <td>Data Insights Co.</td>
                                <td>Basic</td>
                                <td>$49.00</td>
                                <td>2023-07-05</td>
                                <td>Bank Transfer</td>
                                <td><span class="status-badge status-pending">Pending</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-eye"></i> View</button>
                                    <button class="btn btn-success action-btn"><i class="fas fa-check"></i> Approve</button>
                                </td>
                            </tr>
                            <tr>
                                <td>TXN-3987</td>
                                <td>Web Solutions Ltd.</td>
                                <td>Premium</td>
                                <td>$99.00</td>
                                <td>2023-06-28</td>
                                <td>Credit Card</td>
                                <td><span class="status-badge status-refunded">Refunded</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-eye"></i> View</button>
                                    <button class="btn btn-danger action-btn" disabled><i class="fas fa-undo"></i> Refund</button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Approvals Tab -->
        <div class="tab-content" id="approvals-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Pending Approval Queue</h2>
                    <button class="btn btn-primary">
                        <i class="fas fa-sync-alt"></i> Refresh
                    </button>
                </div>
                <div class="data-table">
                    <table>
                        <thead>
                            <tr>
                                <th>Transaction ID</th>
                                <th>Employer</th>
                                <th>Plan</th>
                                <th>Amount</th>
                                <th>Payment Method</th>
                                <th>Submitted</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>TXN-5214</td>
                                <td>Data Insights Co.</td>
                                <td>Basic</td>
                                <td>$49.00</td>
                                <td>Bank Transfer</td>
                                <td>3 days ago</td>
                                <td class="action-cell">
                                    <button class="btn btn-success action-btn"><i class="fas fa-check"></i> Approve</button>
                                    <button class="btn btn-danger action-btn"><i class="fas fa-times"></i> Reject</button>
                                    <button class="btn btn-primary action-btn"><i class="fas fa-eye"></i> View Details</button>
                                </td>
                            </tr>
                            <tr>
                                <td>TXN-4125</td>
                                <td>Marketing Pros</td>
                                <td>Premium</td>
                                <td>$99.00</td>
                                <td>Bank Transfer</td>
                                <td>2 days ago</td>
                                <td class="action-cell">
                                    <button class="btn btn-success action-btn"><i class="fas fa-check"></i> Approve</button>
                                    <button class="btn btn-danger action-btn"><i class="fas fa-times"></i> Reject</button>
                                    <button class="btn btn-primary action-btn"><i class="fas fa-eye"></i> View Details</button>
                                </td>
                            </tr>
                            <tr>
                                <td>TXN-3369</td>
                                <td>Healthcare Solutions</td>
                                <td>Enterprise</td>
                                <td>$199.00</td>
                                <td>Check</td>
                                <td>1 day ago</td>
                                <td class="action-cell">
                                    <button class="btn btn-success action-btn"><i class="fas fa-check"></i> Approve</button>
                                    <button class="btn btn-danger action-btn"><i class="fas fa-times"></i> Reject</button>
                                    <button class="btn btn-primary action-btn"><i class="fas fa-eye"></i> View Details</button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Reports Tab -->
        <div class="tab-content" id="reports-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Revenue Reports</h2>
                    <div class="export-options">
                        <button class="btn btn-primary"><i class="fas fa-file-excel"></i> Export to Excel</button>
                        <button class="btn btn-danger"><i class="fas fa-file-pdf"></i> Export to PDF</button>
                    </div>
                </div>
                
                <div class="chart-container">
                    <div class="chart-card">
                        <h2>Revenue by Month</h2>
                        <div class="chart">
                            <canvas id="revenueChart"></canvas>
                        </div>
                    </div>
                    <div class="chart-card">
                        <h2>Revenue by Plan Type</h2>
                        <div class="chart">
                            <canvas id="planRevenueChart"></canvas>
                        </div>
                    </div>
                </div>
                
                <div class="data-table">
                    <table>
                        <thead>
                            <tr>
                                <th>Month</th>
                                <th>Basic Plan</th>
                                <th>Premium Plan</th>
                                <th>Enterprise Plan</th>
                                <th>Total Revenue</th>
                                <th>Growth</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>July 2023</td>
                                <td>$1,225</td>
                                <td>$5,445</td>
                                <td>$3,975</td>
                                <td>$10,645</td>
                                <td>+15.2%</td>
                            </tr>
                            <tr>
                                <td>June 2023</td>
                                <td>$980</td>
                                <td>$4,655</td>
                                <td>$3,210</td>
                                <td>$8,845</td>
                                <td>+8.7%</td>
                            </tr>
                            <tr>
                                <td>May 2023</td>
                                <td>$845</td>
                                <td>$4,125</td>
                                <td>$2,850</td>
                                <td>$7,820</td>
                                <td>+5.3%</td>
                            </tr>
                            <tr>
                                <td>April 2023</td>
                                <td>$765</td>
                                <td>$3,750</td>
                                <td>$2,450</td>
                                <td>$6,965</td>
                                <td>+3.8%</td>
                            </tr>
                            <tr>
                                <td>March 2023</td>
                                <td>$695</td>
                                <td>$3,450</td>
                                <td>$2,150</td>
                                <td>$6,295</td>
                                <td>-</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <!-- Add Plan Modal -->
    <div class="modal" id="planModal">
        <div class="modal-content">
            <div class="modal-header">
                <h2>Add New Subscription Plan</h2>
                <span class="close">&times;</span>
            </div>
            <form id="planForm">
                <div class="form-group">
                    <label for="planName">Plan Name</label>
                    <input type="text" id="planName" required>
                </div>
                <div class="form-group">
                    <label for="planPrice">Price ($)</label>
                    <input type="number" id="planPrice" min="0" step="0.01" required>
                </div>
                <div class="form-group">
                    <label for="billingCycle">Billing Cycle</label>
                    <select id="billingCycle" required>
                        <option value="monthly">Monthly</option>
                        <option value="quarterly">Quarterly</option>
                        <option value="yearly">Yearly</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="planFeatures">Features (one per line)</label>
                    <textarea id="planFeatures" rows="5" required></textarea>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-danger" id="cancelPlan">Cancel</button>
                    <button type="submit" class="btn btn-success">Save Plan</button>
                </div>
            </form>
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
                document.getElementById(`${tabName}-tab`).classList.add('active');
            });
        });
        
        // Modal functionality
        const planModal = document.getElementById('planModal');
        
        // Open modals
        document.getElementById('addPlanBtn').addEventListener('click', () => {
            planModal.style.display = 'flex';
        });
        
        // Close modals
        const closeButtons = document.querySelectorAll('.close, .btn-danger');
        closeButtons.forEach(button => {
            button.addEventListener('click', () => {
                planModal.style.display = 'none';
            });
        });
        
        // Form submissions
        document.getElementById('planForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Subscription plan added successfully!');
            planModal.style.display = 'none';
            this.reset();
        });
        
        // Close modal when clicking outside
        window.addEventListener('click', (e) => {
            if (e.target === planModal) planModal.style.display = 'none';
        });
        
        // Action buttons
        document.querySelectorAll('.action-btn').forEach(button => {
            button.addEventListener('click', function() {
                const action = this.textContent.trim();
                const row = this.closest('tr');
                const id = row ? row.querySelector('td:first-child').textContent : 'Item';
                const name = row ? row.querySelector('td:nth-child(2)').textContent : 'Plan';
                
                if (action === 'Edit') {
                    alert(`Edit functionality for ${name} (${id}) would open here.`);
                } else if (action === 'Delete') {
                    if (confirm(`Are you sure you want to delete ${name}?`)) {
                        alert(`${name} has been deleted.`);
                    }
                } else if (action === 'View') {
                    alert(`View details for ${name} (${id})`);
                } else if (action === 'Refund') {
                    if (confirm(`Are you sure you want to refund ${name}?`)) {
                        alert(`Refund processed for ${name}.`);
                    }
                } else if (action === 'Approve') {
                    alert(`Payment from ${name} has been approved.`);
                } else if (action === 'Reject') {
                    if (confirm(`Are you sure you want to reject payment from ${name}?`)) {
                        alert(`Payment from ${name} has been rejected.`);
                    }
                } else if (action === 'Extend') {
                    alert(`Extend subscription for ${name}`);
                } else if (action === 'Cancel') {
                    if (confirm(`Are you sure you want to cancel subscription for ${name}?`)) {
                        alert(`Subscription for ${name} has been canceled.`);
                    }
                }
            });
        });
        
        // Initialize charts
        document.addEventListener('DOMContentLoaded', function() {
            // Revenue Chart
            const revenueCtx = document.getElementById('revenueChart').getContext('2d');
            new Chart(revenueCtx, {
                type: 'line',
                data: {
                    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'],
                    datasets: [{
                        label: 'Monthly Revenue',
                        data: [5200, 5500, 6300, 6970, 7820, 8845, 10645],
                        borderColor: '#3282b8',
                        backgroundColor: 'rgba(50, 130, 184, 0.1)',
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
                            text: 'Revenue Growth'
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            ticks: {
                                callback: function(value) {
                                    return '$' + value;
                                }
                            }
                        }
                    }
                }
            });
            
            // Plan Revenue Chart
            const planRevenueCtx = document.getElementById('planRevenueChart').getContext('2d');
            new Chart(planRevenueCtx, {
                type: 'bar',
                data: {
                    labels: ['Basic', 'Premium', 'Enterprise'],
                    datasets: [{
                        label: 'Revenue by Plan',
                        data: [3920, 19440, 12650],
                        backgroundColor: [
                            '#3498db',
                            '#3282b8',
                            '#0f4c75'
                        ]
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        title: {
                            display: true,
                            text: 'Revenue Distribution by Plan'
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            ticks: {
                                callback: function(value) {
                                    return '$' + value;
                                }
                            }
                        }
                    }
                }
            });
        });
    </script>
</body>
</html>