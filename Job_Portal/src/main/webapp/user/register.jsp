<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - Job Portal</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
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
        }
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
        }
        .btn-login {
            color: var(--primary);
            border: 2px solid var(--primary);
            margin-right: 15px;
        }
        .btn-login:hover {
            background-color: var(--primary);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.3);
        }
        .btn-signup {
            background-color: var(--primary);
            color: white;
            border: 2px solid var(--primary);
        }
        .btn-signup:hover {
            background-color: var(--primary-dark);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.3);
        }
    </style>
</head>
<body>
    <!-- Unauthenticated Navbar -->
    <header>
        <div class="container">
            <nav class="navbar">
                <a href="index.jsp" class="logo">
                    <i class="fas fa-handshake"></i>CareerConnect
                </a>
                <ul class="nav-links">
                    <li><a href="index.jsp" class="active">Home</a></li>
                    <li><a href="jobs.jsp">Jobs</a></li>
                    <li><a href="career_resources.jsp">Career Resources</a></li>
                    <li><a href="#">Companies</a></li>
                    <li><a href="#">For Employers</a></li>
                </ul>
                <div class="auth-buttons">
                    <a href="login.jsp" class="btn btn-login">Login</a>
                    <a href="register.jsp" class="btn btn-signup">Sign Up</a>
                </div>
            </nav>
        </div>
    </header>

    <div class="container mt-5">
        <h3 class="text-center mb-4">Register</h3>
        <div class="col-md-6 offset-md-3">
        <form action="register" method="post" enctype="multipart/form-data">
            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="name" class="form-control"  placeholder="Enter your full name"required>
            </div>
            <div class="form-group">
                <label>Email address</label>
                <input type="email" name="email" class="form-control" placeholder="Enter your Email address" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" class="form-control" placeholder="Enter your Password" required>
            </div>
            <div class="form-group">
                <label>Upload Resume</label>
                <input type="file" name="resume" accept=".pdf" class="form-control-file" required>
            </div>
            <div class="form-group">
                <label>Qualification</label>
             <%--    <input type="text" name="qualification" class="form-control" required>   --%>
                <select name="qualification" class="form-control" required>
                     <option value="">-- Select Qualification --</option>
                     <option value="High School">High School</option>
                     <option value="Diploma">Diploma</option>
                     <option value="Bachelors">Bachelor's Degree</option>
                     <option value="Masters">Master's Degree</option>
                     <option value="PhD">Ph.D.</option>
                     <option value="Other">Other</option>
               </select>  
            </div>
            <div class="form-group">
                <label>Register As:</label>
                <select name="role" class="form-control" required>
                    <option value="jobseeker">Job Seeker</option>
                    <option value="employer">Employer</option>
                </select>
            </div>
            <button type="submit" class="btn btn-success btn-block">Register</button>
        </form>
        <p class="text-center mt-3">
            Already have an account? <a href="login.jsp">Login here</a>
        </p>
        </div>
    </div>

    

    <!-- Bootstrap JS -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>