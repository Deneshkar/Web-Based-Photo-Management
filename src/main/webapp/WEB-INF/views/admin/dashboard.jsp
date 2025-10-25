<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - eMotions</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Georgia', serif;
            background-color: #f5f3f0;
            color: #333;
        }
        
        .admin-header {
            background: linear-gradient(135deg, #8b7355, #a68b5b);
            color: white;
            padding: 20px 0;
            text-align: center;
        }
        
        .admin-title {
            font-size: 2.5rem;
            margin-bottom: 10px;
            font-weight: 300;
        }
        
        .admin-subtitle {
            font-size: 1.1rem;
            opacity: 0.9;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 40px 20px;
        }
        
        .welcome-card {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            margin-bottom: 30px;
            text-align: center;
        }
        
        .welcome-title {
            font-size: 1.8rem;
            color: #8b7355;
            margin-bottom: 10px;
        }
        
        .admin-badge {
            display: inline-block;
            background: #8b7355;
            color: white;
            padding: 5px 15px;
            border-radius: 20px;
+            font-size: 12px;
+            font-weight: bold;
+            text-transform: uppercase;
+            letter-spacing: 1px;
+            margin-bottom: 15px;
        }
        
        .user-info {
            color: #666;
            margin-bottom: 20px;
        }
        
        .admin-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 30px;
        }
        
        .action-card {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .action-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }
        
        .action-icon {
            font-size: 2.5rem;
            color: #8b7355;
            margin-bottom: 15px;
        }
        
        .action-title {
            font-size: 1.2rem;
            color: #333;
            margin-bottom: 10px;
        }
        
        .action-description {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 20px;
        }
        
        .action-btn {
            display: inline-block;
            padding: 10px 20px;
            background: #8b7355;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            transition: background 0.3s ease;
        }
        
        .action-btn:hover {
            background: #7a6249;
        }
        
        .logout-section {
            text-align: center;
            margin-top: 40px;
        }
        
        .logout-btn {
            display: inline-block;
            padding: 12px 25px;
            background: #dc3545;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            transition: background 0.3s ease;
        }
        
        .logout-btn:hover {
            background: #c82333;
        }
        
        @media (max-width: 768px) {
            .admin-actions {
                grid-template-columns: 1fr;
            }
            
            .container {
                padding: 20px 10px;
            }
        }
    </style>
</head>
<body>
    <div class="admin-header">
        <h1 class="admin-title">Admin Dashboard</h1>
        <p class="admin-subtitle">eMotions Wedding Videography Management</p>
    </div>
    
    <div class="container">
        <div class="welcome-card">
            <div class="admin-badge">ADMIN</div>
            <h2 class="welcome-title">Welcome, <c:out value="${user.name}"/></h2>
            <div class="user-info">
                <p><strong>Email:</strong> <c:out value="${user.email}"/></p>
                <p><strong>Role:</strong> <c:out value="${user.role}"/></p>
                <p><strong>Status:</strong> <c:out value="${user.status}"/></p>
            </div>
        </div>
        
        <div class="admin-actions">
            <div class="action-card">
                <div class="action-icon">
                    <i class="fas fa-users"></i>
                </div>
                <h3 class="action-title">User Management</h3>
                <p class="action-description">Manage users, roles, and permissions</p>
                <a href="<c:url value='/admin/users'/>" class="action-btn">Manage Users</a>
            </div>
            
            <div class="action-card">
                <div class="action-icon">
                    <i class="fas fa-calendar-alt"></i>
                </div>
                <h3 class="action-title">Booking Management</h3>
                <p class="action-description">View and manage all bookings</p>
                <a href="<c:url value='/bookings'/>" class="action-btn">Manage Bookings</a>
            </div>
            
            <div class="action-card">
                <div class="action-icon">
                    <i class="fas fa-camera"></i>
                </div>
                <h3 class="action-title">Photo Management</h3>
                <p class="action-description">Organize and manage photo galleries</p>
                <a href="<c:url value='/admin/photos'/>" class="action-btn">Manage Photos</a>
            </div>
            
            <div class="action-card">
                <div class="action-icon">
                    <i class="fas fa-calendar-check"></i>
                </div>
                <h3 class="action-title">Event Management</h3>
                <p class="action-description">Create and manage events</p>
                <a href="<c:url value='/admin/events'/>" class="action-btn">Manage Events</a>
            </div>
            
            <div class="action-card">
                <div class="action-icon">
                    <i class="fas fa-credit-card"></i>
                </div>
                <h3 class="action-title">Payment Management</h3>
                <p class="action-description">Manage all payment transactions</p>
                <a href="<c:url value='/payments/manage'/>" class="action-btn">Manage Payments</a>
            </div>
            
            <div class="action-card">
                <div class="action-icon">
                    <i class="fas fa-star"></i>
                </div>
                <h3 class="action-title">Feedback Control</h3>
                <p class="action-description">View and manage all customer feedback</p>
                <a href="<c:url value='/admin/feedback'/>" class="action-btn">Manage Feedback</a>
            </div>
            
        </div>
        
        <div class="logout-section">
            <a href="<c:url value='/admin/logout'/>" class="logout-btn">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
        </div>
    </div>
</body>
</html>


