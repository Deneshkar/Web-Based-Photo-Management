<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Event - Admin Dashboard</title>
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
        
        .form-control[type="date"],
        .form-control[type="time"] {
            padding: 11px 15px;
        }
        
        textarea.form-control {
            resize: vertical;
            min-height: 120px;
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
        <h1 class="admin-title">Edit Event</h1>
        <p class="admin-subtitle">Update event information</p>
    </div>
    
    <div class="container">
        <a href="<c:url value='/admin/events'/>" class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to Event Management
        </a>
        
        <div class="form-card">
            <div class="form-header">
                <h2 class="form-title">Edit Event: ${event.name}</h2>
                <p class="form-subtitle">Update the information below to modify this event</p>
            </div>
            
            <c:if test="${not empty error}">
                <div class="alert alert-danger">
                    <i class="fas fa-exclamation-circle"></i> ${error}
                </div>
            </c:if>
            
            <form method="post" action="<c:url value='/admin/events/edit/${event.id}'/>">
                <div class="form-group">
                    <label for="name" class="form-label">
                        Event Name <span class="required">*</span>
                    </label>
                    <input type="text" id="name" name="name" class="form-control" 
                           value="${event.name}" placeholder="Enter event name" required>
                </div>
                
                <div class="form-group">
                    <label for="description" class="form-label">Description</label>
                    <textarea id="description" name="description" class="form-control" 
                              placeholder="Enter event description (optional)">${event.description}</textarea>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="eventDate" class="form-label">
                            Event Date <span class="required">*</span>
                        </label>
                        <input type="date" id="eventDate" name="eventDate" class="form-control" 
                               value="${event.eventDate}" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="eventTime" class="form-label">Event Time</label>
                        <input type="time" id="eventTime" name="eventTime" class="form-control" 
                               value="${event.eventTime}">
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="location" class="form-label">Location</label>
                    <input type="text" id="location" name="location" class="form-control" 
                           value="${event.location}" placeholder="Enter event location (optional)">
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn">
                        <i class="fas fa-save"></i> Update Event
                    </button>
                    <a href="<c:url value='/admin/events'/>" class="btn btn-secondary">
                        <i class="fas fa-times"></i> Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        // Set minimum date to today
        document.getElementById('eventDate').min = new Date().toISOString().split('T')[0];
    </script>
</body>
</html>
