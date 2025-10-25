<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit User - Admin Dashboard</title>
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
        
        .form-card {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        
        .form-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .form-title {
            font-size: 2rem;
            color: #8b7355;
            margin-bottom: 10px;
        }
        
        .form-subtitle {
            color: #666;
            font-size: 1.1rem;
        }
        
        .form-group {
            margin-bottom: 25px;
        }
        
        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
        }
        
        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            transition: border-color 0.3s ease;
            font-family: inherit;
        }
        
        .form-control:focus {
            outline: none;
            border-color: #8b7355;
        }
        
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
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
        
        .btn-secondary {
            background: #6c757d;
        }
        
        .btn-secondary:hover {
            background: #5a6268;
        }
        
        .form-actions {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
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
        
        .alert {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 8px;
            font-weight: 500;
        }
        
        .alert-danger {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .required {
            color: #dc3545;
        }
        
        .user-info {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        
        .info-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
        }
        
        .info-label {
            font-weight: 600;
            color: #8b7355;
        }
        
        @media (max-width: 768px) {
            .form-row {
                grid-template-columns: 1fr;
            }
            
            .form-actions {
                flex-direction: column;
            }
            
            .form-card {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <div class="admin-header">
        <h1 class="admin-title">Edit User</h1>
        <p class="admin-subtitle">Update user information</p>
    </div>
    
    <div class="container">
        <a href="<c:url value='/admin/users'/>" class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to User Management
        </a>
        
        <div class="form-card">
            <div class="form-header">
                <h2 class="form-title">Edit User: ${user.name}</h2>
                <p class="form-subtitle">Update the information below to modify this user</p>
            </div>
            
            <div class="user-info">
                <div class="info-item">
                    <span class="info-label">User ID:</span>
                    <span>#${user.id}</span>
                </div>
                <div class="info-item">
                    <span class="info-label">Created:</span>
                    <span>${user.createdAt}</span>
                </div>
                <div class="info-item">
                    <span class="info-label">Last Updated:</span>
                    <span>${user.updatedAt}</span>
                </div>
            </div>
            
            <c:if test="${not empty error}">
                <div class="alert alert-danger">
                    <i class="fas fa-exclamation-circle"></i> ${error}
                </div>
            </c:if>
            
            <form method="post" action="<c:url value='/admin/users/edit/${user.id}'/>">
                <div class="form-row">
                    <div class="form-group">
                        <label for="name" class="form-label">
                            Full Name <span class="required">*</span>
                        </label>
                        <input type="text" id="name" name="name" class="form-control" 
                               value="${user.name}" placeholder="Enter full name" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="email" class="form-label">
                            Email Address <span class="required">*</span>
                        </label>
                        <input type="email" id="email" name="email" class="form-control" 
                               value="${user.email}" placeholder="Enter email address" required>
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="role" class="form-label">
                            Role <span class="required">*</span>
                        </label>
                        <select id="role" name="role" class="form-control" required>
                            <option value="">Select a role</option>
                            <c:forEach var="role" items="${roles}">
                                <option value="${role}" ${user.role == role ? 'selected' : ''}>${role.name()}</option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="status" class="form-label">
                            Status <span class="required">*</span>
                        </label>
                        <select id="status" name="status" class="form-control" required>
                            <option value="">Select a status</option>
                            <c:forEach var="status" items="${statuses}">
                                <option value="${status}" ${user.status == status ? 'selected' : ''}>${status.name()}</option>
                            </c:forEach>
                        </select>
                    </div>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn">
                        <i class="fas fa-save"></i> Update User
                    </button>
                    <a href="<c:url value='/admin/users'/>" class="btn btn-secondary">
                        <i class="fas fa-times"></i> Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
