<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Details - Admin Dashboard</title>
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
            max-width: 800px;
            margin: 0 auto;
            padding: 40px 20px;
        }
        
        .user-details-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        .user-header {
            background: linear-gradient(135deg, #8b7355, #a68b5b);
            color: white;
            padding: 40px;
            text-align: center;
        }
        
        .user-title {
            font-size: 2.5rem;
            margin-bottom: 15px;
            font-weight: 600;
        }
        
        .user-email {
            font-size: 1.2rem;
            opacity: 0.9;
            margin-bottom: 10px;
        }
        
        .user-id {
            font-size: 1.1rem;
            opacity: 0.8;
        }
        
        .user-body {
            padding: 40px;
        }
        
        .user-info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .info-card {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
        }
        
        .info-icon {
            font-size: 2rem;
            color: #8b7355;
            margin-bottom: 10px;
        }
        
        .info-label {
            font-size: 0.9rem;
            color: #666;
            margin-bottom: 5px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .info-value {
            font-size: 1.1rem;
            font-weight: 600;
            color: #333;
        }
        
        .status-badge {
            display: inline-block;
            padding: 10px 20px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .status-active {
            background: #d4edda;
            color: #155724;
        }
        
        .status-inactive {
            background: #f8d7da;
            color: #721c24;
        }
        
        .status-suspended {
            background: #fff3cd;
            color: #856404;
        }
        
        .role-badge {
            display: inline-block;
            padding: 10px 20px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .role-admin {
            background: #dc3545;
            color: white;
        }
        
        .role-client {
            background: #17a2b8;
            color: white;
        }
        
        .role-photographer {
            background: #28a745;
            color: white;
        }
        
        .user-actions {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
        }
        
        .btn {
            display: inline-block;
            padding: 12px 25px;
            background: #8b7355;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            transition: background 0.3s ease;
            border: none;
            cursor: pointer;
            font-size: 16px;
            font-family: inherit;
        }
        
        .btn:hover {
            background: #7a6249;
        }
        
        .btn-danger {
            background: #dc3545;
        }
        
        .btn-danger:hover {
            background: #c82333;
        }
        
        .btn-info {
            background: #17a2b8;
        }
        
        .btn-info:hover {
            background: #138496;
        }
        
        .btn-secondary {
            background: #6c757d;
        }
        
        .btn-secondary:hover {
            background: #5a6268;
        }
        
        .back-btn {
            display: inline-block;
            margin-bottom: 20px;
            color: #8b7355;
            text-decoration: none;
            font-weight: 500;
        }
        
        .back-btn:hover {
            color: #7a6249;
        }
        
        @media (max-width: 768px) {
            .user-actions {
                flex-direction: column;
            }
            
            .user-info-grid {
                grid-template-columns: 1fr;
            }
            
            .user-header {
                padding: 30px 20px;
            }
            
            .user-body {
                padding: 30px 20px;
            }
            
            .user-title {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <div class="admin-header">
        <h1 class="admin-title">User Details</h1>
        <p class="admin-subtitle">View user information</p>
    </div>
    
    <div class="container">
        <a href="<c:url value='/admin/users'/>" class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to User Management
        </a>
        
        <div class="user-details-card">
            <div class="user-header">
                <h2 class="user-title">${user.name}</h2>
                <div class="user-email">${user.email}</div>
                <div class="user-id">User ID: #${user.id}</div>
            </div>
            
            <div class="user-body">
                <div class="user-info-grid">
                    <div class="info-card">
                        <div class="info-icon">
                            <i class="fas fa-user-tag"></i>
                        </div>
                        <div class="info-label">Role</div>
                        <div class="info-value">
                            <span class="role-badge role-${user.role.name().toLowerCase()}">
                                ${user.role.name()}
                            </span>
                        </div>
                    </div>
                    
                    <div class="info-card">
                        <div class="info-icon">
                            <i class="fas fa-info-circle"></i>
                        </div>
                        <div class="info-label">Status</div>
                        <div class="info-value">
                            <span class="status-badge status-${user.status.name().toLowerCase()}">
                                ${user.status.name()}
                            </span>
                        </div>
                    </div>
                    
                    <div class="info-card">
                        <div class="info-icon">
                            <i class="fas fa-calendar-plus"></i>
                        </div>
                        <div class="info-label">Created</div>
                        <div class="info-value">${user.createdAt}</div>
                    </div>
                    
                    <div class="info-card">
                        <div class="info-icon">
                            <i class="fas fa-edit"></i>
                        </div>
                        <div class="info-label">Last Updated</div>
                        <div class="info-value">${user.updatedAt}</div>
                    </div>
                </div>
                
                <div class="user-actions">
                    <a href="<c:url value='/admin/users/edit/${user.id}'/>" class="btn">
                        <i class="fas fa-edit"></i> Edit User
                    </a>
                    <a href="<c:url value='/admin/users'/>" class="btn btn-info">
                        <i class="fas fa-list"></i> All Users
                    </a>
                    <c:if test="${user.id != admin.id}">
                        <form method="post" action="<c:url value='/admin/users/delete/${user.id}'/>" style="display: inline;" 
                              onsubmit="return confirm('Are you sure you want to delete this user? This action cannot be undone.')">
                            <button type="submit" class="btn btn-danger">
                                <i class="fas fa-trash"></i> Delete User
                            </button>
                        </form>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
