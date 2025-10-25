<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking Details - eMotions</title>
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
        
        .container {
            max-width: 900px;
            margin: 40px auto;
            background: #fff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }
        
        h1 {
            font-weight: 300;
            color: #8b7355;
        }
        
        .status {
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: bold;
            text-transform: uppercase;
        }
        
        .status.pending {
            background: #fff3cd;
            color: #856404;
        }
        
        .status.confirmed {
            background: #d4edda;
            color: #155724;
        }
        
        .status.completed {
            background: #d1ecf1;
            color: #0c5460;
        }
        
        .status.cancelled {
            background: #f8d7da;
            color: #721c24;
        }
        
        .details-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            margin-bottom: 30px;
        }
        
        .detail-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
        }
        
        .detail-section h3 {
            color: #8b7355;
            margin-bottom: 15px;
            font-size: 18px;
        }
        
        .detail-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
        }
        
        .detail-item:last-child {
            border-bottom: none;
            margin-bottom: 0;
        }
        
        .detail-label {
            font-weight: 500;
            color: #666;
        }
        
        .detail-value {
            color: #333;
        }
        
        .actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #eee;
        }
        
        .btn {
            display: inline-block;
            padding: 12px 20px;
            border-radius: 8px;
            text-decoration: none;
            cursor: pointer;
            border: none;
            font-size: 14px;
            transition: background 0.3s ease;
        }
        
        .primary {
            background: #8b7355;
            color: #fff;
        }
        
        .primary:hover {
            background: #7a6249;
        }
        
        .secondary {
            background: #6c757d;
            color: #fff;
        }
        
        .secondary:hover {
            background: #5a6268;
        }
        
        .success {
            background: #28a745;
            color: #fff;
        }
        
        .success:hover {
            background: #218838;
        }
        
        .danger {
            background: #dc3545;
            color: #fff;
        }
        
        .danger:hover {
            background: #c82333;
        }
        
        .status-form {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-top: 20px;
        }
        
        .status-form h4 {
            color: #8b7355;
            margin-bottom: 15px;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #666;
            font-weight: 500;
        }
        
        .form-group select {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }
        
        .btn-small {
            padding: 8px 15px;
            font-size: 12px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-calendar-check"></i> Booking #${booking.id}</h1>
            <span class="status ${booking.status.name().toLowerCase()}">${booking.status}</span>
        </div>
        
        <div class="details-grid">
            <div class="detail-section">
                <h3><i class="fas fa-calendar-alt"></i> Event Details</h3>
                <div class="detail-item">
                    <span class="detail-label">Event Name</span>
                    <span class="detail-value">${booking.event.name}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Date</span>
                    <span class="detail-value">${booking.event.eventDate}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Time</span>
                    <span class="detail-value">${booking.event.eventTime}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Location</span>
                    <span class="detail-value">${booking.event.location}</span>
                </div>
                <c:if test="${not empty booking.event.description}">
                    <div class="detail-item">
                        <span class="detail-label">Description</span>
                        <span class="detail-value">${booking.event.description}</span>
                    </div>
                </c:if>
            </div>
            
            <div class="detail-section">
                <h3><i class="fas fa-users"></i> People</h3>
                <div class="detail-item">
                    <span class="detail-label">Client</span>
                    <span class="detail-value">${booking.client.name}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Client Email</span>
                    <span class="detail-value">${booking.client.email}</span>
                </div>
                <c:choose>
                    <c:when test="${not empty booking.photographer}">
                        <div class="detail-item">
                            <span class="detail-label">Photographer</span>
                            <span class="detail-value">${booking.photographer.name}</span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Photographer Email</span>
                            <span class="detail-value">${booking.photographer.email}</span>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="detail-item">
                            <span class="detail-label">Photographer</span>
                            <span class="detail-value" style="color: #dc3545;">Not Assigned</span>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
            
            <div class="detail-section">
                <h3><i class="fas fa-info-circle"></i> Booking Info</h3>
                <div class="detail-item">
                    <span class="detail-label">Booking ID</span>
                    <span class="detail-value">#${booking.id}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Status</span>
                    <span class="detail-value">${booking.status}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Created</span>
                    <span class="detail-value">${booking.createdDate}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Last Updated</span>
                    <span class="detail-value">${booking.updatedDate}</span>
                </div>
            </div>
        </div>
        
        <c:if test="${user.role == 'ADMIN' || user.role == 'PHOTOGRAPHER'}">
            <div class="status-form">
                <h4><i class="fas fa-edit"></i> Update Status</h4>
                <form action="<c:url value='/bookings/update/${booking.id}'/>" method="post">
                    <div class="form-group">
                        <label for="status">New Status</label>
                        <select id="status" name="status" required>
                            <option value="PENDING" ${booking.status == 'PENDING' ? 'selected' : ''}>Pending</option>
                            <option value="CONFIRMED" ${booking.status == 'CONFIRMED' ? 'selected' : ''}>Confirmed</option>
                            <option value="COMPLETED" ${booking.status == 'COMPLETED' ? 'selected' : ''}>Completed</option>
                            <option value="CANCELLED" ${booking.status == 'CANCELLED' ? 'selected' : ''}>Cancelled</option>
                        </select>
                    </div>
                    <button type="submit" class="btn success btn-small">
                        <i class="fas fa-save"></i> Update Status
                    </button>
                </form>
            </div>
        </c:if>
        
        <div class="actions">
            <a href="<c:url value='/albums/booking/${booking.id}'/>" class="btn primary">
                <i class="fas fa-images"></i> View Photo Albums
            </a>
            <a href="<c:url value='/bookings'/>" class="btn secondary">
                <i class="fas fa-arrow-left"></i> Back to Bookings
            </a>
            <a href="<c:url value='/'/>" class="btn secondary">
                <i class="fas fa-home"></i> Home
            </a>
        </div>
    </div>
</body>
</html>
