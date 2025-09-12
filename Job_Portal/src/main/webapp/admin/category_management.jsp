<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Category & Skills Management</title>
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
            background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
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
            background: #4361ee;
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
            background-color: #4361ee;
            color: white;
        }
        
        .btn-primary:hover {
            background-color: #3a56d4;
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
            background-color: #d32f2f;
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
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #2d3748;
        }
        
        input, select {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 16px;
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
        
        .modal-footer {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 20px;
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
            color: #4361ee;
        }
        
        @media (max-width: 768px) {
            .tabs {
                flex-direction: column;
            }
            
            .stats {
                flex-direction: column;
            }
            
            .action-cell {
                flex-direction: column;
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
            <h1><i class="fas fa-cogs"></i> Category Management</h1>
            <p>Manage job categories, skills, and locations</p>
        </div>
    </header>

    <div class="container">
        <div class="stats">
            <div class="stat-card">
                <h3>Job Categories</h3>
                <div class="stat-number">12</div>
                <p>Active categories</p>
            </div>
            <div class="stat-card">
                <h3>Skills</h3>
                <div class="stat-number">87</div>
                <p>Total skills</p>
            </div>
            <div class="stat-card">
                <h3>Locations</h3>
                <div class="stat-number">24</div>
                <p>Countries, states & cities</p>
            </div>
        </div>

        <div class="tabs">
            <div class="tab active" data-tab="categories">Job Categories</div>
            <div class="tab" data-tab="skills">Skills</div>
            <div class="tab" data-tab="locations">Job Locations</div>
        </div>

        <!-- Categories Tab -->
        <div class="tab-content active" id="categories-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Job Categories</h2>
                    <button class="btn btn-primary" id="addCategoryBtn">
                        <i class="fas fa-plus"></i> Add Category
                    </button>
                </div>
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Category Name</th>
                            <th>Description</th>
                            <th>Jobs</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>CAT001</td>
                            <td>Information Technology</td>
                            <td>Software development, networking, cybersecurity</td>
                            <td>245</td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>CAT002</td>
                            <td>Banking & Finance</td>
                            <td>Banking, investment, accounting</td>
                            <td>187</td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>CAT003</td>
                            <td>Healthcare</td>
                            <td>Medical, nursing, pharmaceuticals</td>
                            <td>156</td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>CAT004</td>
                            <td>Marketing</td>
                            <td>Digital marketing, advertising, SEO</td>
                            <td>132</td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Skills Tab -->
        <div class="tab-content" id="skills-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Skills</h2>
                    <button class="btn btn-primary" id="addSkillBtn">
                        <i class="fas fa-plus"></i> Add Skill
                    </button>
                </div>
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Skill Name</th>
                            <th>Category</th>
                            <th>Jobs</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>SKL001</td>
                            <td>Java</td>
                            <td>Information Technology</td>
                            <td>78</td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>SKL002</td>
                            <td>Python</td>
                            <td>Information Technology</td>
                            <td>92</td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>SKL003</td>
                            <td>Sales</td>
                            <td>Marketing</td>
                            <td>65</td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>SKL004</td>
                            <td>Financial Analysis</td>
                            <td>Banking & Finance</td>
                            <td>43</td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Locations Tab -->
        <div class="tab-content" id="locations-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Job Locations</h2>
                    <button class="btn btn-primary" id="addLocationBtn">
                        <i class="fas fa-plus"></i> Add Location
                    </button>
                </div>
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Country</th>
                            <th>State/Region</th>
                            <th>City</th>
                            <th>Jobs</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>LOC001</td>
                            <td>United States</td>
                            <td>California</td>
                            <td>San Francisco</td>
                            <td>124</td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>LOC002</td>
                            <td>United Kingdom</td>
                            <td>England</td>
                            <td>London</td>
                            <td>98</td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>LOC003</td>
                            <td>Canada</td>
                            <td>Ontario</td>
                            <td>Toronto</td>
                            <td>76</td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>LOC004</td>
                            <td>Australia</td>
                            <td>New South Wales</td>
                            <td>Sydney</td>
                            <td>64</td>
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

    <!-- Add Category Modal -->
    <div class="modal" id="categoryModal">
        <div class="modal-content">
            <div class="modal-header">
                <h2>Add New Category</h2>
                <span class="close">&times;</span>
            </div>
            <form id="categoryForm">
                <div class="form-group">
                    <label for="categoryName">Category Name</label>
                    <input type="text" id="categoryName" required>
                </div>
                <div class="form-group">
                    <label for="categoryDescription">Description</label>
                    <input type="text" id="categoryDescription" required>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-danger" id="cancelCategory">Cancel</button>
                    <button type="submit" class="btn btn-success">Save Category</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Add Skill Modal -->
    <div class="modal" id="skillModal">
        <div class="modal-content">
            <div class="modal-header">
                <h2>Add New Skill</h2>
                <span class="close">&times;</span>
            </div>
            <form id="skillForm">
                <div class="form-group">
                    <label for="skillName">Skill Name</label>
                    <input type="text" id="skillName" required>
                </div>
                <div class="form-group">
                    <label for="skillCategory">Category</label>
                    <select id="skillCategory" required>
                        <option value="">Select a category</option>
                        <option value="IT">Information Technology</option>
                        <option value="Finance">Banking & Finance</option>
                        <option value="Healthcare">Healthcare</option>
                        <option value="Marketing">Marketing</option>
                    </select>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-danger" id="cancelSkill">Cancel</button>
                    <button type="submit" class="btn btn-success">Save Skill</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Add Location Modal -->
    <div class="modal" id="locationModal">
        <div class="modal-content">
            <div class="modal-header">
                <h2>Add New Location</h2>
                <span class="close">&times;</span>
            </div>
            <form id="locationForm">
                <div class="form-group">
                    <label for="country">Country</label>
                    <input type="text" id="country" required>
                </div>
                <div class="form-group">
                    <label for="state">State/Region</label>
                    <input type="text" id="state" required>
                </div>
                <div class="form-group">
                    <label for="city">City</label>
                    <input type="text" id="city" required>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-danger" id="cancelLocation">Cancel</button>
                    <button type="submit" class="btn btn-success">Save Location</button>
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
        const categoryModal = document.getElementById('categoryModal');
        const skillModal = document.getElementById('skillModal');
        const locationModal = document.getElementById('locationModal');
        
        // Open modals
        document.getElementById('addCategoryBtn').addEventListener('click', () => {
            categoryModal.style.display = 'flex';
        });
        
        document.getElementById('addSkillBtn').addEventListener('click', () => {
            skillModal.style.display = 'flex';
        });
        
        document.getElementById('addLocationBtn').addEventListener('click', () => {
            locationModal.style.display = 'flex';
        });
        
        // Close modals
        const closeButtons = document.querySelectorAll('.close, .btn-danger');
        closeButtons.forEach(button => {
            button.addEventListener('click', () => {
                categoryModal.style.display = 'none';
                skillModal.style.display = 'none';
                locationModal.style.display = 'none';
            });
        });
        
        // Form submissions
        document.getElementById('categoryForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Category added successfully!');
            categoryModal.style.display = 'none';
            this.reset();
        });
        
        document.getElementById('skillForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Skill added successfully!');
            skillModal.style.display = 'none';
            this.reset();
        });
        
        document.getElementById('locationForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Location added successfully!');
            locationModal.style.display = 'none';
            this.reset();
        });
        
        // Close modal when clicking outside
        window.addEventListener('click', (e) => {
            if (e.target === categoryModal) categoryModal.style.display = 'none';
            if (e.target === skillModal) skillModal.style.display = 'none';
            if (e.target === locationModal) locationModal.style.display = 'none';
        });
        
        // Edit and Delete buttons
        document.querySelectorAll('.action-btn').forEach(button => {
            button.addEventListener('click', function() {
                const isEdit = this.classList.contains('btn-primary');
                const row = this.closest('tr');
                const id = row.querySelector('td:first-child').textContent;
                const name = row.querySelector('td:nth-child(2)').textContent;
                
                if (isEdit) {
                    alert(`Edit functionality for ${name} (${id}) would open here.`);
                } else {
                    if (confirm(`Are you sure you want to delete ${name}?`)) {
                        alert(`${name} has been deleted.`);
                    }
                }
            });
        });
    </script>
</body>
</html>