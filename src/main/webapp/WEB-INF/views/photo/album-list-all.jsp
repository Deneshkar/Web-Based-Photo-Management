<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Photo Albums - eMotions</title>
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
            padding-bottom: 20px;
            border-bottom: 2px solid #8b7355;
        }
        
        h1 {
            font-weight: 300;
            color: #8b7355;
            font-size: 28px;
        }
        
        .btn {
            display: inline-block;
            padding: 12px 20px;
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
        
        .albums-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }
        
        .album-card {
            border: 1px solid #eee;
            border-radius: 10px;
            padding: 20px;
            transition: box-shadow 0.3s ease;
            background: #fff;
        }
        
        .album-card:hover {
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .album-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }
        
        .album-title {
            font-weight: bold;
            color: #8b7355;
            font-size: 18px;
        }
        
        .album-date {
            color: #666;
            font-size: 12px;
        }
        
        .album-description {
            color: #666;
            margin-bottom: 15px;
            line-height: 1.5;
        }
        
        .booking-info {
            background: #f8f9fa;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 15px;
        }
        
        .booking-info h4 {
            color: #8b7355;
            margin-bottom: 5px;
            font-size: 14px;
        }
        
        .booking-info p {
            color: #666;
            font-size: 12px;
            margin-bottom: 3px;
        }
        
        .album-stats {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            padding: 10px;
            background: #f8f9fa;
            border-radius: 5px;
        }
        
        .stat {
            text-align: center;
        }
        
        .stat-number {
            font-weight: bold;
            color: #8b7355;
            font-size: 16px;
        }
        
        .stat-label {
            color: #666;
            font-size: 11px;
        }
        
        .album-actions {
            display: flex;
            gap: 10px;
        }
        
        .btn-small {
            padding: 8px 12px;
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
        
        .empty-state h3 {
            color: #8b7355;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-images"></i> All Photo Albums</h1>
            <a href="<c:url value='/bookings'/>" class="btn secondary">
                <i class="fas fa-calendar-check"></i> View Bookings
            </a>
        </div>
        
        <c:choose>
            <c:when test="${empty albums}">
                <div class="empty-state">
                    <i class="fas fa-images"></i>
                    <h3>No albums found</h3>
                    <p>No photo albums have been created yet.</p>
                    <a href="<c:url value='/bookings'/>" class="btn primary" style="margin-top: 20px;">
                        <i class="fas fa-calendar-check"></i> View Bookings to Create Albums
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="albums-grid">
                    <c:forEach var="album" items="${albums}">
                        <div class="album-card">
                            <div class="album-header">
                                <span class="album-title">${album.title}</span>
                                <span class="album-date">${album.createdDate}</span>
                            </div>
                            
                            <c:if test="${not empty album.description}">
                                <div class="album-description">${album.description}</div>
                            </c:if>
                            
                            <div class="booking-info">
                                <h4><i class="fas fa-calendar-check"></i> ${album.booking.event.name}</h4>
                                <p><strong>Date:</strong> ${album.booking.event.eventDate}</p>
                                <p><strong>Location:</strong> ${album.booking.event.location}</p>
                                <p><strong>Client:</strong> ${album.booking.client.name}</p>
                                <p><strong>Status:</strong> ${album.booking.status}</p>
                            </div>
                            
                            <div class="album-stats">
                                <div class="stat">
                                    <div class="stat-number">${album.photoCount}</div>
                                    <div class="stat-label">Photos</div>
                                </div>
                                <div class="stat">
                                    <div class="stat-number">${album.createdDate}</div>
                                    <div class="stat-label">Created</div>
                                </div>
                            </div>
                            
                            <div class="album-actions">
                                <a href="<c:url value='/albums/${album.id}'/>" class="btn primary btn-small">
                                    <i class="fas fa-eye"></i> View Photos
                                </a>
                                <a href="<c:url value='/photos/upload/${album.id}'/>" class="btn secondary btn-small">
                                    <i class="fas fa-upload"></i> Upload
                                </a>
                                <a href="<c:url value='/bookings/${album.booking.id}'/>" class="btn secondary btn-small">
                                    <i class="fas fa-calendar-check"></i> Booking
                                </a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
        
        <div style="margin-top: 30px; text-align: center;">
            <a href="<c:url value='/bookings'/>" class="btn secondary">
                <i class="fas fa-calendar-check"></i> View Bookings
            </a>
            <a href="<c:url value='/'/>" class="btn secondary">
                <i class="fas fa-home"></i> Home
            </a>
        </div>
    </div>
</body>
</html>
