<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome - Professional Job Portal</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary: #3498db;
            --secondary: #2c3e50;
            --accent: #e74c3c;
            --light: #ecf0f1;
            --success: #2ecc71;
            --text: #2c3e50;
            --text-light: #7f8c8d;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #e4eaf8 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            color: var(--text);
        }
        
        .welcome-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.08);
            padding: 50px 40px;
            width: 90%;
            max-width: 900px;
            position: relative;
            overflow: hidden;
        }
        
        .welcome-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
        }
        
        .welcome-heading {
            color: var(--secondary);
            font-weight: 700;
            margin-bottom: 15px;
            font-size: 2.5rem;
        }
        
        .welcome-subheading {
            color: var(--text-light);
            margin-bottom: 40px;
            font-size: 1.1rem;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }
        
        .login-options {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 25px;
            margin: 40px 0;
        }
        
        .login-card {
            width: 220px;
            border-radius: 15px;
            overflow: hidden;
            transition: all 0.3s ease;
            text-align: center;
            border: none;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.06);
        }
        
        .login-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 25px rgba(0, 0, 0, 0.15);
        }
        
        .login-card .card-body {
            padding: 30px 20px;
        }
        
        .login-icon {
            font-size: 2.8rem;
            margin-bottom: 20px;
            display: inline-flex;
            justify-content: center;
            align-items: center;
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.2);
        }
        
        .login-card h5 {
            font-weight: 600;
            margin-bottom: 10px;
            font-size: 1.25rem;
        }
        
        .login-card p {
            font-size: 0.95rem;
            margin-bottom: 20px;
            opacity: 0.9;
        }
        
        .user-login {
            background: linear-gradient(135deg, #3498db 0%, #2c3e50 100%);
            color: white;
        }
        
        .employer-login {
            background: linear-gradient(135deg, #2c3e50 0%, #3498db 100%);
            color: white;
        }
        
        .admin-login {
            background: linear-gradient(135deg, #0f2027 0%, #203a43 50%, #2c5364 100%);
            color: white;
        }
        
        .btn-login {
            background: rgba(255, 255, 255, 0.2);
            border: 2px solid white;
            color: white;
            border-radius: 50px;
            padding: 8px 25px;
            font-weight: 500;
            transition: all 0.3s ease;
            backdrop-filter: blur(5px);
        }
        
        .btn-login:hover {
            background: white;
            color: var(--text);
            transform: scale(1.05);
        }
        
        .signup-section {
            background: var(--light);
            border-radius: 15px;
            padding: 30px;
            margin-top: 30px;
        }
        
        .btn-signup {
            background: linear-gradient(135deg, var(--success) 0%, #27ae60 100%);
            border: none;
            padding: 12px 30px;
            font-size: 1rem;
            font-weight: 500;
            border-radius: 50px;
            margin: 0 10px 10px 10px;
            transition: all 0.3s ease;
            color: white;
            box-shadow: 0 5px 15px rgba(46, 204, 113, 0.3);
        }
        
        .btn-signup:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(46, 204, 113, 0.4);
            color: white;
        }
        
        .divider {
            display: flex;
            align-items: center;
            text-align: center;
            margin: 25px 0;
            color: var(--text-light);
            font-size: 0.9rem;
        }
        
        .divider::before,
        .divider::after {
            content: '';
            flex: 1;
            border-bottom: 1px solid #E2E8F0;
        }
        
        .divider::before {
            margin-right: 10px;
        }
        
        .divider::after {
            margin-left: 10px;
        }
        
        @media (max-width: 768px) {
            .welcome-container {
                padding: 30px 20px;
            }
            
            .welcome-heading {
                font-size: 2rem;
            }
            
            .login-card {
                width: 100%;
                max-width: 280px;
            }
        }
    </style>
</head>
<body>

<div class="welcome-container text-center">
    <h1 class="welcome-heading">Welcome to CareerConnect</h1>
    <p class="welcome-subheading">Your pathway to dream careers and exceptional talent - select your portal to continue</p>

    <!-- Login Options -->
    <div class="login-options">
        <!-- User Login -->
        <div class="login-card user-login">
            <div class="card-body">
                <div class="login-icon"><i class="fa-solid fa-user-graduate"></i></div>
                <h5>Job Seeker</h5>
                <p>Discover opportunities that match your skills and aspirations</p>
                <a href="user/login.jsp" class="btn btn-login">Login</a>
            </div>
        </div>
        
        <!-- Employer Login -->
        <div class="login-card employer-login">
            <div class="card-body">
                <div class="login-icon"><i class="fa-solid fa-building"></i></div>
                <h5>Employer</h5>
                <p>Find perfect candidates for your organization</p>
                <a href="employer/login.jsp" class="btn btn-login">Login</a>
            </div>
        </div>
        
        <!-- Admin Login -->
        <div class="login-card admin-login">
            <div class="card-body">
                <div class="login-icon"><i class="fa-solid fa-user-shield"></i></div>
                <h5>Administrator</h5>
                <p>Manage platform operations and user accounts</p>
                <a href="admin/login.jsp" class="btn btn-login">Login</a>
            </div>
        </div>
    </div>

    <div class="divider">New to CareerConnect?</div>

    <!-- Signup Options -->
    <div class="signup-section">
        <p class="mb-3">Create an account to get started</p>
        <div class="d-flex justify-content-center flex-wrap">
            <a href="user/register.jsp" class="btn btn-signup">
                <i class="fa-solid fa-user-plus mr-2"></i>Job Seeker Sign Up
            </a>
            <a href="employer/register.jsp" class="btn btn-signup">
                <i class="fa-solid fa-briefcase mr-2"></i>Employer Sign Up
            </a>
        </div>
    </div>
</div>

<script>
    // Simple animation for page elements
    document.addEventListener('DOMContentLoaded', function() {
        const cards = document.querySelectorAll('.login-card');
        cards.forEach((card, index) => {
            card.style.opacity = "0";
            card.style.transform = "translateY(20px)";
            setTimeout(() => {
                card.style.transition = "opacity 0.5s ease, transform 0.5s ease";
                card.style.opacity = "1";
                card.style.transform = "translateY(0)";
            }, 100 * index);
        });
    });
</script>

</body>
</html>