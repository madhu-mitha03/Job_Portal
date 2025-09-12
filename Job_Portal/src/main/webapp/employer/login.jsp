<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employer Login - Job Portal</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        
        .container {
            display: flex;
            max-width: 1000px;
            width: 100%;
            background: white;
            border-radius: 15px;
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }
        
        .left-panel {
            flex: 1;
            background: linear-gradient(135deg, #0f4c75 0%, #1b262c 100%);
            color: white;
            padding: 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
        }
        
        .left-panel h2 {
            font-size: 28px;
            margin-bottom: 20px;
            font-weight: 600;
        }
        
        .left-panel p {
            font-size: 16px;
            line-height: 1.6;
            margin-bottom: 30px;
        }
        
        .features {
            text-align: left;
            margin-top: 30px;
            width: 100%;
        }
        
        .feature {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .feature i {
            background: #3282b8;
            width: 35px;
            height: 35px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            font-size: 16px;
        }
        
        .right-panel {
            flex: 1;
            padding: 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        
        .logo {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .logo h1 {
            color: #0f4c75;
            font-size: 32px;
            font-weight: 700;
        }
        
        .logo span {
            color: #3282b8;
        }
        
        .form-header {
            text-align: center;
            margin-bottom: 25px;
        }
        
        .form-header h2 {
            color: #1b262c;
            font-size: 24px;
            font-weight: 600;
        }
        
        .form-header p {
            color: #666;
            margin-top: 8px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #333;
        }
        
        .input-with-icon {
            position: relative;
        }
        
        .input-with-icon i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #888;
        }
        
        .input-with-icon input {
            width: 100%;
            padding: 14px 15px 14px 45px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
            transition: all 0.3s ease;
        }
        
        .input-with-icon input:focus {
            border-color: #3282b8;
            box-shadow: 0 0 0 2px rgba(50, 130, 184, 0.2);
            outline: none;
        }
        
        .remember-forgot {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .remember {
            display: flex;
            align-items: center;
        }
        
        .remember input {
            margin-right: 8px;
            accent-color: #0f4c75;
        }
        
        .forgot-password {
            color: #3282b8;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        
        .forgot-password:hover {
            color: #0f4c75;
            text-decoration: underline;
        }
        
        .btn-login {
            width: 100%;
            padding: 15px;
            background: #0f4c75;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-bottom: 20px;
        }
        
        .btn-login:hover {
            background: #3282b8;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(15, 76, 117, 0.3);
        }
        
        .separator {
            display: flex;
            align-items: center;
            margin: 25px 0;
        }
        
        .separator .line {
            flex: 1;
            height: 1px;
            background: #ddd;
        }
        
        .separator .text {
            padding: 0 15px;
            color: #777;
            font-weight: 500;
        }
        
        .social-login {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 25px;
        }
        
        .social-btn {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 20px;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .google {
            background: #dd4b39;
        }
        
        .linkedin {
            background: #0077b5;
        }
        
        .social-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }
        
        .signup-link {
            text-align: center;
            margin-top: 20px;
            color: #555;
        }
        
        .signup-link a {
            color: #3282b8;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .signup-link a:hover {
            color: #0f4c75;
            text-decoration: underline;
        }
        
        @media (max-width: 768px) {
            .container {
                flex-direction: column;
            }
            
            .left-panel {
                display: none;
            }
            
            .right-panel {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>


    <div class="container">
        <div class="left-panel">
            <h2>Hire the Best Talent</h2>
            <p>Access thousands of qualified candidates looking for their next opportunity.</p>
            <div class="features">
                <div class="feature"><i class="fas fa-briefcase"></i><div><h4>Post Jobs in Minutes</h4><p>Reach qualified candidates quickly</p></div></div>
                <div class="feature"><i class="fas fa-search"></i><div><h4>Advanced Candidate Search</h4><p>Filter by skills, experience, and more</p></div></div>
                <div class="feature"><i class="fas fa-chart-line"></i><div><h4>Track Application Metrics</h4><p>Monitor your hiring pipeline</p></div></div>
            </div>
        </div>
        
        <div class="right-panel">
            <div class="logo"><h1>Job<span>Portal</span></h1></div>
            
            <div class="form-header">
                <h2>Employer Login</h2>
                <p>Sign in to manage your job postings and candidates</p>
            </div>

            <!-- ✅ Corrected Login Form -->
       <!--      <form action="${pageContext.request.contextPath}/employerLogin" method="post">     -->   
             <form action="employerLogin" method="post">
                <div class="form-group">
                    <label for="employer-email">Work Email</label>
                    <div class="input-with-icon">
                        <i class="fas fa-envelope"></i>
                        <input type="email" id="employer-email" name="email" placeholder="your.company@example.com" required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="employer-password">Password</label>
                    <div class="input-with-icon">
                        <i class="fas fa-lock"></i>
                        <input type="password" id="employer-password" name="password" placeholder="Enter your password" required>
                    </div>
                </div>

                <!-- Hidden field to identify employer role -->
                <input type="hidden" name="role" value="employer">

                <div class="remember-forgot">
                    <div class="remember">
                        <input type="checkbox" id="remember-employer">
                        <label for="remember-employer">Remember me</label>
                    </div>
                    <a href="#" class="forgot-password">Forgot Password?</a>
                </div>
                
                <button type="submit" class="btn-login">Login to Employer Dashboard</button>
            </form>

            <!-- ✅ Show error messages -->
            <c:if test="${not empty errorMsg}">
                <p style="color:red; text-align:center;">${errorMsg}</p>
            </c:if>
            
            <div class="separator">
                <div class="line"></div>
                <div class="text">Or login with</div>
                <div class="line"></div>
            </div>
            
            <div class="social-login">
                <div class="social-btn google"><i class="fab fa-google"></i></div>
                <div class="social-btn linkedin"><i class="fab fa-linkedin-in"></i></div>
            </div>
            
            <div class="signup-link">
                Don't have an employer account? <a href="${pageContext.request.contextPath}/employer/register.jsp">Sign up now</a>
                
            </div>
        </div>
    </div>
</body>
</html>
    