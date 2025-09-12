<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Security & Settings</title>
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
            background: linear-gradient(135deg, #c5d5e4 0%, #e9eef4 100%);
            color: #4a6fa5;
            padding: 20px 0;
            border-radius: 12px;
            margin-bottom: 30px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            border: 1px solid #dde4eb;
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
            background: #c5d5e4;
            color: #2c3e50;
        }
        
        .tab:hover:not(.active) {
            background: #e9eef4;
            color: #4a6fa5;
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
            color: #2c3e50;
        }
        
        h3 {
            font-size: 18px;
            color: #4a6fa5;
            margin-bottom: 15px;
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
            background-color: #c5d5e4;
            color: #2c3e50;
        }
        
        .btn-primary:hover {
            background-color: #b5c8db;
        }
        
        .btn-success {
            background-color: #c6e6c6;
            color: #2c3e50;
        }
        
        .btn-success:hover {
            background-color: #b5d9b5;
        }
        
        .btn-danger {
            background-color: #f5c6cb;
            color: #2c3e50;
        }
        
        .btn-danger:hover {
            background-color: #f1b3ba;
        }
        
        .btn-warning {
            background-color: #ffeaa7;
            color: #2c3e50;
        }
        
        .btn-warning:hover {
            background-color: #ffe594;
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
            color: #4a6fa5;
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
        
        .stat-users {
            color: #4a6fa5;
        }
        
        .stat-logs {
            color: #6c757d;
        }
        
        .stat-backups {
            color: #52b788;
        }
        
        .stat-security {
            color: #e63946;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #4a6fa5;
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
            min-height: 100px;
            resize: vertical;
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
            width: 500px;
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
        
        .user-list {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }
        
        .user-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s ease;
            border: 1px solid #e6ecf0;
        }
        
        .user-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }
        
        .user-name {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 10px;
            color: #4a6fa5;
        }
        
        .user-role {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            margin-bottom: 10px;
        }
        
        .role-superadmin {
            background: #ffeaa7;
            color: #2c3e50;
        }
        
        .role-moderator {
            background: #c6e6c6;
            color: #2c3e50;
        }
        
        .role-admin {
            background: #c5d5e4;
            color: #2c3e50;
        }
        
        .user-details {
            color: #657786;
            margin-bottom: 15px;
        }
        
        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .status-success {
            background: #e6f2e6;
            color: #2e7d32;
        }
        
        .status-warning {
            background: #fff3e0;
            color: #f57c00;
        }
        
        .status-danger {
            background: #ffebee;
            color: #d32f2f;
        }
        
        .status-info {
            background: #e8eaf6;
            color: #3949ab;
        }
        
        .backup-list {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }
        
        .backup-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s ease;
            border: 1px solid #e6ecf0;
        }
        
        .backup-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }
        
        .backup-name {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 10px;
            color: #4a6fa5;
        }
        
        .backup-details {
            color: #657786;
            margin-bottom: 15px;
        }
        
        .settings-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }
        
        .setting-group {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            border: 1px solid #e6ecf0;
        }
        
        .setting-item {
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 1px solid #e6ecf0;
        }
        
        .setting-item:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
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
            
            .user-list, .backup-list, .settings-grid {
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
            <h1><i class="fas fa-shield-alt"></i> Security & Settings</h1>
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
                <h3>Admin Users</h3>
                <div class="stat-number stat-users">24</div>
                <p>Active administrators</p>
            </div>
            <div class="stat-card">
                <h3>Security Logs</h3>
                <div class="stat-number stat-logs">1,247</div>
                <p>Events in last 30 days</p>
            </div>
            <div class="stat-card">
                <h3>Backups</h3>
                <div class="stat-number stat-backups">18</div>
                <p>System backups</p>
            </div>
            <div class="stat-card">
                <h3>Security Score</h3>
                <div class="stat-number stat-security">92%</div>
                <p>System security rating</p>
            </div>
        </div>

        <div class="tabs">
            <div class="tab active" data-tab="users">Admin Users</div>
            <div class="tab" data-tab="profile">Profile & Password</div>
            <div class="tab" data-tab="settings">Site Settings</div>
            <div class="tab" data-tab="security">Security Logs</div>
            <div class="tab" data-tab="backup">Backup & Restore</div>
        </div>

        <!-- Admin Users Tab -->
        <div class="tab-content active" id="users-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Admin User Management</h2>
                    <button class="btn btn-primary" id="addUserBtn">
                        <i class="fas fa-plus"></i> Add New Admin
                    </button>
                </div>
                
                <div class="user-list">
                    <div class="user-card">
                        <div class="user-name">Sarah Johnson</div>
                        <div class="user-role role-superadmin">Super Admin</div>
                        <div class="user-details">
                            <p><i class="fas fa-envelope"></i> sarah@example.com</p>
                            <p><i class="fas fa-calendar"></i> Last login: 2023-07-20 14:30</p>
                        </div>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Remove</button>
                        </div>
                    </div>
                    
                    <div class="user-card">
                        <div class="user-name">Michael Brown</div>
                        <div class="user-role role-superadmin">Super Admin</div>
                        <div class="user-details">
                            <p><i class="fas fa-envelope"></i> michael@example.com</p>
                            <p><i class="fas fa-calendar"></i> Last login: 2023-07-19 09:15</p>
                        </div>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Remove</button>
                        </div>
                    </div>
                    
                    <div class="user-card">
                        <div class="user-name">Emma Wilson</div>
                        <div class="user-role role-admin">Admin</div>
                        <div class="user-details">
                            <p><i class="fas fa-envelope"></i> emma@example.com</p>
                            <p><i class="fas fa-calendar"></i> Last login: 2023-07-18 11:45</p>
                        </div>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Remove</button>
                        </div>
                    </div>
                    
                    <div class="user-card">
                        <div class="user-name">David Miller</div>
                        <div class="user-role role-moderator">Moderator</div>
                        <div class="user-details">
                            <p><i class="fas fa-envelope"></i> david@example.com</p>
                            <p><i class="fas fa-calendar"></i> Last login: 2023-07-17 16:20</p>
                        </div>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Remove</button>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="card">
                <div class="card-header">
                    <h2>Admin Roles & Permissions</h2>
                </div>
                
                <div class="data-table">
                    <table>
                        <thead>
                            <tr>
                                <th>Role</th>
                                <th>Permissions</th>
                                <th>Users</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td><span class="user-role role-superadmin">Super Admin</span></td>
                                <td>Full system access, all permissions</td>
                                <td>2</td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                </td>
                            </tr>
                            <tr>
                                <td><span class="user-role role-admin">Admin</span></td>
                                <td>Most system access, limited user management</td>
                                <td>5</td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                </td>
                            </tr>
                            <tr>
                                <td><span class="user-role role-moderator">Moderator</span></td>
                                <td>Content moderation, limited access</td>
                                <td>17</td>
                                <td class="action-cell">
                                    <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Profile & Password Tab -->
        <div class="tab-content" id="profile-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Profile Information</h2>
                </div>
                
                <form id="profileForm">
                    <div class="form-group">
                        <label for="profileName">Full Name</label>
                        <input type="text" id="profileName" value="Sarah Johnson" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="profileEmail">Email Address</label>
                        <input type="email" id="profileEmail" value="sarah@example.com" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="profileRole">Role</label>
                        <input type="text" id="profileRole" value="Super Admin" disabled>
                    </div>
                    
                    <div class="form-group">
                        <label for="profileBio">Bio</label>
                        <textarea id="profileBio">System administrator with full access rights</textarea>
                    </div>
                    
                    <div class="form-group">
                        <button type="submit" class="btn btn-success"><i class="fas fa-save"></i> Update Profile</button>
                    </div>
                </form>
            </div>
            
            <div class="card">
                <div class="card-header">
                    <h2>Change Password</h2>
                </div>
                
                <form id="passwordForm">
                    <div class="form-group">
                        <label for="currentPassword">Current Password</label>
                        <input type="password" id="currentPassword" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="newPassword">New Password</label>
                        <input type="password" id="newPassword" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="confirmPassword">Confirm New Password</label>
                        <input type="password" id="confirmPassword" required>
                    </div>
                    
                    <div class="form-group">
                        <button type="submit" class="btn btn-success"><i class="fas fa-key"></i> Change Password</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Site Settings Tab -->
        <div class="tab-content" id="settings-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Site Configuration</h2>
                </div>
                
                <form id="siteSettingsForm">
                    <div class="form-group">
                        <label for="siteName">Site Name</label>
                        <input type="text" id="siteName" value="JobPortal Pro" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="siteDescription">Site Description</label>
                        <textarea id="siteDescription">The premier job portal connecting employers and job seekers</textarea>
                    </div>
                    
                    <div class="form-group">
                        <label for="adminEmail">Admin Email</label>
                        <input type="email" id="adminEmail" value="admin@jobportal.com" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="timezone">Timezone</label>
                        <select id="timezone" required>
                            <option value="UTC-5">Eastern Time (UTC-5)</option>
                            <option value="UTC-6">Central Time (UTC-6)</option>
                            <option value="UTC-7" selected>Mountain Time (UTC-7)</option>
                            <option value="UTC-8">Pacific Time (UTC-8)</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="dateFormat">Date Format</label>
                        <select id="dateFormat" required>
                            <option value="MM/DD/YYYY" selected>MM/DD/YYYY</option>
                            <option value="DD/MM/YYYY">DD/MM/YYYY</option>
                            <option value="YYYY-MM-DD">YYYY-MM-DD</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <button type="submit" class="btn btn-success"><i class="fas fa-save"></i> Save Settings</button>
                    </div>
                </form>
            </div>
            
            <div class="card">
                <div class="card-header">
                    <h2>Email Configuration</h2>
                </div>
                
                <form id="emailSettingsForm">
                    <div class="form-group">
                        <label for="smtpHost">SMTP Host</label>
                        <input type="text" id="smtpHost" value="smtp.jobportal.com" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="smtpPort">SMTP Port</label>
                        <input type="number" id="smtpPort" value="587" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="smtpUsername">SMTP Username</label>
                        <input type="text" id="smtpUsername" value="noreply@jobportal.com" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="smtpPassword">SMTP Password</label>
                        <input type="password" id="smtpPassword" value="********" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="emailEncryption">Encryption</label>
                        <select id="emailEncryption" required>
                            <option value="tls" selected>TLS</option>
                            <option value="ssl">SSL</option>
                            <option value="none">None</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <button type="submit" class="btn btn-success"><i class="fas fa-save"></i> Save Email Settings</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Security Logs Tab -->
        <div class="tab-content" id="security-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Security Event Logs</h2>
                    <div class="header-actions">
                        <button class="btn btn-primary">
                            <i class="fas fa-download"></i> Export Logs
                        </button>
                    </div>
                </div>
                
                <div class="data-table">
                    <table>
                        <thead>
                            <tr>
                                <th>Date & Time</th>
                                <th>User</th>
                                <th>Event</th>
                                <th>IP Address</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>2023-07-20 14:30:15</td>
                                <td>Sarah Johnson</td>
                                <td>Successful login</td>
                                <td>192.168.1.105</td>
                                <td><span class="status-badge status-success">Success</span></td>
                            </tr>
                            <tr>
                                <td>2023-07-20 13:15:42</td>
                                <td>Unknown</td>
                                <td>Failed login attempt</td>
                                <td>104.218.32.76</td>
                                <td><span class="status-badge status-danger">Failed</span></td>
                            </tr>
                            <tr>
                                <td>2023-07-20 12:05:18</td>
                                <td>Michael Brown</td>
                                <td>Password changed</td>
                                <td>192.168.1.102</td>
                                <td><span class="status-badge status-success">Success</span></td>
                            </tr>
                            <tr>
                                <td>2023-07-20 10:45:33</td>
                                <td>Emma Wilson</td>
                                <td>User role modified</td>
                                <td>192.168.1.110</td>
                                <td><span class="status-badge status-success">Success</span></td>
                            </tr>
                            <tr>
                                <td>2023-07-20 09:20:57</td>
                                <td>Unknown</td>
                                <td>Multiple failed login attempts</td>
                                <td>187.204.32.11</td>
                                <td><span class="status-badge status-warning">Warning</span></td>
                            </tr>
                            <tr>
                                <td>2023-07-19 16:40:22</td>
                                <td>David Miller</td>
                                <td>Database backup initiated</td>
                                <td>192.168.1.115</td>
                                <td><span class="status-badge status-info">Info</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Backup & Restore Tab -->
        <div class="tab-content" id="backup-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Database Backups</h2>
                    <button class="btn btn-success" id="createBackupBtn">
                        <i class="fas fa-plus"></i> Create New Backup
                    </button>
                </div>
                
                <div class="backup-list">
                    <div class="backup-card">
                        <div class="backup-name">Full Backup - July 20, 2023</div>
                        <div class="backup-details">
                            <p><i class="fas fa-database"></i> Size: 2.4 GB</p>
                            <p><i class="fas fa-calendar"></i> Created: 2023-07-20 09:30</p>
                            <p><i class="fas fa-user"></i> By: Sarah Johnson</p>
                        </div>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-download"></i> Download</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                        </div>
                    </div>
                    
                    <div class="backup-card">
                        <div class="backup-name">Incremental Backup - July 19, 2023</div>
                        <div class="backup-details">
                            <p><i class="fas fa-database"></i> Size: 450 MB</p>
                            <p><i class="fas fa-calendar"></i> Created: 2023-07-19 09:30</p>
                            <p><i class="fas fa-user"></i> By: System</p>
                        </div>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-download"></i> Download</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                        </div>
                    </div>
                    
                    <div class="backup-card">
                        <div class="backup-name">Full Backup - July 15, 2023</div>
                        <div class="backup-details">
                            <p><i class="fas fa-database"></i> Size: 2.3 GB</p>
                            <p><i class="fas fa-calendar"></i> Created: 2023-07-15 09:30</p>
                            <p><i class="fas fa-user"></i> By: System</p>
                        </div>
                        <div class="action-cell">
                            <button class="btn btn-primary action-btn"><i class="fas fa-download"></i> Download</button>
                            <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="card">
                <div class="card-header">
                    <h2>Restore Database</h2>
                </div>
                
                <form id="restoreForm">
                    <div class="form-group">
                        <label for="backupFile">Select Backup File</label>
                        <select id="backupFile" required>
                            <option value="">Select a backup to restore</option>
                            <option value="backup1">Full Backup - July 20, 2023</option>
                            <option value="backup2">Incremental Backup - July 19, 2023</option>
                            <option value="backup3">Full Backup - July 15, 2023</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label>
                            <input type="checkbox" required> I understand that this will replace all current data
                        </label>
                    </div>
                    
                    <div class="form-group">
                        <button type="submit" class="btn btn-warning"><i class="fas fa-undo"></i> Restore Database</button>
                    </div>
                </form>
            </div>
            
            <div class="card">
                <div class="card-header">
                    <h2>Backup Settings</h2>
                </div>
                
                <form id="backupSettingsForm">
                    <div class="form-group">
                        <label for="backupFrequency">Backup Frequency</label>
                        <select id="backupFrequency" required>
                            <option value="daily">Daily</option>
                            <option value="weekly" selected>Weekly</option>
                            <option value="monthly">Monthly</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="backupType">Backup Type</label>
                        <select id="backupType" required>
                            <option value="full">Full Backup</option>
                            <option value="incremental" selected>Incremental</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="backupRetention">Retention Period (days)</label>
                        <input type="number" id="backupRetention" value="30" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="backupLocation">Storage Location</label>
                        <select id="backupLocation" required>
                            <option value="local" selected>Local Server</option>
                            <option value="cloud">Cloud Storage</option>
                            <option value="both">Both</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <button type="submit" class="btn btn-success"><i class="fas fa-save"></i> Save Backup Settings</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Add User Modal -->
    <div class="modal" id="userModal">
        <div class="modal-content">
            <div class="modal-header">
                <h2>Add New Admin User</h2>
                <span class="close">&times;</span>
            </div>
            <form id="userForm">
                <div class="form-group">
                    <label for="userName">Full Name</label>
                    <input type="text" id="userName" required>
                </div>
                
                <div class="form-group">
                    <label for="userEmail">Email Address</label>
                    <input type="email" id="userEmail" required>
                </div>
                
                <div class="form-group">
                    <label for="userRole">Role</label>
                    <select id="userRole" required>
                        <option value="superadmin">Super Admin</option>
                        <option value="admin">Admin</option>
                        <option value="moderator">Moderator</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="userPassword">Temporary Password</label>
                    <input type="password" id="userPassword" required>
                </div>
                
                <div class="modal-footer">
                    <button type="button" class="btn btn-danger" id="cancelUser">Cancel</button>
                    <button type="submit" class="btn btn-success">Create User</button>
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
        const userModal = document.getElementById('userModal');
        
        // Open modals
        document.getElementById('addUserBtn').addEventListener('click', () => {
            userModal.style.display = 'flex';
        });
        
        document.getElementById('createBackupBtn').addEventListener('click', () => {
            alert('Database backup process started. This may take several minutes.');
        });
        
        // Close modals
        const closeButtons = document.querySelectorAll('.close, .btn-danger');
        closeButtons.forEach(button => {
            button.addEventListener('click', () => {
                userModal.style.display = 'none';
            });
        });
        
        // Form submissions
        document.getElementById('userForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Admin user created successfully!');
            userModal.style.display = 'none';
            this.reset();
        });
        
        document.getElementById('profileForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Profile updated successfully!');
        });
        
        document.getElementById('passwordForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Password changed successfully!');
            this.reset();
        });
        
        document.getElementById('siteSettingsForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Site settings saved successfully!');
        });
        
        document.getElementById('emailSettingsForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Email settings saved successfully!');
        });
        
        document.getElementById('backupSettingsForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Backup settings saved successfully!');
        });
        
        document.getElementById('restoreForm').addEventListener('submit', function(e) {
            e.preventDefault();
            if (confirm('Are you sure you want to restore from backup? This will replace all current data.')) {
                alert('Database restoration process started. This may take several minutes.');
            }
        });
        
        // Close modal when clicking outside
        window.addEventListener('click', (e) => {
            if (e.target === userModal) userModal.style.display = 'none';
        });
        
        // Action buttons
        document.querySelectorAll('.action-btn').forEach(button => {
            button.addEventListener('click', function() {
                const action = this.textContent.trim();
                const card = this.closest('.user-card') || this.closest('.backup-card');
                const name = card ? card.querySelector('.user-name') || card.querySelector('.backup-name') : null;
                const itemName = name ? name.textContent : 'Item';
                
                if (action === 'Edit') {
                    alert(`Edit functionality for ${itemName} would open here.`);
                } else if (action === 'Remove' || action === 'Delete') {
                    if (confirm(`Are you sure you want to delete ${itemName}?`)) {
                        alert(`${itemName} has been deleted.`);
                    }
                } else if (action === 'Download') {
                    alert(`Download functionality for ${itemName}`);
                }
            });
        });
    </script>
</body>
</html>