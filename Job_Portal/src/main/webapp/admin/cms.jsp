<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Content Management System</title>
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
            background: linear-gradient(135deg, #8E2DE2 0%, #4A00E0 100%);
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
            background: #6a11cb;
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
        
        input, select, textarea {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 16px;
        }
        
        textarea {
            min-height: 150px;
            resize: vertical;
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
            width: 600px;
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
        
        .modal-footer {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 20px;
        }
        
        .banner-preview {
            width: 100%;
            height: 150px;
            background-color: #f0f0f0;
            border-radius: 6px;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }
        
        .banner-preview img {
            max-width: 100%;
            max-height: 100%;
        }
        
        .faq-item {
            border: 1px solid #eee;
            border-radius: 6px;
            margin-bottom: 15px;
            overflow: hidden;
        }
        
        .faq-question {
            padding: 15px;
            background: #f8f9fa;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .faq-answer {
            padding: 15px;
            background: white;
            border-top: 1px solid #eee;
        }
        
        .editor-toolbar {
            background: #f8f9fa;
            padding: 10px;
            border-radius: 6px 6px 0 0;
            border: 1px solid #ddd;
            border-bottom: none;
        }
        
        .editor-toolbar button {
            background: white;
            border: 1px solid #ddd;
            border-radius: 4px;
            padding: 5px 10px;
            margin-right: 5px;
            cursor: pointer;
        }
        
        .editor-content {
            border: 1px solid #ddd;
            border-radius: 0 0 6px 6px;
            padding: 15px;
            min-height: 200px;
        }
        
        .status-badge {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .status-active {
            background: #e8f5e9;
            color: #388e3c;
        }
        
        .status-inactive {
            background: #ffebee;
            color: #d32f2f;
        }
        
        @media (max-width: 768px) {
            .tabs {
                flex-direction: column;
            }
            
            .action-cell {
                flex-direction: column;
            }
            
            .modal-content {
                width: 95%;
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
            <h1><i class="fas fa-cog"></i> Content Management System</h1>
            <p>Manage website content, banners, and FAQs</p>
        </div>
    </header>

    <div class="container">
        <div class="tabs">
            <div class="tab active" data-tab="pages">Static Pages</div>
            <div class="tab" data-tab="banners">Banners & Ads</div>
            <div class="tab" data-tab="faqs">FAQ Management</div>
            <div class="tab" data-tab="blog">Blog/News</div>
        </div>

        <!-- Static Pages Tab -->
        <div class="tab-content active" id="pages-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Static Pages</h2>
                    <button class="btn btn-primary" id="addPageBtn">
                        <i class="fas fa-plus"></i> Add New Page
                    </button>
                </div>
                <table>
                    <thead>
                        <tr>
                            <th>Page Title</th>
                            <th>Slug</th>
                            <th>Last Updated</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>About Us</td>
                            <td>/about-us</td>
                            <td>2023-07-15</td>
                            <td><span class="status-badge status-active">Active</span></td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>Contact Us</td>
                            <td>/contact-us</td>
                            <td>2023-07-10</td>
                            <td><span class="status-badge status-active">Active</span></td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>Terms & Conditions</td>
                            <td>/terms</td>
                            <td>2023-06-28</td>
                            <td><span class="status-badge status-active">Active</span></td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>Privacy Policy</td>
                            <td>/privacy</td>
                            <td>2023-06-20</td>
                            <td><span class="status-badge status-active">Active</span></td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Banners & Ads Tab -->
        <div class="tab-content" id="banners-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Homepage Banners & Ads</h2>
                    <button class="btn btn-primary" id="addBannerBtn">
                        <i class="fas fa-plus"></i> Add New Banner
                    </button>
                </div>
                <table>
                    <thead>
                        <tr>
                            <th>Banner Name</th>
                            <th>Preview</th>
                            <th>Link</th>
                            <th>Position</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>Main Hero Banner</td>
                            <td><div class="banner-preview"><img src="https://via.placeholder.com/300x100?text=Hero+Banner" alt="Banner Preview"></div></td>
                            <td>/jobs</td>
                            <td>Top</td>
                            <td><span class="status-badge status-active">Active</span></td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>Sidebar Ad</td>
                            <td><div class="banner-preview"><img src="https://via.placeholder.com/150x200?text=Sidebar+Ad" alt="Banner Preview"></div></td>
                            <td>/promotion</td>
                            <td>Sidebar</td>
                            <td><span class="status-badge status-active">Active</span></td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>Bottom Banner</td>
                            <td><div class="banner-preview"><img src="https://via.placeholder.com/728x90?text=Bottom+Banner" alt="Banner Preview"></div></td>
                            <td>/register</td>
                            <td>Bottom</td>
                            <td><span class="status-badge status-inactive">Inactive</span></td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- FAQ Management Tab -->
        <div class="tab-content" id="faqs-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Frequently Asked Questions</h2>
                    <button class="btn btn-primary" id="addFaqBtn">
                        <i class="fas fa-plus"></i> Add New FAQ
                    </button>
                </div>
                
                <div class="faq-list">
                    <div class="faq-item">
                        <div class="faq-question">
                            How do I create an account on the job portal?
                            <div>
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </div>
                        </div>
                        <div class="faq-answer">
                            To create an account, click on the 'Sign Up' button at the top right corner of the page. Fill in your details including name, email address, and password. Once submitted, you'll receive a confirmation email to activate your account.
                        </div>
                    </div>
                    
                    <div class="faq-item">
                        <div class="faq-question">
                            How can employers post job openings?
                            <div>
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </div>
                        </div>
                        <div class="faq-answer">
                            Employers need to register for an employer account. Once logged in, click on 'Post a Job' in the dashboard. Fill in the job details including title, description, requirements, and application deadline. Your job posting will be reviewed and activated within 24 hours.
                        </div>
                    </div>
                    
                    <div class="faq-item">
                        <div class="faq-question">
                            Is there a fee for job seekers to use the platform?
                            <div>
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </div>
                        </div>
                        <div class="faq-answer">
                            No, job seekers can create profiles, search for jobs, and apply to positions completely free of charge. Some premium features may require a subscription, but basic functionality is free.
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Blog/News Tab -->
        <div class="tab-content" id="blog-tab">
            <div class="card">
                <div class="card-header">
                    <h2>Blog & News Articles</h2>
                    <button class="btn btn-primary" id="addArticleBtn">
                        <i class="fas fa-plus"></i> Add New Article
                    </button>
                </div>
                <table>
                    <thead>
                        <tr>
                            <th>Title</th>
                            <th>Category</th>
                            <th>Publish Date</th>
                            <th>Author</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>10 Tips for Remote Job Interviews</td>
                            <td>Career Advice</td>
                            <td>2023-07-18</td>
                            <td>John Smith</td>
                            <td><span class="status-badge status-active">Published</span></td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>Top In-Demand Tech Skills for 2023</td>
                            <td>Industry News</td>
                            <td>2023-07-10</td>
                            <td>Sarah Johnson</td>
                            <td><span class="status-badge status-active">Published</span></td>
                            <td class="action-cell">
                                <button class="btn btn-primary action-btn"><i class="fas fa-edit"></i> Edit</button>
                                <button class="btn btn-danger action-btn"><i class="fas fa-trash"></i> Delete</button>
                            </td>
                        </tr>
                        <tr>
                            <td>How to Write a Standout Resume</td>
                            <td>Career Advice</td>
                            <td>2023-07-05</td>
                            <td>Michael Brown</td>
                            <td><span class="status-badge status-inactive">Draft</span></td>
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

    <!-- Add Page Modal -->
    <div class="modal" id="pageModal">
        <div class="modal-content">
            <div class="modal-header">
                <h2>Add New Page</h2>
                <span class="close">&times;</span>
            </div>
            <form id="pageForm">
                <div class="form-group">
                    <label for="pageTitle">Page Title</label>
                    <input type="text" id="pageTitle" required>
                </div>
                <div class="form-group">
                    <label for="pageSlug">Slug</label>
                    <input type="text" id="pageSlug" required>
                </div>
                <div class="form-group">
                    <label for="pageContent">Content</label>
                    <div class="editor-toolbar">
                        <button type="button"><i class="fas fa-bold"></i></button>
                        <button type="button"><i class="fas fa-italic"></i></button>
                        <button type="button"><i class="fas fa-underline"></i></button>
                        <button type="button"><i class="fas fa-list-ul"></i></button>
                        <button type="button"><i class="fas fa-list-ol"></i></button>
                        <button type="button"><i class="fas fa-link"></i></button>
                    </div>
                    <textarea id="pageContent" required></textarea>
                </div>
                <div class="form-group">
                    <label for="pageStatus">Status</label>
                    <select id="pageStatus" required>
                        <option value="active">Active</option>
                        <option value="inactive">Inactive</option>
                    </select>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-danger" id="cancelPage">Cancel</button>
                    <button type="submit" class="btn btn-success">Save Page</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Add Banner Modal -->
    <div class="modal" id="bannerModal">
        <div class="modal-content">
            <div class="modal-header">
                <h2>Add New Banner</h2>
                <span class="close">&times;</span>
            </div>
            <form id="bannerForm">
                <div class="form-group">
                    <label for="bannerName">Banner Name</label>
                    <input type="text" id="bannerName" required>
                </div>
                <div class="form-group">
                    <label for="bannerImage">Banner Image</label>
                    <input type="file" id="bannerImage" required>
                    <div class="banner-preview" id="bannerPreview">
                        <span>Preview will appear here</span>
                    </div>
                </div>
                <div class="form-group">
                    <label for="bannerLink">Link URL</label>
                    <input type="url" id="bannerLink" required>
                </div>
                <div class="form-group">
                    <label for="bannerPosition">Position</label>
                    <select id="bannerPosition" required>
                        <option value="top">Top</option>
                        <option value="sidebar">Sidebar</option>
                        <option value="bottom">Bottom</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="bannerStatus">Status</label>
                    <select id="bannerStatus" required>
                        <option value="active">Active</option>
                        <option value="inactive">Inactive</option>
                    </select>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-danger" id="cancelBanner">Cancel</button>
                    <button type="submit" class="btn btn-success">Save Banner</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Add FAQ Modal -->
    <div class="modal" id="faqModal">
        <div class="modal-content">
            <div class="modal-header">
                <h2>Add New FAQ</h2>
                <span class="close">&times;</span>
            </div>
            <form id="faqForm">
                <div class="form-group">
                    <label for="faqQuestion">Question</label>
                    <input type="text" id="faqQuestion" required>
                </div>
                <div class="form-group">
                    <label for="faqAnswer">Answer</label>
                    <textarea id="faqAnswer" required></textarea>
                </div>
                <div class="form-group">
                    <label for="faqCategory">Category</label>
                    <select id="faqCategory" required>
                        <option value="general">General</option>
                        <option value="jobseekers">Job Seekers</option>
                        <option value="employers">Employers</option>
                        <option value="payments">Payments</option>
                    </select>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-danger" id="cancelFaq">Cancel</button>
                    <button type="submit" class="btn btn-success">Save FAQ</button>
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
                const content = document.getElementById(tabName + "-tab");
                if (content) {
                    content.classList.add('active');
                }
//                document.getElementById(`${tabName}-tab`).classList.add('active');
            });
        });
        
        // Modal functionality
        const pageModal = document.getElementById('pageModal');
        const bannerModal = document.getElementById('bannerModal');
        const faqModal = document.getElementById('faqModal');
        
        // Open modals
        document.getElementById('addPageBtn').addEventListener('click', () => {
            pageModal.style.display = 'flex';
        });
        
        document.getElementById('addBannerBtn').addEventListener('click', () => {
            bannerModal.style.display = 'flex';
        });
        
        document.getElementById('addFaqBtn').addEventListener('click', () => {
            faqModal.style.display = 'flex';
        });
        
        document.getElementById('addArticleBtn').addEventListener('click', () => {
            alert('In a real application, this would open a blog post editor');
        });
        
        // Close modals
        const closeButtons = document.querySelectorAll('.close, .btn-danger');
        closeButtons.forEach(button => {
            button.addEventListener('click', () => {
                pageModal.style.display = 'none';
                bannerModal.style.display = 'none';
                faqModal.style.display = 'none';
            });
        });
        
        // Form submissions
        document.getElementById('pageForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Page saved successfully!');
            pageModal.style.display = 'none';
            this.reset();
        });
        
        document.getElementById('bannerForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Banner saved successfully!');
            bannerModal.style.display = 'none';
            this.reset();
        });
        
        document.getElementById('faqForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('FAQ saved successfully!');
            faqModal.style.display = 'none';
            this.reset();
        });
        
        // Close modal when clicking outside
        window.addEventListener('click', (e) => {
            if (e.target === pageModal) pageModal.style.display = 'none';
            if (e.target === bannerModal) bannerModal.style.display = 'none';
            if (e.target === faqModal) faqModal.style.display = 'none';
        });
        
        // Edit and Delete buttons
        document.querySelectorAll('.action-btn').forEach(button => {
            button.addEventListener('click', function() {
                const isEdit = this.classList.contains('btn-primary');
                const row = this.closest('tr') || this.closest('.faq-item');
                const name = row.querySelector('td:first-child') ? row.querySelector('td:first-child').textContent : 
                            row.querySelector('.faq-question').textContent.trim();
                
                if (isEdit) {
                    alert(`Edit functionality for "${name}" would open here.`);
                } else {
                    if (confirm(`Are you sure you want to delete "${name}"?`)) {
                        alert(`"${name}" has been deleted.`);
                    }
                }
            });
        });
        
        // Banner image preview
        document.getElementById('bannerImage').addEventListener('change', function(e) {
            const file = e.target.files[0];
            if (file) {
                const reader = new FileReader();
                reader.onload = function(e) {
                    const preview = document.getElementById('bannerPreview');
                    preview.innerHTML = `<img src="${e.target.result}" alt="Banner Preview">`;
                }
                reader.readAsDataURL(file);
            }
        });
        
        // FAQ toggle functionality
        document.querySelectorAll('.faq-question').forEach(question => {
            question.addEventListener('click', function(e) {
                if (!e.target.closest('button')) {
                    const answer = this.nextElementSibling;
                    answer.style.display = answer.style.display === 'none' ? 'block' : 'none';
                }
            });
        });
    </script>
</body>
</html>