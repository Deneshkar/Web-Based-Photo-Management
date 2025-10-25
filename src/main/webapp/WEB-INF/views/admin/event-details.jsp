<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Event Details - Admin Dashboard</title>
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
        
        .event-details-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        .event-header {
            background: linear-gradient(135deg, #8b7355, #a68b5b);
            color: white;
            padding: 40px;
            text-align: center;
        }
        
        .event-title {
            font-size: 2.5rem;
            margin-bottom: 15px;
            font-weight: 600;
        }
        
        .event-date {
            font-size: 1.2rem;
            opacity: 0.9;
            margin-bottom: 10px;
        }
        
        .event-location {
            font-size: 1.1rem;
            opacity: 0.8;
        }
        
        .event-body {
            padding: 40px;
        }
        
        .event-description {
            font-size: 1.1rem;
            line-height: 1.6;
            color: #555;
            margin-bottom: 30px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 10px;
            border-left: 4px solid #8b7355;
        }
        
        .event-info-grid {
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
        
        .event-actions {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
            flex-wrap: wrap;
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
        
        .status-badge {
            display: inline-block;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 12px;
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
        
        @media (max-width: 768px) {
            .event-actions {
                flex-direction: column;
            }
            
            .event-info-grid {
                grid-template-columns: 1fr;
            }
            
            .event-header {
                padding: 30px 20px;
            }
            
            .event-body {
                padding: 30px 20px;
            }
            
            .event-title {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <div class="admin-header">
        <h1 class="admin-title">Event Details</h1>
        <p class="admin-subtitle">View event information</p>
    </div>
    
    <div class="container">
        <a href="<c:url value='/admin/events'/>" class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to Event Management
        </a>
        
        <div class="event-details-card">
            <div class="event-header">
                <h2 class="event-title">${event.name}</h2>
                <div class="event-date">
                    <i class="fas fa-calendar"></i>
                    ${event.eventDate}
                    <c:if test="${not empty event.eventTime}">
                        at ${event.eventTime}
                    </c:if>
                </div>
                <c:if test="${not empty event.location}">
                    <div class="event-location">
                        <i class="fas fa-map-marker-alt"></i>
                        ${event.location}
                    </div>
                </c:if>
            </div>
            
            <div class="event-body">
                <c:if test="${not empty event.description}">
                    <div class="event-description">
                        ${event.description}
                    </div>
                </c:if>
                
                <div class="event-info-grid">
                    <div class="info-card">
                        <div class="info-icon">
                            <i class="fas fa-info-circle"></i>
                        </div>
                        <div class="info-label">Status</div>
                        <div class="info-value">
                            <span class="status-badge status-${event.status.toLowerCase()}">${event.status}</span>
                        </div>
                    </div>
                    
                    <div class="info-card">
                        <div class="info-icon">
                            <i class="fas fa-calendar-plus"></i>
                        </div>
                        <div class="info-label">Created</div>
                        <div class="info-value">
                            ${event.createdAt}
                        </div>
                    </div>
                    
                    <div class="info-card">
                        <div class="info-icon">
                            <i class="fas fa-edit"></i>
                        </div>
                        <div class="info-label">Last Updated</div>
                        <div class="info-value">
                            ${event.updatedAt}
                        </div>
                    </div>
                    
                    <div class="info-card">
                        <div class="info-icon">
                            <i class="fas fa-hashtag"></i>
                        </div>
                        <div class="info-label">Event ID</div>
                        <div class="info-value">#${event.id}</div>
                    </div>
                </div>
                
                <div class="event-actions">
                    <a href="<c:url value='/admin/events/edit/${event.id}'/>" class="btn">
                        <i class="fas fa-edit"></i> Edit Event
                    </a>
                    <a href="<c:url value='/admin/events'/>" class="btn btn-info">
                        <i class="fas fa-list"></i> All Events
                    </a>
                    <form method="post" action="<c:url value='/admin/events/delete/${event.id}'/>" style="display: inline;" 
                          onsubmit="return confirm('Are you sure you want to delete this event? This action cannot be undone.')">
                        <button type="submit" class="btn btn-danger">
                            <i class="fas fa-trash"></i> Delete Event
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
