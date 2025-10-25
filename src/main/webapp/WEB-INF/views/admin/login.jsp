<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - eMotions</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Georgia', serif;
            background: linear-gradient(135deg, #8b7355, #a68b5b);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .admin-container {
            background: rgba(245, 243, 240, 0.95);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.2);
            width: 100%;
            max-width: 400px;
            text-align: center;
        }
        
        .admin-icon {
            font-size: 48px;
            color: #8b7355;
            margin-bottom: 20px;
        }
        
        .admin-title {
            font-size: 28px;
            color: #333;
            margin-bottom: 10px;
            font-weight: 300;
        }
        
        .admin-subtitle {
            color: #666;
            margin-bottom: 30px;
            font-size: 14px;
        }
        
        .form-group {
            margin-bottom: 20px;
+            text-align: left;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 500;
        }
        
        .form-group input {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
            transition: border-color 0.3s ease;
+            background: #fff;
        }
        
        .form-group input:focus {
            outline: none;
            border-color: #8b7355;
        }
        
        .login-btn {
            width: 100%;
            padding: 12px;
            background: #8b7355;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: background 0.3s ease;
        }
        
        .login-btn:hover {
            background: #7a6249;
        }
        
        .error {
            color: #d32f2f;
            margin-bottom: 20px;
            padding: 10px;
            background: rgba(211, 47, 47, 0.1);
            border-radius: 5px;
            font-size: 14px;
        }
        
        .back-link {
            margin-top: 20px;
        }
        
        .back-link a {
            color: #8b7355;
            text-decoration: none;
            font-size: 14px;
        }
        
        .back-link a:hover {
            text-decoration: underline;
        }
        
        .credentials-info {
            margin-top: 20px;
            padding: 15px;
            background: rgba(139, 115, 85, 0.1);
            border-radius: 8px;
            font-size: 12px;
            color: #666;
        }
    </style>
</head>
<body>
    <div class="admin-container">
        <div class="admin-icon">
            <i class="fas fa-shield-alt"></i>
        </div>
        <h1 class="admin-title">Admin Access</h1>
        <p class="admin-subtitle">Enter your admin credentials</p>
        
        <c:if test="${not empty error}">
            <div class="error">${error}</div>
        </c:if>
        
        <form action="<c:url value='/admin/login'/>" method="post">
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" required />
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required />
            </div>
            <button type="submit" class="login-btn">
                <i class="fas fa-sign-in-alt"></i> Access Admin Panel
            </button>
        </form>
        
        <div class="credentials-info">
            <strong>Default Admin Credentials:</strong><br>
            Username: admin<br>
            Password: admin123
        </div>
        
        <div class="back-link">
            <a href="<c:url value='/'/>">← Back to Home</a>
        </div>
    </div>
</body>
</html>
