<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${album.title} - eMotions</title>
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
        
        .album-info {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        
        .album-info h3 {
            color: #8b7355;
            margin-bottom: 10px;
        }
        
        .album-info p {
            color: #666;
            margin-bottom: 5px;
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
        
        .danger {
            background: #dc3545;
            color: #fff;
        }
        
        .danger:hover {
            background: #c82333;
        }
        
        .photos-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }
        
        .photo-card {
            border: 1px solid #eee;
            border-radius: 10px;
            overflow: hidden;
            transition: box-shadow 0.3s ease;
            background: #fff;
        }
        
        .photo-card:hover {
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .photo-image {
            width: 100%;
            height: 200px;
            object-fit: cover;
            background: #f8f9fa;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #666;
        }
        
        .photo-info {
            padding: 15px;
        }
        
        .photo-filename {
            font-weight: bold;
            color: #8b7355;
            margin-bottom: 5px;
            word-break: break-all;
        }
        
        .photo-tags {
            color: #666;
            font-size: 12px;
            margin-bottom: 10px;
        }
        
        .photo-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
        }
        
        .photo-date {
            color: #666;
            font-size: 12px;
        }
        
        .watermark-badge {
            background: #28a745;
            color: #fff;
            padding: 2px 6px;
            border-radius: 3px;
            font-size: 10px;
            font-weight: bold;
        }
        
        .photo-actions {
            display: flex;
            gap: 5px;
        }
        
        .btn-small {
            padding: 6px 10px;
            font-size: 11px;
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
        
        .stats-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        
        .stat {
            text-align: center;
        }
        
        .stat-number {
            font-weight: bold;
            color: #8b7355;
            font-size: 20px;
        }
        
        .stat-label {
            color: #666;
            font-size: 12px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-images"></i> ${album.title}</h1>
            <c:if test="${user.role == 'PHOTOGRAPHER' || user.role == 'ADMIN'}">
                <a href="<c:url value='/photos/upload/${album.id}'/>" class="btn primary">
                    <i class="fas fa-upload"></i> Upload Photos
                </a>
            </c:if>
        </div>
        
        <div class="album-info">
            <h3><i class="fas fa-info-circle"></i> Album Information</h3>
            <p><strong>Title:</strong> ${album.title}</p>
            <c:if test="${not empty album.description}">
                <p><strong>Description:</strong> ${album.description}</p>
            </c:if>
            <p><strong>Created:</strong> ${album.createdDate}</p>
            <p><strong>Booking:</strong> ${booking.event.name} (${booking.event.eventDate})</p>
            <p><strong>Event Location:</strong> ${booking.event.location}</p>
        </div>
        
        <div class="stats-bar">
            <div class="stat">
                <div class="stat-number">${photos.size()}</div>
                <div class="stat-label">Total Photos</div>
            </div>
            <div class="stat">
                <div class="stat-number">${album.createdDate}</div>
                <div class="stat-label">Created Date</div>
            </div>
            <div class="stat">
                <div class="stat-number">${booking.status}</div>
                <div class="stat-label">Booking Status</div>
            </div>
        </div>
        
        <c:choose>
            <c:when test="${empty photos}">
                <div class="empty-state">
                    <i class="fas fa-camera"></i>
                    <h3>No photos yet</h3>
                    <p>No photos have been uploaded to this album yet.</p>
                    <c:if test="${user.role == 'PHOTOGRAPHER' || user.role == 'ADMIN'}">
                        <a href="<c:url value='/photos/upload/${album.id}'/>" class="btn primary" style="margin-top: 20px;">
                            <i class="fas fa-upload"></i> Upload First Photo
                        </a>
                    </c:if>
                </div>
            </c:when>
            <c:otherwise>
                <div class="photos-grid">
                    <c:forEach var="photo" items="${photos}">
                        <div class="photo-card">
                            <div class="photo-image">
                                <img src="<c:url value='/${photo.filePath}'/>" alt="${photo.fileName}" 
                                     style="width: 100%; height: 200px; object-fit: cover;" 
                                     onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                <div style="display: none; width: 100%; height: 200px; background: #f8f9fa; align-items: center; justify-content: center;">
                                    <i class="fas fa-image" style="font-size: 48px; color: #8b7355;"></i>
                                </div>
                            </div>
                            <div class="photo-info">
                                <div class="photo-filename">${photo.fileName}</div>
                                <c:if test="${not empty photo.tags}">
                                    <div class="photo-tags">
                                        <i class="fas fa-tags"></i> ${photo.tags}
                                    </div>
                                </c:if>
                                <div class="photo-meta">
                                    <span class="photo-date">${photo.uploadedDate}</span>
                                    <c:if test="${photo.watermark}">
                                        <span class="watermark-badge">WATERMARKED</span>
                                    </c:if>
                                </div>
                                <div class="photo-actions">
                                    <a href="<c:url value='/photos/${photo.id}'/>" class="btn primary btn-small">
                                        <i class="fas fa-eye"></i> View
                                    </a>
                                    <c:if test="${user.role == 'PHOTOGRAPHER' || user.role == 'ADMIN'}">
                                        <form action="<c:url value='/photos/delete/${photo.id}'/>" method="post" style="display:inline">
                                            <button type="submit" class="btn danger btn-small" onclick="return confirm('Delete this photo?');">
                                                <i class="fas fa-trash"></i> Delete
                                            </button>
                                        </form>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
        
        <div style="margin-top: 30px; text-align: center;">
            <a href="<c:url value='/albums/booking/${booking.id}'/>" class="btn secondary">
                <i class="fas fa-arrow-left"></i> Back to Albums
            </a>
            <a href="<c:url value='/bookings/${booking.id}'/>" class="btn secondary">
                <i class="fas fa-calendar-check"></i> Booking Details
            </a>
            <a href="<c:url value='/'/>" class="btn secondary">
                <i class="fas fa-home"></i> Home
            </a>
        </div>
    </div>
</body>
</html>
