<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Event Management - Admin Dashboard</title>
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
        
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }
        
        .page-title {
            font-size: 2rem;
            color: #8b7355;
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
            font-size: 14px;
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
        
        .btn-success {
            background: #28a745;
        }
        
        .btn-success:hover {
            background: #218838;
        }
        
        .btn-info {
            background: #17a2b8;
        }
        
        .btn-info:hover {
            background: #138496;
        }
        
        .alert {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 8px;
            font-weight: 500;
        }
        
        .alert-success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .alert-danger {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .events-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }
        
        .event-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            overflow: hidden;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .event-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }
        
        .event-header {
            background: linear-gradient(135deg, #8b7355, #a68b5b);
            color: white;
            padding: 20px;
        }
        
        .event-title {
            font-size: 1.3rem;
            margin-bottom: 5px;
            font-weight: 600;
        }
        
        .event-date {
            font-size: 0.9rem;
            opacity: 0.9;
        }
        
        .event-body {
            padding: 20px;
        }
        
        .event-description {
            color: #666;
            margin-bottom: 15px;
            line-height: 1.5;
        }
        
        .event-details {
            margin-bottom: 20px;
        }
        
        .event-detail {
            display: flex;
            align-items: center;
            margin-bottom: 8px;
            font-size: 0.9rem;
        }
        
        .event-detail i {
            width: 20px;
            color: #8b7355;
            margin-right: 10px;
        }
        
        .event-actions {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }
        
        .btn-sm {
            padding: 8px 15px;
            font-size: 12px;
        }
        
        .no-events {
            text-align: center;
            padding: 60px 20px;
            color: #666;
        }
        
        .no-events i {
            font-size: 4rem;
            color: #ddd;
            margin-bottom: 20px;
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
            .events-grid {
                grid-template-columns: 1fr;
            }
            
            .page-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            
            .event-actions {
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <div class="admin-header">
        <h1 class="admin-title">Event Management</h1>
        <p class="admin-subtitle">Manage all events in the system</p>
    </div>
    
    <div class="container">
        <a href="<c:url value='/admin/dashboard'/>" class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
        
        <div class="page-header">
            <h2 class="page-title">All Events</h2>
            <a href="<c:url value='/admin/events/create'/>" class="btn btn-success">
                <i class="fas fa-plus"></i> Create New Event
            </a>
        </div>
        
        <c:if test="${not empty success}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> ${success}
            </div>
        </c:if>
        
        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>
        
        <c:choose>
            <c:when test="${not empty events}">
                <div class="events-grid">
                    <c:forEach var="event" items="${events}">
                        <div class="event-card">
                            <div class="event-header">
                                <h3 class="event-title">${event.name}</h3>
                                <div class="event-date">
                                    <i class="fas fa-calendar"></i>
                                    ${event.eventDate}
                                    <c:if test="${not empty event.eventTime}">
                                        at ${event.eventTime}
                                    </c:if>
                                </div>
                            </div>
                            
                            <div class="event-body">
                                <c:if test="${not empty event.description}">
                                    <div class="event-description">
                                        ${event.description}
                                    </div>
                                </c:if>
                                
                                <div class="event-details">
                                    <c:if test="${not empty event.location}">
                                        <div class="event-detail">
                                            <i class="fas fa-map-marker-alt"></i>
                                            <span>${event.location}</span>
                                        </div>
                                    </c:if>
                                    
                                    <div class="event-detail">
                                        <i class="fas fa-info-circle"></i>
                                        <span>Status: <strong>${event.status}</strong></span>
                                    </div>
                                    
                                    <div class="event-detail">
                                        <i class="fas fa-clock"></i>
                                        <span>Created: ${event.createdAt}</span>
                                    </div>
                                </div>
                                
                                <div class="event-actions">
                                    <a href="<c:url value='/admin/events/view/${event.id}'/>" class="btn btn-info btn-sm">
                                        <i class="fas fa-eye"></i> View
                                    </a>
                                    <a href="<c:url value='/admin/events/edit/${event.id}'/>" class="btn btn-sm">
                                        <i class="fas fa-edit"></i> Edit
                                    </a>
                                    <form method="post" action="<c:url value='/admin/events/delete/${event.id}'/>" style="display: inline;" 
                                          onsubmit="return confirm('Are you sure you want to delete this event?')">
                                        <button type="submit" class="btn btn-danger btn-sm">
                                            <i class="fas fa-trash"></i> Delete
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="no-events">
                    <i class="fas fa-calendar-times"></i>
                    <h3>No Events Found</h3>
                    <p>There are no events in the system yet.</p>
                    <a href="<c:url value='/admin/events/create'/>" class="btn btn-success" style="margin-top: 20px;">
                        <i class="fas fa-plus"></i> Create Your First Event
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
