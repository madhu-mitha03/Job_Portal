<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Notifications & Communication System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: #fafafa;
            color: #444;
            line-height: 1.6;
        }
        
        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
            margin-left: 280px;
        }
        
        header {
            background: linear-gradient(135deg, #a8dadc 0%, #f1faee 100%);
            color: #457b9d;
            padding: 20px 0;
            border-radius: 12px;
            margin-bottom: 30px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            border: 1px solid #e6ecf0;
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
            border-radius: 12px;
            overflow: hidden;
            margin-bottom: 25px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            border: 1px solid #e6ecf0;
        }
        
        .tab {
            padding: 15px 25px;
            cursor: pointer;
            text-align: center;
            flex: 1;
            transition: all 0.3s ease;
            font-weight: 600;
            color: #657786;
            background: #fafafa;
        }
        
        .tab.active {
            background: #a8dadc;
            color: #1d3557;
        }
        
        .tab:hover:not(.active) {
            background: #f1faee;
            color: #457b9d;
        }
        
        .tab-content {
            display: none;
        }
        
        .tab-content.active {
            display: block;
        }
        
        .card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            border: 1px solid #e6ecf0;
        }
        
        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        
        h2 {
            font-size: 22px;
            color: #1d3557;
        }
        
        .btn {
            padding: 10px 20px;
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
            background-color: #a8dadc;
            color: #1d3557;
        }
        
        .btn-primary:hover {
            background-color: #90d1d4;
        }
        
        .btn-success {
            background-color: #b7e4c7;
            color: #1d3557;
        }
        
        .btn-success:hover {
            background-color: #a3d9b1;
        }
        
        .btn-danger {
            background-color: #ffadad;
            color: #1d3557;
        }
        
        .btn-danger:hover {
            background-color: #ff9c9c;
        }
        
        .btn-warning {
            background-color: #ffd6a5;
            color: #1d3557;
        }
        
        .btn-warning:hover {
            background-color: #ffca8a;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #e6ecf0;
        }
        
        th {
            background-color: #f8f9fa;
            font-weight: 600;
            color: #457b9d;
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
            border-radius: 6px;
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
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            text-align: center;
            border: 1px solid #e6ecf0;
        }
        
        .stat-number {
            font-size: 32px;
            font-weight: 700;
            margin: 10px 0;
        }
        
        .stat-emails {
            color: #457b9d;
        }
        
        .stat-templates {
            color: #52b788;
        }
        
        .stat-notifications {
            color: #ff9e00;
        }
        
        .stat-newsletters {
            color: #e63946;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #457b9d;
        }
        
        input, select, textarea {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #e6ecf0;
            border-radius: 8px;
            font-size: 16px;
            background: #fafafa;
        }
        
        textarea {
            min-height: 150px;
            resize: vertical;
        }
        
        .editor-toolbar {
            background: #f1faee;
            padding: 10px;
            border-radius: 8px 8px 0 0;
            border: 1px solid #e6ecf0;
            border-bottom: none;
        }
        
        .editor-toolbar button {
            background: white;
            border: 1px solid #e6ecf0;
            border-radius: 6px;
            padding: 5px 10px;
            margin-right: 5px;
            cursor: pointer;
            color: #457b9d;
        }
        
        .editor-content {
            border: 1px solid #e6ecf0;
            border-radius: 0 0 8px 8px;
            padding: 15px;
            min-height: 200px;
            background: #fafafa;
        }
        
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(255, 255, 255, 0.9);
            justify-content: center;
            align-items: center;
            z-index: 1000;
        }
        
        .modal-content {
            background: white;
            border-radius: 12px;
            width: 600px;
            max-width: 90%;
            max-height: 90vh;
            overflow-y: auto;
            padding: 25px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            border: 1px solid #e6ecf0;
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
            color: #657786;
        }
        
        .modal-footer {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 20px;
        }
        
        .template-list {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }
        
        .template-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s ease;
            border: 1px solid #e6ecf0;
        }
        
        .template-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }
        
        .template-name {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 10px;
            color: #457b9d;
        }
        
        .template-desc {
            color: #657786;
            margin-bottom: 15px;
        }
        
        .notification-list {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        
        .notification-item {
            background: white;
            border-radius: 12px;
            padding: 15px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            display: flex;
            align-items: center;
            gap: 15px;
            border: 1px solid #e6ecf0;
        }
        
        .notification-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: #a8dadc;
            color: #1d3557;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        
        .notification-content {
            flex: 1;
        }
        
        .notification-title {
            font-weight: 600;
            margin-bottom: 5px;
            color: #1d3557;
        }
        
        .notification-time {
            color: #657786;
            font-size: 12px;
        }
        
        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .status-sent {
            background: #e6f2e6;
            color: #2e7d32;
        }
        
        .status-pending {
            background: #fff3e0;
            color: #f57c00;
        }
        
        .status-draft {
            background: #e8eaf6;
            color: #3949ab;
        }
        
        .recipient-list {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 10px;
        }
        
        .recipient-tag {
            background: #f1faee;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            display: flex;
            align-items: center;
            gap: 5px;
            color: #457b9d;
        }
        
        .recipient-tag i {
            cursor: pointer;
        }
        
        @media (max-width: 768px) {
            .tabs {
                flex-direction: column;
            }
            
            .header-content {
                flex-direction: column;
                gap: 15px;
            }
            
            .action-cell {
                flex-direction: column;
            }
            
            .template-list {
                grid-template-columns: 1fr;
            }
            
            .stats {
                grid-template-columns: 1fr;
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
            <h1><i class="fas fa-bell"></i> Notifications & Communication</h1>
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
                <h3>Emails Sent</h3>
                <div class="stat-number stat-emails">12,589</div>
                <p>+18% from last month</p>
            </div>
            <div class="stat-card">
                <h3>Email Templates</h3>
                <div class="stat-number stat-templates">24</div>
                <p>Active templates</p>
            </div>
            <div class="stat-card">
                <h3>Pending Notifications</h3>
                <div class="stat-number stat-notifications">42</div>
                <p>Require attention</p>
            </div>
            <div class="stat-card">
                <h3>Newsletter Subscribers</h3>
                <div class="stat-number stat-newsletters">8,752</div>
                <p>Active subscribers</p>
            </div>
        </div>

        <div class="tabs">
            <div class="tab active" data-tab="bulk">Bulk Emails</div>
            <div class="tab" data-tab="templates">Email Templates</div>
            <div class="tab" data-tab="notifications">System Notifications</div>
            <div class="tab" data-tab="newsletters">Newsletters</div>
        </div>

        <!-- Bulk Emails Tab -->
        <div class="tab-content active" id="bulk-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Send Bulk Emails</h2>
                </div>
                
                <form id="bulkEmailForm">
                    <div class="form-group">
                        <label for="emailSubject">Subject</label>
                        <input type="text" id="emailSubject" placeholder="Enter email subject" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="emailRecipients">Recipients</label>
                        <select id="emailRecipients" required>
                            <option value="">Select recipient group</option>
                            <option value="all_job_seekers">All Job Seekers (8,542)</option>
                            <option value="all_employers">All Employers (1,247)</option>
                            <option value="premium_employers">Premium Employers (542)</option>
                            <option value="inactive_users">Inactive Users (2,154)</option>
                            <option value="custom">Custom Selection</option>
                        </select>
                    </div>
                    
                    <div class="form-group" id="customRecipients" style="display: none;">
                        <label for="recipientEmails">Enter Email Addresses (comma separated)</label>
                        <textarea id="recipientEmails" placeholder="user1@example.com, user2@example.com"></textarea>
                    </div>
                    
                    <div class="form-group">
                        <label for="emailTemplate">Use Template (optional)</label>
                        <select id="emailTemplate">
                            <option value="">None - Create new email</option>
                            <option value="welcome">Welcome Email</option>
                            <option value="job_alert">Job Alert Notification</option>
                            <option value="password_reset">Password Reset</option>
                            <option value="newsletter">Newsletter Template</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="emailContent">Email Content</label>
                        <div class="editor-toolbar">
                            <button type="button"><i class="fas fa-bold"></i></button>
                            <button type="button"><i class="fas fa-italic"></i></button>
                            <button type="button"><i class="fas fa-underline"></i></button>
                            <button type="button"><i class="fas fa-list-ul"></i></button>
                            <button type="button"><i class="fas fa-list-ol"></i></button>
                            <button type="button"><i class="fas fa-link"></i></button>
                            <button type="button"><i class="fas fa-image"></i></button>
                        </div>
                        <textarea id="emailContent" required placeholder="Compose your email message here..."></textarea>
                    </div>
                    
                    <div class="form-group">
                        <button type="submit" class="btn btn-primary"><i class="fas fa-paper-plane"></i> Send Email</button>
                        <button type="button" class="btn btn-warning"><i class="fas fa-save"></i> Save as Draft</button>
                        <button type="button" class="btn"><i class="fas fa-times"></i> Cancel</button>
                    </div>
                </form>
            </div>
            
            <div class="card">
                <div class="card-header">
                    <h2>Recent Bulk Emails</h2>
                    <button class="btn btn-primary">
                        <i class="fas fa-history"></i> View All
                    </button>
                </div>
                <div class="data-table">
                    <table>
                        <thead>
                            <tr>
                                <th>Subject</th>
                                <th>Recipients</th>
                                <th>Sent</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>New Job Opportunities Available</td>
                                <td>All Job Seekers</td>
                                <td>2023-07-20 14:30</td>
                                <td><span class="status-badge status-sent">Sent</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-eye"></i> View</button>
                                    <button class="btn btn-warning action-btn"><i class="fas fa-copy"></i> Reuse</button>
                                </td>
                            </tr>
                            <tr>
                                <td>Premium Features Update</td>
                                <td>Premium Employers</td>
                                <td>2023-07-18 11:15</td>
                                <td><span class="status-badge status-sent">Sent</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-eye"></i> View</button>
                                    <button class="btn btn-warning action-btn"><i class="fas fa-copy"></i> Reuse</button>
                                </td>
                            </tr>
                            <tr>
                                <td>Welcome to Our Job Portal</td>
                                <td>New Users (124)</td>
                                <td>2023-07-15 09:45</td>
                                <td><span class="status-badge status-sent">Sent</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-eye"></i> View</button>
                                    <button class="btn btn-warning action-btn"><i class="fas fa-copy"></i> Reuse</button>
                                </td>
                            </tr>
                            <tr>
                                <td>Job Application Reminder</td>
                                <td>Inactive Users</td>
                                <td>Draft</td>
                                <td><span class="status-badge status-draft">Draft</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                    <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Email Templates Tab -->
        <div class="tab-content" id="templates-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Email Templates</h2>
                    <button class="btn btn-primary" id="addTemplateBtn">
                        <i class="fas fa-plus"></i> Add New Template
                    </button>
                </div>
                
                <div class="template-list">
                    <div class="template-card">
                        <div class="template-name">Welcome Email</div>
                        <div class="template-desc">Sent to new users when they register on the platform</div>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                            <button class="btn btn-warning action-btn"><i class="fas fa-copy"></i> Duplicate</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                        </div>
                    </div>
                    
                    <div class="template-card">
                        <div class="template-name">Job Alert Notification</div>
                        <div class="template-desc">Sent to job seekers when new jobs matching their criteria are posted</div>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                            <button class="btn btn-warning action-btn"><i class="fas fa-copy"></i> Duplicate</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                        </div>
                    </div>
                    
                    <div class="template-card">
                        <div class="template-name">Password Reset</div>
                        <div class="template-desc">Sent to users when they request a password reset</div>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                            <button class="btn btn-warning action-btn"><i class="fas fa-copy"></i> Duplicate</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                        </div>
                    </div>
                    
                    <div class="template-card">
                        <div class="template-name">Application Confirmation</div>
                        <div class="template-desc">Sent to job seekers when they apply for a job</div>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                            <button class="btn btn-warning action-btn"><i class="fas fa-copy"></i> Duplicate</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                        </div>
                    </div>
                    
                    <div class="template-card">
                        <div class="template-name">Employer Job Posting Confirmation</div>
                        <div class="template-desc">Sent to employers when they post a new job</div>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                            <button class="btn btn-warning action-btn"><i class="fas fa-copy"></i> Duplicate</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                        </div>
                    </div>
                    
                    <div class="template-card">
                        <div class="template-name">Subscription Renewal Reminder</div>
                        <div class="template-desc">Sent to employers before their subscription expires</div>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                            <button class="btn btn-warning action-btn"><i class="fas fa-copy"></i> Duplicate</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- System Notifications Tab -->
        <div class="tab-content" id="notifications-tab">
            <div class="card">
                <div class="card-header">
                    <h2>System Notifications</h2>
                    <button class="btn btn-primary">
                        <i class="fas fa-cog"></i> Configure Alerts
                    </button>
                </div>
                
                <div class="notification-list">
                    <div class="notification-item">
                        <div class="notification-icon">
                            <i class="fas fa-briefcase"></i>
                        </div>
                        <div class="notification-content">
                            <div class="notification-title">Job Postings Awaiting Approval</div>
                            <div class="notification-desc">5 new job postings require administrator approval</div>
                            <div class="notification-time">10 minutes ago</div>
                        </div>
                        <button class="btn btn-primary action-btn">Review</button>
                    </div>
                    
                    <div class="notification-item">
                        <div class="notification-icon">
                            <i class="fas fa-user-clock"></i>
                        </div>
                        <div class="notification-content">
                            <div class="notification-title">Employer Subscriptions Expiring</div>
                            <div class="notification-desc">12 employer subscriptions will expire in the next 7 days</div>
                            <div class="notification-time">2 hours ago</div>
                        </div>
                        <button class="btn btn-primary action-btn">View</button>
                    </div>
                    
                    <div class="notification-item">
                        <div class="notification-icon">
                            <i class="fas fa-credit-card"></i>
                        </div>
                        <div class="notification-content">
                            <div class="notification-title">Pending Manual Payments</div>
                            <div class="notification-desc">3 manual payments require approval</div>
                            <div class="notification-time">5 hours ago</div>
                        </div>
                        <button class="btn btn-primary action-btn">Approve</button>
                    </div>
                    
                    <div class="notification-item">
                        <div class="notification-icon">
                            <i class="fas fa-file-invoice"></i>
                        </div>
                        <div class="notification-content">
                            <div class="notification-title">Incomplete Employer Profiles</div>
                            <div class="notification-desc">24 employer profiles are incomplete</div>
                            <div class="notification-time">1 day ago</div>
                        </div>
                        <button class="btn btn-primary action-btn">Notify</button>
                    </div>
                    
                    <div class="notification-item">
                        <div class="notification-icon">
                            <i class="fas fa-exclamation-triangle"></i>
                        </div>
                        <div class="notification-content">
                            <div class="notification-title">Failed Email Deliveries</div>
                            <div class="notification-desc">8 emails failed to deliver in the last 24 hours</div>
                            <div class="notification-time">2 days ago</div>
                        </div>
                        <button class="btn btn-primary action-btn">Review</button>
                    </div>
                </div>
            </div>
            
            <div class="card">
                <div class="card-header">
                    <h2>Notification Settings</h2>
                </div>
                
                <form id="notificationSettings">
                    <div class="form-group">
                        <label>
                            <input type="checkbox" checked> Email me when new jobs need approval
                        </label>
                    </div>
                    
                    <div class="form-group">
                        <label>
                            <input type="checkbox" checked> Notify me about expiring subscriptions
                        </label>
                    </div>
                    
                    <div class="form-group">
                        <label>
                            <input type="checkbox" checked> Alert me about manual payments pending approval
                        </label>
                    </div>
                    
                    <div class="form-group">
                        <label>
                            <input type="checkbox" checked> Warn me about system issues
                        </label>
                    </div>
                    
                    <div class="form-group">
                        <label>
                            <input type="checkbox"> Notify me about incomplete profiles
                        </label>
                    </div>
                    
                    <div class="form-group">
                        <label>Notification Frequency</label>
                        <select>
                            <option value="immediate">Immediately</option>
                            <option value="hourly">Hourly Digest</option>
                            <option value="daily" selected>Daily Digest</option>
                            <option value="weekly">Weekly Summary</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <button type="submit" class="btn btn-primary">Save Settings</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Newsletters Tab -->
        <div class="tab-content" id="newsletters-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Newsletter Management</h2>
                    <button class="btn btn-primary" id="createNewsletterBtn">
                        <i class="fas fa-plus"></i> Create Newsletter
                    </button>
                </div>
                
                <div class="data-table">
                    <table>
                        <thead>
                            <tr>
                                <th>Newsletter Title</th>
                                <th>Subscribers</th>
                                <th>Last Sent</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Weekly Job Digest</td>
                                <td>5,842</td>
                                <td>2023-07-18</td>
                                <td><span class="status-badge status-sent">Active</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                    <button class="btn btn-warning action-btn"><i class="fas fa-paper-plane"></i> Send</button>
                                    <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                                </td>
                            </tr>
                            <tr>
                                <td>Industry Insights</td>
                                <td>3,215</td>
                                <td>2023-07-11</td>
                                <td><span class="status-badge status-sent">Active</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                    <button class="btn btn-warning action-btn"><i class="fas fa-paper-plane"></i> Send</button>
                                    <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                                </td>
                            </tr>
                            <tr>
                                <td>Career Tips & Advice</td>
                                <td>4,521</td>
                                <td>2023-07-04</td>
                                <td><span class="status-badge status-sent">Active</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                    <button class="btn btn-warning action-btn"><i class="fas fa-paper-plane"></i> Send</button>
                                    <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                                </td>
                            </tr>
                            <tr>
                                <td>Employer Updates</td>
                                <td>1,124</td>
                                <td>Draft</td>
                                <td><span class="status-badge status-draft">Draft</span></td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                    <button class="btn btn-warning action-btn"><i class="fas fa-paper-plane"></i> Send</button>
                                    <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
            
            <div class="card">
                <div class="card-header">
                    <h2>Newsletter Subscribers</h2>
                    <button class="btn btn-primary">
                        <i class="fas fa-download"></i> Export List
                    </button>
                </div>
                
                <div class="data-table">
                    <table>
                        <thead>
                            <tr>
                                <th>Newsletter</th>
                                <th>Active Subscribers</th>
                                <th>Unsubscribed</th>
                                <th>Growth (30 days)</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Weekly Job Digest</td>
                                <td>5,842</td>
                                <td>324</td>
                                <td>+248 (+4.4%)</td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-eye"></i> View</button>
                                    <button class="btn btn-warning action-btn"><i class="fas fa-envelope"></i> Email</button>
                                </td>
                            </tr>
                            <tr>
                                <td>Industry Insights</td>
                                <td>3,215</td>
                                <td>187</td>
                                <td>+142 (+4.6%)</td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-eye"></i> View</button>
                                    <button class="btn btn-warning action-btn"><i class="fas fa-envelope"></i> Email</button>
                                </td>
                            </tr>
                            <tr>
                                <td>Career Tips & Advice</td>
                                <td>4,521</td>
                                <td>265</td>
                                <td>+201 (+4.6%)</td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-eye"></i> View</button>
                                    <button class="btn btn-warning action-btn"><i class="fas fa-envelope"></i> Email</button>
                                </td>
                            </tr>
                            <tr>
                                <td>Employer Updates</td>
                                <td>1,124</td>
                                <td>42</td>
                                <td>+65 (+6.1%)</td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-eye"></i> View</button>
                                    <button class="btn btn-warning action-btn"><i class="fas fa-envelope"></i> Email</button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <!-- Add Template Modal -->
    <div class="modal" id="templateModal">
        <div class="modal-content">
            <div class="modal-header">
                <h2>Add New Email Template</h2>
                <span class="close">&times;</span>
            </div>
            <form id="templateForm">
                <div class="form-group">
                    <label for="templateName">Template Name</label>
                    <input type="text" id="templateName" required>
                </div>
                <div class="form-group">
                    <label for="templateSubject">Email Subject</label>
                    <input type="text" id="templateSubject" required>
                </div>
                <div class="form-group">
                    <label for="templateDescription">Description</label>
                    <textarea id="templateDescription" rows="2"></textarea>
                </div>
                <div class="form-group">
                    <label for="templateContent">Email Content</label>
                    <div class="editor-toolbar">
                        <button type="button"><i class="fas fa-bold"></i></button>
                        <button type="button"><i class="fas fa-italic"></i></button>
                        <button type="button"><i class="fas fa-underline"></i></button>
                        <button type="button"><i class="fas fa-list-ul"></i></button>
                        <button type="button"><i class="fas fa-list-ol"></i></button>
                        <button type="button"><i class="fas fa-link"></i></button>
                    </div>
                    <textarea id="templateContent" required></textarea>
                </div>
                <div class="form-group">
                    <label>Available Variables</label>
                    <div style="display: flex; flex-wrap: wrap; gap: 10px;">
                        <span style="background: #f1faee; padding: 5px 10px; border-radius: 4px; font-size: 12px; color: #457b9d;">{first_name}</span>
                        <span style="background: #f1faee; padding: 5px 10px; border-radius: 4px; font-size: 12px; color: #457b9d;">{last_name}</span>
                        <span style="background: #f1faee; padding: 5px 10px; border-radius: 4px; font-size: 12px; color: #457b9d;">{job_title}</span>
                        <span style="background: #f1faee; padding: 5px 10px; border-radius: 4px; font-size: 12px; color: #457b9d;">{company_name}</span>
                        <span style="background: #f1faee; padding: 5px 10px; border-radius: 4px; font-size: 12px; color: #457b9d;">{reset_link}</span>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-danger" id="cancelTemplate">Cancel</button>
                    <button type="submit" class="btn btn-success">Save Template</button>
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
        const templateModal = document.getElementById('templateModal');
        
        // Open modals
        document.getElementById('addTemplateBtn').addEventListener('click', () => {
            templateModal.style.display = 'flex';
        });
        
        document.getElementById('createNewsletterBtn').addEventListener('click', () => {
            alert('In a real application, this would open a newsletter creation form');
        });
        
        // Close modals
        const closeButtons = document.querySelectorAll('.close, .btn-danger');
        closeButtons.forEach(button => {
            button.addEventListener('click', () => {
                templateModal.style.display = 'none';
            });
        });
        
        // Form submissions
        document.getElementById('templateForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Email template added successfully!');
            templateModal.style.display = 'none';
            this.reset();
        });
        
        document.getElementById('bulkEmailForm').addEventListener('submit', function(e) {
            e.preventDefault();
            const recipientType = document.getElementById('emailRecipients').value;
            const subject = document.getElementById('emailSubject').value;
            
            alert(`Bulk email scheduled for ${recipientType} with subject: ${subject}`);
            this.reset();
        });
        
        document.getElementById('notificationSettings').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Notification settings saved successfully!');
        });
        
        // Close modal when clicking outside
        window.addEventListener('click', (e) => {
            if (e.target === templateModal) templateModal.style.display = 'none';
        });
        
        // Show custom recipients field when custom option is selected
        document.getElementById('emailRecipients').addEventListener('change', function() {
            const customRecipients = document.getElementById('customRecipients');
            customRecipients.style.display = this.value === 'custom' ? 'block' : 'none';
        });
        
        // Action buttons
        document.querySelectorAll('.action-btn').forEach(button => {
            button.addEventListener('click', function() {
                const action = this.textContent.trim();
                const row = this.closest('tr');
                const name = row ? row.querySelector('td:first-child').textContent : 'Template';
                
                if (action === 'Edit') {
                    alert(`Edit functionality for ${name} would open here.`);
                } else if (action === 'Delete') {
                    if (confirm(`Are you sure you want to delete ${name}?`)) {
                        alert(`${name} has been deleted.`);
                    }
                } else if (action === 'View') {
                    alert(`View details for ${name}`);
                } else if (action === 'Reuse' || action === 'Duplicate') {
                    alert(`Duplicate functionality for ${name}`);
                } else if (action === 'Send') {
                    alert(`Send functionality for ${name}`);
                } else if (action === 'Review' || action === 'Approve' || action === 'Notify') {
                    alert(`${action} functionality would be performed.`);
                }
            });
        });
    </script>
</body>
</html>
