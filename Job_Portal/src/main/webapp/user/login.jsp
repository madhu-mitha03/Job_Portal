<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - Job Portal</title>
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
                    <a href="${pageContext.request.contextPath}/logout" class="btn btn-signup">Logout</a>
                </div>
            </nav>
        </div>
    </header>

    <div class="container mt-5" style="max-width: 400px;">
        <h3 class="text-center mb-4">Login</h3>
        <c:if test="${not empty errorMsg}">
            <div class="alert alert-danger">${errorMsg}</div>
            <c:remove var="errorMsg" scope="session"/>
        </c:if>
     <!--     <form action="LoginServlet" method="post">                 -->
        <form action="<%=request.getContextPath()%>/LoginServlet" method="post">
        
            <div class="form-group">
                <label>Email address</label>
                <input type="email" name="email" class="form-control form-control-sm" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" class="form-control form-control-sm" required>
            </div>
            
            <!-- Hidden role field instead of dropdown -->
            <div class="form-group">
                    <input type="hidden" name="role" value="jobseeker">
            </div>

            <div class="form-group">
               <button type="submit" class="btn btn-primary btn-sm btn-block">Login</button>
            </div>
            </form>

               <p class="text-center mt-3">
                  Don't have an account? <a href="register.jsp">Register here</a>
               </p>
              </div>    

    <!-- Bootstrap JS -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>