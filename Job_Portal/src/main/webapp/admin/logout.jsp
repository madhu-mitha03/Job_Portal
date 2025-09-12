<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Logged Out</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .box {
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            text-align: center;
        }
        h2 { color: #333; }
        a {
            display: inline-block;
            margin-top: 15px;
            text-decoration: none;
            padding: 10px 18px;
            background: #007BFF;
            color: white;
            border-radius: 5px;
        }
        a:hover { background: #0056b3; }
    </style>
</head>
<body>
    <div class="box">
        <h2>You have been successfully logged out.</h2>
        <a href="login.jsp">Go to Login</a>
    </div>
</body>
</html>
