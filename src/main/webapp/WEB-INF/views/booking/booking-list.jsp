<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bookings - eMotions</title>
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
            max-width: 1200px;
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
        
        .btn {
            display: inline-block;
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
            margin-right: 10px;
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
        
        .bookings-grid {
            display: grid;
            gap: 20px;
        }
        
        .booking-card {
            border: 1px solid #eee;
            border-radius: 10px;
            padding: 20px;
            transition: box-shadow 0.3s ease;
        }
        
        .booking-card:hover {
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .booking-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }
        
        .booking-id {
            font-weight: bold;
            color: #8b7355;
        }
        
        .status {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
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
        
        .booking-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 15px;
        }
        
        .detail-item {
            display: flex;
            flex-direction: column;
        }
        
        .detail-label {
            font-size: 12px;
            color: #666;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 5px;
        }
        
        .detail-value {
            font-weight: 500;
        }
        
        .booking-actions {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }
        
        .btn-small {
            padding: 6px 12px;
            font-size: 12px;
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #666;
        }
        
        .empty-state i {
            font-size: 48px;
            color: #ddd;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-calendar-check"></i> My Bookings</h1>
            <c:if test="${user.role == 'CLIENT'}">
                <a href="<c:url value='/bookings/create'/>" class="btn primary">
                    <i class="fas fa-plus"></i> New Booking
                </a>
            </c:if>
        </div>
        
        <c:choose>
            <c:when test="${empty bookings}">
                <div class="empty-state">
                    <i class="fas fa-calendar-times"></i>
                    <h3>No bookings found</h3>
                    <p>You don't have any bookings yet.</p>
                    <c:if test="${user.role == 'CLIENT'}">
                        <a href="<c:url value='/bookings/create'/>" class="btn primary" style="margin-top: 20px;">
                            <i class="fas fa-plus"></i> Create Your First Booking
                        </a>
                    </c:if>
                </div>
            </c:when>
            <c:otherwise>
                <div class="bookings-grid">
                    <c:forEach var="booking" items="${bookings}">
                        <div class="booking-card">
                            <div class="booking-header">
                                <span class="booking-id">Booking #${booking.id}</span>
                                <span class="status ${booking.status.name().toLowerCase()}">${booking.status}</span>
                            </div>
                            
                            <div class="booking-details">
                                <div class="detail-item">
                                    <span class="detail-label">Event</span>
                                    <span class="detail-value">${booking.event.name}</span>
                                </div>
                                <div class="detail-item">
                                    <span class="detail-label">Date</span>
                                    <span class="detail-value">${booking.event.eventDate}</span>
                                </div>
                                <div class="detail-item">
                                    <span class="detail-label">Location</span>
                                    <span class="detail-value">${booking.event.location}</span>
                                </div>
                                <c:if test="${not empty booking.photographer}">
                                    <div class="detail-item">
                                        <span class="detail-label">Photographer</span>
                                        <span class="detail-value">${booking.photographer.name}</span>
                                    </div>
                                </c:if>
                                <div class="detail-item">
                                    <span class="detail-label">Created</span>
                                    <span class="detail-value">${booking.createdDate}</span>
                                </div>
                            </div>
                            
                            <div class="booking-actions">
                                <a href="<c:url value='/bookings/${booking.id}'/>" class="btn primary btn-small">
                                    <i class="fas fa-eye"></i> View Details
                                </a>
                                <a href="<c:url value='/albums/booking/${booking.id}'/>" class="btn secondary btn-small">
                                    <i class="fas fa-images"></i> Albums
                                </a>
                                <c:if test="${user.role == 'CLIENT'}">
                                    <a href="<c:url value='/payments/create?bookingId=${booking.id}'/>" class="btn primary btn-small">
                                        <i class="fas fa-credit-card"></i> Pay Now
                                    </a>
                                </c:if>
                                <a href="<c:url value='/'/>" class="btn secondary btn-small">
                                    <i class="fas fa-home"></i> Home
                                </a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
