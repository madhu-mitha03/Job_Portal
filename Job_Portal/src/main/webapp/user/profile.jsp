<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - CareerConnect</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }
        
        :root {
            --primary: #4361ee;
            --primary-dark: #3a56d4;
            --secondary: #6c757d;
            --accent: #ff6b6b;
            --light: #f8f9fa;
            --dark: #212529;
            --success: #20bf6b;
        }
        
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            color: var(--dark);
            line-height: 1.6;
            min-height: 100vh;
            padding-bottom: 40px;
        }
        
        .container {
            width: 100%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 15px;
        }
        
        /* Header Styles */
        header {
            background-color: rgba(255, 255, 255, 0.95);
            box-shadow: 0 2px 15px rgba(0, 0, 0, 0.1);
            position: sticky;
            top: 0;
            z-index: 100;
            backdrop-filter: blur(10px);
        }
        
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 0;
        }
        
        .logo {
            font-size: 28px;
            font-weight: 700;
            color: var(--primary);
            text-decoration: none;
            display: flex;
            align-items: center;
        }
        
        .logo i {
            margin-right: 10px;
            color: var(--accent);
        }
        
        .nav-links {
            display: flex;
            list-style: none;
        }
        
        .nav-links li {
            margin-left: 30px;
            position: relative;
        }
        
        .nav-links a {
            text-decoration: none;
            color: var(--dark);
            font-weight: 500;
            transition: color 0.3s;
            padding: 5px 0;
        }
        
        .nav-links a:hover, .nav-links a.active {
            color: var(--primary);
        }
        
        .nav-links a::after {
            content: '';
            position: absolute;
            width: 0;
            height: 3px;
            bottom: 0;
            left: 0;
            background-color: var(--primary);
            transition: width 0.3s;
            border-radius: 3px;
        }
        
        .nav-links a:hover::after, .nav-links a.active::after {
            width: 100%;
        }
        
        .auth-buttons {
            display: flex;
            align-items: center;
        }
        
        .btn {
            padding: 10px 20px;
            border-radius: 30px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
            text-align: center;
            border: none;
        }
        
        .btn-logout {
            color: var(--primary);
            border: 2px solid var(--primary);
            margin-left: 15px;
        }
        
        .btn-logout:hover {
            background-color: var(--primary);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.3);
        }
        
        .navbar-text {
            color: var(--dark);
            font-weight: 500;
            margin-right: 15px;
        }
        
        /* Profile Page Styles */
        .profile-section {
            padding: 40px 0;
        }
        
        .profile-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .profile-header h1 {
            font-size: 32px;
            color: var(--dark);
            margin-bottom: 10px;
        }
        
        .profile-header p {
            color: var(--secondary);
            font-size: 18px;
        }
        
        .profile-content {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
        }
        
        .profile-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            margin-bottom: 30px;
        }
        
        .profile-card h3 {
            font-size: 20px;
            margin-bottom: 20px;
            color: var(--dark);
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-bottom: 15px;
            border-bottom: 2px solid var(--light);
        }
        
        .edit-btn {
            color: var(--primary);
            background: none;
            border: none;
            cursor: pointer;
            font-size: 16px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group:last-child {
            margin-bottom: 0;
        }
        
        .form-label {
            display: block;
            font-size: 14px;
            color: var(--secondary);
            margin-bottom: 8px;
            font-weight: 500;
        }
        
        .form-input {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e9ecef;
            border-radius: 10px;
            font-size: 16px;
            transition: border-color 0.3s;
        }
        
        .form-input:focus {
            outline: none;
            border-color: var(--primary);
        }
        
        .form-input[readonly] {
            background-color: var(--light);
            cursor: not-allowed;
        }
        
        .profile-avatar {
            display: flex;
            flex-direction: column;
            align-items: center;
            margin-bottom: 25px;
        }
        
        .avatar-img {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 48px;
            position: relative;
            margin-bottom: 15px;
        }
        
        .avatar-upload {
            position: absolute;
            bottom: 5px;
            right: 5px;
            background: var(--accent);
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            cursor: pointer;
        }
        
        .avatar-text {
            font-size: 14px;
            color: var(--secondary);
        }
        
        .skills-list {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 15px;
        }
        
        .skill-tag {
            background: var(--light);
            color: var(--primary);
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 14px;
            display: flex;
            align-items: center;
        }
        
        .skill-remove {
            margin-left: 8px;
            cursor: pointer;
            color: var(--accent);
        }
        
        .skill-input-group {
            display: flex;
            margin-top: 15px;
        }
        
        .skill-input {
            flex: 1;
            padding: 10px 15px;
            border: 2px solid #e9ecef;
            border-radius: 20px 0 0 20px;
            font-size: 14px;
        }
        
        .skill-add {
            background: var(--primary);
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 0 20px 20px 0;
            cursor: pointer;
        }
        
        .resume-actions {
            display: flex;
            gap: 15px;
            margin-top: 15px;
        }
        
        .resume-btn {
            padding: 10px 15px;
            border-radius: 8px;
            font-size: 14px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 5px;
        }
        
        .btn-download {
            background: var(--success);
            color: white;
            border: none;
        }
        
        .btn-upload {
            background: var(--primary);
            color: white;
            border: none;
        }
        
        .radio-group {
            display: flex;
            gap: 20px;
            margin-top: 8px;
        }
        
        .radio-option {
            display: flex;
            align-items: center;
            gap: 5px;
        }
        
        .action-buttons {
            display: flex;
            justify-content: flex-end;
            gap: 15px;
            margin-top: 30px;
        }
        
        .btn-primary {
            background: var(--primary);
            color: white;
        }
        
        .btn-primary:hover {
            background: var(--primary-dark);
        }
        
        .btn-outline {
            background: transparent;
            color: var(--primary);
            border: 2px solid var(--primary);
        }
        
        .btn-outline:hover {
            background: var(--primary);
            color: white;
        }
        
        .btn-danger {
            background: var(--accent);
            color: white;
        }
        
        .btn-danger:hover {
            background: #ff5252;
        }
        
        /* Toast notification */
        .toast {
            position: fixed;
            bottom: 20px;
            right: 20px;
            background-color: var(--success);
            color: white;
            padding: 15px 25px;
            border-radius: 8px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
            display: flex;
            align-items: center;
            gap: 10px;
            transform: translateY(100px);
            opacity: 0;
            transition: transform 0.3s, opacity 0.3s;
            z-index: 1000;
        }
        
        .toast.show {
            transform: translateY(0);
            opacity: 1;
        }
        
        .toast.error {
            background-color: var(--accent);
        }
        
        /* Loading spinner */
        .spinner {
            width: 20px;
            height: 20px;
            border: 3px solid rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            border-top-color: white;
            animation: spin 1s ease-in-out infinite;
            display: inline-block;
            margin-right: 10px;
        }
        
        @keyframes spin {
            to { transform: rotate(360deg); }
        }
        
        /* Responsive Design */
        @media (max-width: 992px) {
            .profile-content {
                grid-template-columns: 1fr;
            }
            
            .nav-links {
                display: none;
            }
        }
        
        @media (max-width: 768px) {
            .action-buttons {
                flex-direction: column;
            }
            
            .resume-actions {
                flex-direction: column;
            }
        }
        
        @media (max-width: 576px) {
            .radio-group {
                flex-direction: column;
                gap: 10px;
            }
        }
    </style>
</head>
<body>
    <!-- Header with Navigation -->
    <header>
        <div class="container">
            <nav class="navbar">
                <a href="home.jsp" class="logo">
                    <i class="fas fa-handshake"></i>CareerConnect
                </a>
                <ul class="nav-links">
                    <li><a href="home.jsp">Home</a></li>
                    <li><a href="jobs.jsp">Jobs</a></li>
                    <li><a href="career_resources.jsp">Career Resources</a></li>
                    <li><a href="user_dashboard.jsp">Dashboard</a></li>
                    <li><a href="profile.jsp" class="active">Profile</a></li>
                </ul>
                <div class="auth-buttons">
                    <span class="navbar-text" id="welcomeText">Welcome, Madhu</span>
                    <a href="logout.jsp" class="btn btn-logout">Logout</a>
                </div>
            </nav>
        </div>
    </header>

    <!-- Profile Section -->
    <section class="profile-section">
        <div class="container">
            <div class="profile-header">
                <h1>My Profile</h1>
                <p>Manage your personal and professional information</p>
            </div>
            
            <div class="profile-content">
                <div class="left-column">
                    <!-- Header Section -->
                    <div class="profile-card">
                        <h3>
                            Profile Information
                            <button class="edit-btn"><i class="fas fa-edit"></i> Edit</button>
                        </h3>
                        
                        <div class="profile-avatar">
                            <div class="avatar-img">
                                <i class="fas fa-user"></i>
                                <div class="avatar-upload">
                                    <i class="fas fa-camera"></i>
                                </div>
                            </div>
                            <div class="avatar-text">Click on camera icon to upload new photo</div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Full Name</label>
                            <input type="text" class="form-input" value="John Michael Doe" id="fullName">
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Email</label>
                            <input type="email" class="form-input" value="madhu@example.com" readonly>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Contact Number</label>
                            <input type="tel" class="form-input" value="+91 1234567890" id="contactNumber">
                        </div>
                    </div>
                    
                    <!-- Personal Information -->
                    <div class="profile-card">
                        <h3>
                            Personal Information
                            <button class="edit-btn"><i class="fas fa-edit"></i> Edit</button>
                        </h3>
                        
                        <div class="form-group">
                            <label class="form-label">Date of Birth</label>
                            <input type="date" class="form-input" value="1990-05-15" id="dob">
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Gender</label>
                            <select class="form-input" id="gender">
                                <option value="male" selected>Male</option>
                                <option value="female">Female</option>
                                <option value="other">Other</option>
                                <option value="prefer-not-to-say">Prefer not to say</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Address</label>
                            <input type="text" class="form-input" value="123 Main Street" placeholder="Street Address" id="street">
                        </div>
                        
                        <div class="form-group">
                            <input type="text" class="form-input" value="Bangalore" placeholder="City" id="city">
                        </div>
                        
                        <div class="form-group">
                            <input type="text" class="form-input" value="Karnataka" placeholder="State" id="state">
                        </div>
                        
                        <div class="form-group">
                            <input type="text" class="form-input" value="India" placeholder="Country" id="country">
                        </div>
                    </div>
                    
                    <!-- Account Settings -->
                    <div class="profile-card">
                        <h3>
                            Account Settings
                            <button class="edit-btn"><i class="fas fa-edit"></i> Edit</button>
                        </h3>
                        
                        <div class="form-group">
                            <label class="form-label">Change Password</label>
                            <input type="password" class="form-input" placeholder="Enter new password" id="newPassword">
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Confirm Password</label>
                            <input type="password" class="form-input" placeholder="Confirm new password" id="confirmPassword">
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Notification Preferences</label>
                            <div class="radio-group">
                                <label class="radio-option">
                                    <input type="checkbox" id="emailNotifications" checked> Email Notifications
                                </label>
                                <label class="radio-option">
                                    <input type="checkbox" id="jobAlerts" checked> Job Alerts
                                </label>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <button class="btn btn-danger"><i class="fas fa-trash-alt"></i> Delete Account</button>
                        </div>
                    </div>
                </div>
                
                <div class="right-column">
                    <!-- Professional Details -->
                    <div class="profile-card">
                        <h3>
                            Professional Details
                            <button class="edit-btn"><i class="fas fa-edit"></i> Edit</button>
                        </h3>
                        
                        <div class="form-group">
                            <label class="form-label">Current Job Title</label>
                            <input type="text" class="form-input" value="Senior Software Engineer" id="jobTitle">
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Years of Experience</label>
                            <input type="number" class="form-input" value="5" id="experience">
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Skills</label>
                            <div class="skills-list" id="skillsContainer">
                                <div class="skill-tag">Java <span class="skill-remove"><i class="fas fa-times"></i></span></div>
                                <div class="skill-tag">Spring Boot <span class="skill-remove"><i class="fas fa-times"></i></span></div>
                                <div class="skill-tag">JavaScript <span class="skill-remove"><i class="fas fa-times"></i></span></div>
                                <div class="skill-tag">React <span class="skill-remove"><i class="fas fa-times"></i></span></div>
                                <div class="skill-tag">Node.js <span class="skill-remove"><i class="fas fa-times"></i></span></div>
                            </div>
                            
                            <div class="skill-input-group">
                                <input type="text" class="skill-input" placeholder="Add a skill" id="skillInput">
                                <button class="skill-add"><i class="fas fa-plus"></i></button>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Resume</label>
                            <div class="resume-actions">
                                <button class="resume-btn btn-download"><i class="fas fa-download"></i> Download Resume</button>
                                <button class="resume-btn btn-upload"><i class="fas fa-upload"></i> Upload New</button>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Education -->
                    <div class="profile-card">
                        <h3>
                            Education
                            <button class="edit-btn"><i class="fas fa-edit"></i> Edit</button>
                        </h3>
                        
                        <div class="form-group">
                            <label class="form-label">Highest Qualification</label>
                            <select class="form-input" id="qualification">
                                <option value="bachelors" selected>Bachelor's Degree</option>
                                <option value="masters">Master's Degree</option>
                                <option value="phd">PhD</option>
                                <option value="diploma">Diploma</option>
                                <option value="other">Other</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">University/College</label>
                            <input type="text" class="form-input" value="Indian Institute of Technology, Delhi" id="university">
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Graduation Year</label>
                            <input type="number" class="form-input" value="2018" id="graduationYear">
                        </div>
                    </div>
                    
                    <!-- Job Preferences -->
                    <div class="profile-card">
                        <h3>
                            Job Preferences
                            <button class="edit-btn"><i class="fas fa-edit"></i> Edit</button>
                        </h3>
                        
                        <div class="form-group">
                            <label class="form-label">Preferred Job Role</label>
                            <input type="text" class="form-input" value="Senior Software Engineer" id="preferredRole">
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Preferred Location</label>
                            <input type="text" class="form-input" value="Bangalore, Hyderabad, Pune" id="preferredLocation">
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Expected Salary Range (₹ per annum)</label>
                            <div class="form-input" style="display: flex; align-items: center; gap: 10px;">
                                <input type="number" style="border: none; flex: 1;" placeholder="Min" value="1500000" id="minSalary">
                                <span>-</span>
                                <input type="number" style="border: none; flex: 1;" placeholder="Max" value="2500000" id="maxSalary">
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Employment Type</label>
                            <div class="radio-group">
                                <label class="radio-option">
                                    <input type="radio" name="employment-type" value="full-time" checked> Full-time
                                </label>
                                <label class="radio-option">
                                    <input type="radio" name="employment-type" value="part-time"> Part-time
                                </label>
                                <label class="radio-option">
                                    <input type="radio" name="employment-type" value="internship"> Internship
                                </label>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="action-buttons">
                <button class="btn btn-outline" id="cancelBtn">Cancel</button>
                <button class="btn btn-primary" id="saveChangesBtn">Save Changes</button>
            </div>
        </div>
    </section>

    <!-- Toast Notification -->
    <div class="toast" id="toast">
        <div class="spinner" id="toastSpinner"></div>
        <span id="toastMessage">Saving your changes...</span>
    </div>

    <script>
        // Function to get URL parameters
        function getUrlParameter(name) {
            name = name.replace(/[\[]/, '\\[').replace(/[\]]/, '\\]');
            var regex = new RegExp('[\\?&]' + name + '=([^&#]*)');
            var results = regex.exec(location.search);
            return results === null ? '' : decodeURIComponent(results[1].replace(/\+/g, ' '));
        }

        document.addEventListener('DOMContentLoaded', function() {
            // Get DOM elements
            const saveChangesBtn = document.getElementById('saveChangesBtn');
            const cancelBtn = document.getElementById('cancelBtn');
            const toast = document.getElementById('toast');
            const toastMessage = document.getElementById('toastMessage');
            const toastSpinner = document.getElementById('toastSpinner');
            const welcomeText = document.getElementById('welcomeText');
            const fullNameInput = document.getElementById('fullName');
            
            // Check if we have a name parameter in the URL (from home page)
            const urlName = getUrlParameter('name');
            if (urlName) {
                // Update the name in the form and navbar
                fullNameInput.value = urlName;
                welcomeText.textContent = 'Welcome, ' + urlName;
            }
            
            // Skill addition functionality
            const skillAddBtn = document.querySelector('.skill-add');
            const skillInput = document.getElementById('skillInput');
            const skillsList = document.getElementById('skillsContainer');
            
            skillAddBtn.addEventListener('click', function() {
                if (skillInput.value.trim() !== '') {
                    const newSkill = document.createElement('div');
                    newSkill.className = 'skill-tag';
                    newSkill.innerHTML = `${skillInput.value.trim()} <span class="skill-remove"><i class="fas fa-times"></i></span>`;
                    skillsList.appendChild(newSkill);
                    skillInput.value = '';
                    
                    // Add event to remove button
                    newSkill.querySelector('.skill-remove').addEventListener('click', function() {
                        newSkill.remove();
                    });
                }
            });
            
            // Remove skill functionality
            const skillRemoveBtns = document.querySelectorAll('.skill-remove');
            skillRemoveBtns.forEach(btn => {
                btn.addEventListener('click', function() {
                    this.parentElement.remove();
                });
            });
            
            // Avatar upload functionality
            const avatarUpload = document.querySelector('.avatar-upload');
            avatarUpload.addEventListener('click', function() {
                alert('Avatar upload functionality would open here.');
            });
            
            // Edit buttons functionality
            const editButtons = document.querySelectorAll('.edit-btn');
            editButtons.forEach(button => {
                button.addEventListener('click', function() {
                    const section = this.closest('.profile-card').querySelector('h3').textContent.trim();
                    alert(`Edit ${section} functionality would open here.`);
                });
            });
            
            // Save Changes functionality
            saveChangesBtn.addEventListener('click', function() {
                // Show saving notification
                showToast('Saving your changes...', false);
                
                // Get all form values
                const formData = {
                    fullName: fullNameInput.value,
                    contactNumber: document.getElementById('contactNumber').value,
                    dob: document.getElementById('dob').value,
                    gender: document.getElementById('gender').value,
                    street: document.getElementById('street').value,
                    city: document.getElementById('city').value,
                    state: document.getElementById('state').value,
                    country: document.getElementById('country').value,
                    newPassword: document.getElementById('newPassword').value,
                    confirmPassword: document.getElementById('confirmPassword').value,
                    emailNotifications: document.getElementById('emailNotifications').checked,
                    jobAlerts: document.getElementById('jobAlerts').checked,
                    jobTitle: document.getElementById('jobTitle').value,
                    experience: document.getElementById('experience').value,
                    skills: Array.from(document.querySelectorAll('.skill-tag')).map(skill => skill.textContent.replace('×', '').trim()),
                    qualification: document.getElementById('qualification').value,
                    university: document.getElementById('university').value,
                    graduationYear: document.getElementById('graduationYear').value,
                    preferredRole: document.getElementById('preferredRole').value,
                    preferredLocation: document.getElementById('preferredLocation').value,
                    minSalary: document.getElementById('minSalary').value,
                    maxSalary: document.getElementById('maxSalary').value,
                    employmentType: document.querySelector('input[name="employment-type"]:checked').value
                };
                
                // Validate passwords if they were entered
                if (formData.newPassword || formData.confirmPassword) {
                    if (formData.newPassword !== formData.confirmPassword) {
                        showToast('Passwords do not match!', true);
                        return;
                    }
                    
                    if (formData.newPassword.length < 6) {
                        showToast('Password must be at least 6 characters long!', true);
                        return;
                    }
                }
                
                // Update the welcome text in the navbar
                welcomeText.textContent = 'Welcome, ' + formData.fullName;
                
                // In a real application, you would save this to a database
                // and update the session or local storage
                localStorage.setItem('userName', formData.fullName);
                
                // Simulate API call with timeout
                setTimeout(() => {
                    // Show success message
                    showToast('Changes saved successfully!', false);
                    
                    // Clear password fields
                    document.getElementById('newPassword').value = '';
                    document.getElementById('confirmPassword').value = '';
                }, 2000);
            });
            
            // Cancel button functionality
            cancelBtn.addEventListener('click', function() {
                if (confirm('Are you sure you want to cancel? All unsaved changes will be lost.')) {
                    // Reload the page to reset changes
                    location.reload();
                }
            });
            
            // Function to show toast notification
            function showToast(message, isError = false) {
                toastMessage.textContent = message;
                
                if (isError) {
                    toast.classList.add('error');
                    toastSpinner.style.display = 'none';
                } else {
                    toast.classList.remove('error');
                    
                    if (message === 'Saving your changes...') {
                        toastSpinner.style.display = 'inline-block';
                    } else {
                        toastSpinner.style.display = 'none';
                    }
                }
                
                toast.classList.add('show');
                
                // Hide toast after 3 seconds for success, 5 for errors
                setTimeout(() => {
                    toast.classList.remove('show');
                }, isError ? 5000 : 3000);
            }
        });
    </script>
</body>
</html>