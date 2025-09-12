<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employer Registration</title>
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
            max-width: 1000px;
            margin: 0 auto;
            padding: 20px;
        }
        
        header {
            text-align: center;
            margin-bottom: 30px;
            padding: 20px 0;
            background: linear-gradient(to right, #2563eb, #1e40af);
            color: white;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        
        header h1 {
            font-size: 2.2rem;
            margin-bottom: 10px;
        }
        
        header p {
            font-size: 1.1rem;
            opacity: 0.9;
        }
        
        .registration-form {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 25px;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
        }
        
        .full-width {
            grid-column: span 2;
        }
        
        .form-section {
            margin-bottom: 15px;
        }
        
        .form-section h3 {
            margin-bottom: 15px;
            padding-bottom: 8px;
            border-bottom: 2px solid #2563eb;
            color: #2563eb;
        }
        
        .form-group {
            margin-bottom: 18px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #374151;
        }
        
        input, select, textarea {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            font-size: 16px;
            transition: all 0.3s;
        }
        
        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.2);
        }
        
        .checkbox-group {
            display: flex;
            align-items: center;
            margin-top: 15px;
        }
        
        .checkbox-group input {
            width: auto;
            margin-right: 10px;
        }
        
        .btn {
            padding: 14px 25px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.3s;
        }
        
        .btn:hover {
            background: #1e40af;
        }
        
        .btn-reset {
            background: #9ca3af;
            margin-left: 15px;
        }
        
        .btn-reset:hover {
            background: #6b7280;
        }
        
        .required {
            color: #ef4444;
        }
        
        .password-info {
            font-size: 0.85rem;
            color: #6b7280;
            margin-top: 5px;
        }
        
        @media (max-width: 768px) {
            .registration-form {
                grid-template-columns: 1fr;
            }
            
            .full-width {
                grid-column: span 1;
            }
        }
        
        .terms {
            font-size: 0.9rem;
            margin-top: 20px;
            color: #6b7280;
        }
        
        .terms a {
            color: #2563eb;
            text-decoration: none;
        }
        
        .terms a:hover {
            text-decoration: underline;
        }
        
        .login-link {
            text-align: center;
            margin-top: 25px;
            font-size: 1rem;
        }
        
        .login-link a {
            color: #2563eb;
            text-decoration: none;
            font-weight: 600;
        }
        
        .login-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>Employer Registration</h1>
            <p>Create an account to post jobs and find qualified candidates</p>
        </header>
        
        <form class="registration-form" id="employerRegistration">
            <!-- Company Information -->
            <div class="full-width">
                <div class="form-section">
                    <h3>Company Information</h3>
                    
                    <div class="form-group">
                        <label for="companyName">Company Name <span class="required">*</span></label>
                        <input type="text" id="companyName" name="companyName" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="industry">Industry <span class="required">*</span></label>
                        <select id="industry" name="industry" required>
                            <option value="">Select Industry</option>
                            <option value="technology">Technology</option>
                            <option value="finance">Finance</option>
                            <option value="healthcare">Healthcare</option>
                            <option value="manufacturing">Manufacturing</option>
                            <option value="retail">Retail</option>
                            <option value="education">Education</option>
                            <option value="other">Other</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="companySize">Company Size <span class="required">*</span></label>
                        <select id="companySize" name="companySize" required>
                            <option value="">Select Size</option>
                            <option value="1-10">1-10 employees</option>
                            <option value="11-50">11-50 employees</option>
                            <option value="51-200">51-200 employees</option>
                            <option value="201-500">201-500 employees</option>
                            <option value="501-1000">501-1000 employees</option>
                            <option value="1000+">1000+ employees</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="website">Company Website</label>
                        <input type="url" id="website" name="website" placeholder="https://">
                    </div>
                    
                    <div class="form-group">
                        <label for="description">Company Description</label>
                        <textarea id="description" name="description" rows="4" placeholder="Brief description of your company"></textarea>
                    </div>
                </div>
            </div>
            
            <!-- Account Information -->
            <div class="full-width">
                <div class="form-section">
                    <h3>Account Information</h3>
                    
                    <div class="form-group">
                        <label for="email">Work Email Address <span class="required">*</span></label>
                        <input type="email" id="email" name="email" required placeholder="name@company.com">
                    </div>
                    
                    <div class="form-group">
                        <label for="password">Password <span class="required">*</span></label>
                        <input type="password" id="password" name="password" required>
                        <p class="password-info">Must be at least 8 characters with one uppercase, one number, and one special character</p>
                    </div>
                    
                    <div class="form-group">
                        <label for="confirmPassword">Confirm Password <span class="required">*</span></label>
                        <input type="password" id="confirmPassword" name="confirmPassword" required>
                    </div>
                </div>
            </div>
            
            <!-- Contact Information -->
            <div class="form-section">
                <h3>Primary Contact</h3>
                
                <div class="form-group">
                    <label for="firstName">First Name <span class="required">*</span></label>
                    <input type="text" id="firstName" name="firstName" required>
                </div>
                
                <div class="form-group">
                    <label for="lastName">Last Name <span class="required">*</span></label>
                    <input type="text" id="lastName" name="lastName" required>
                </div>
                
                <div class="form-group">
                    <label for="phone">Phone Number <span class="required">*</span></label>
                    <input type="tel" id="phone" name="phone" required>
                </div>
                
                <div class="form-group">
                    <label for="jobTitle">Job Title <span class="required">*</span></label>
                    <input type="text" id="jobTitle" name="jobTitle" required>
                </div>
            </div>
            
            <!-- Address Information -->
            <div class="form-section">
                <h3>Company Address</h3>
                
                <div class="form-group">
                    <label for="address">Street Address <span class="required">*</span></label>
                    <input type="text" id="address" name="address" required>
                </div>
                
                <div class="form-group">
                    <label for="city">City <span class="required">*</span></label>
                    <input type="text" id="city" name="city" required>
                </div>
                
                <div class="form-group">
                    <label for="state">State/Province <span class="required">*</span></label>
                    <input type="text" id="state" name="state" required>
                </div>
                
                <div class="form-group">
                    <label for="zipCode">ZIP/Postal Code <span class="required">*</span></label>
                    <input type="text" id="zipCode" name="zipCode" required>
                </div>
                
                <div class="form-group">
                    <label for="country">Country <span class="required">*</span></label>
                    <select id="country" name="country" required>
                        <option value="">Select Country</option>
                        <option value="usa">United States</option>
                        <option value="canada">Canada</option>
                        <option value="uk">United Kingdom</option>
                        <option value="australia">Australia</option>
                        <option value="germany">Germany</option>
                        <option value="other">Other</option>
                    </select>
                </div>
            </div>
            
            <!-- Terms and Submit -->
            <div class="full-width">
                <div class="form-section">
                    <div class="checkbox-group">
                        <input type="checkbox" id="terms" name="terms" required>
                        <label for="terms">I agree to the <a href="#">Terms of Service</a> and <a href="#">Privacy Policy</a> <span class="required">*</span></label>
                    </div>
                    
                    <div class="checkbox-group">
                        <input type="checkbox" id="newsletter" name="newsletter">
                        <label for="newsletter">Send me updates about new features and job market insights</label>
                    </div>
                    
                    <div class="form-group" style="margin-top: 25px;">
                        <button type="submit" class="btn">Create Employer Account</button>
                        <button type="reset" class="btn btn-reset">Clear Form</button>
                    </div>
                    
                    <div class="login-link">
                        Already have an account? <a href="#">Log in here</a>
                    </div>
                </div>
            </div>
        </form>
    </div>

    <script>
        document.getElementById('employerRegistration').addEventListener('submit', function(e) {
            e.preventDefault();
            
            // Basic validation
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            
            if (password !== confirmPassword) {
                alert('Passwords do not match!');
                return;
            }
            
            // Password strength validation
            const passwordRegex = /^(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$/;
            if (!passwordRegex.test(password)) {
                alert('Password must be at least 8 characters with one uppercase letter, one number, and one special character');
                return;
            }
            
            // If validation passes, you would typically send data to server here
            alert('Registration submitted successfully! (This is a demo - data would be sent to server in production)');
            // this.submit(); // Uncomment to actually submit the form
        });
    </script>
</body>
</html>