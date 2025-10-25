<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Photo Management - Admin Panel</title>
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
            max-width: 1400px;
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
        
        .photos-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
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
            position: relative;
        }
        
        .watermark-overlay {
            position: absolute;
            top: 10px;
            right: 10px;
            background: rgba(139, 115, 85, 0.8);
            color: white;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 10px;
            font-weight: bold;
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
        
        .album-info {
            background: #f8f9fa;
            padding: 8px;
            border-radius: 5px;
            margin-bottom: 10px;
        }
        
        .album-info h4 {
            color: #8b7355;
            margin-bottom: 3px;
            font-size: 12px;
        }
        
        .album-info p {
            color: #666;
            font-size: 11px;
            margin-bottom: 2px;
        }
        
        .photo-actions {
            display: flex;
            gap: 5px;
            flex-wrap: wrap;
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
        
        .filter-bar {
            display: flex;
            gap: 15px;
            margin-bottom: 20px;
            align-items: center;
        }
        
        .filter-bar select {
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            background: #fff;
        }
        
        .search-box {
            flex: 1;
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-camera"></i> Photo Management</h1>
            <div>
                <a href="<c:url value='/admin/photos/add'/>" class="btn success">
                    <i class="fas fa-plus"></i> Add Photo
                </a>
                <a href="<c:url value='/admin/dashboard'/>" class="btn secondary">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </a>
            </div>
        </div>
        
        <div class="stats-bar">
            <div class="stat">
                <div class="stat-number">${photos.size()}</div>
                <div class="stat-label">Total Photos</div>
            </div>
            <div class="stat">
                <div class="stat-number">
                    <c:set var="watermarkedCount" value="0" />
                    <c:forEach var="photo" items="${photos}">
                        <c:if test="${photo.watermark}">
                            <c:set var="watermarkedCount" value="${watermarkedCount + 1}" />
                        </c:if>
                    </c:forEach>
                    ${watermarkedCount}
                </div>
                <div class="stat-label">Watermarked</div>
            </div>
            <div class="stat">
                <div class="stat-number">${albums.size()}</div>
                <div class="stat-label">Total Albums</div>
            </div>
        </div>
        
        <!-- Albums Section -->
        <c:if test="${not empty albums}">
            <div class="albums-section" style="margin-bottom: 40px;">
                <h2 style="color: #8b7355; margin-bottom: 20px; font-size: 24px;">
                    <i class="fas fa-images"></i> Photo Albums
                </h2>
                <div class="albums-grid" style="display: grid; grid-template-columns: repeat(auto-fill, minmax(350px, 1fr)); gap: 20px;">
                    <c:forEach var="album" items="${albums}">
                        <div class="album-card" style="background: #f8f9fa; border-radius: 10px; padding: 20px; border: 1px solid #e9ecef; transition: transform 0.2s; cursor: pointer;" 
                             onclick="window.location.href='<c:url value='/admin/photos/album/${album.id}'/>'">
                            <div class="album-header" style="margin-bottom: 15px;">
                                <h3 style="color: #8b7355; margin-bottom: 5px;">${album.title}</h3>
                                <c:if test="${album.booking != null}">
                                    <p style="color: #666; font-size: 14px;">
                                        <i class="fas fa-calendar"></i> ${album.booking.event.name}
                                    </p>
                                    <p style="color: #666; font-size: 14px;">
                                        <i class="fas fa-calendar-alt"></i> ${album.booking.event.eventDate}
                                    </p>
                                    <p style="color: #666; font-size: 14px;">
                                        <i class="fas fa-user"></i> ${album.booking.client.name}
                                    </p>
                                </c:if>
                                <c:if test="${not empty album.description}">
                                    <p style="color: #666; font-size: 12px; margin-top: 10px;">${album.description}</p>
                                </c:if>
                            </div>
                            
                            <div style="display: flex; justify-content: space-between; align-items: center;">
                                <div style="display: flex; gap: 10px; align-items: center;">
                                    <span style="background: #8b7355; color: white; padding: 4px 8px; border-radius: 12px; font-size: 12px;">
                                        <i class="fas fa-images"></i> ${photoCountsByAlbum[album.id]} photos
                                    </span>
                                </div>
                                <div style="display: flex; gap: 5px;">
                                    <a href="<c:url value='/admin/photos/add?albumId=${album.id}'/>" 
                                       class="btn btn-sm" style="background: #28a745; color: white; padding: 5px 10px; border-radius: 4px; text-decoration: none; font-size: 12px;"
                                       onclick="event.stopPropagation();">
                                        <i class="fas fa-plus"></i> Add Photos
                                    </a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </c:if>
        
        <c:if test="${empty albums}">
            <div class="empty-state">
                <i class="fas fa-images"></i>
                <h3>No albums found</h3>
                <p>No photo albums have been created yet. Albums are automatically created when users make bookings.</p>
                <a href="<c:url value='/admin/photos/add'/>" class="btn primary" style="margin-top: 20px;">
                    <i class="fas fa-plus"></i> Create Album Manually
                </a>
            </div>
        </c:if>
        
        <div style="margin-top: 30px; text-align: center;">
            <a href="<c:url value='/admin/photos/add'/>" class="btn success">
                <i class="fas fa-plus"></i> Add New Photo
            </a>
            <a href="<c:url value='/admin/dashboard'/>" class="btn secondary">
                <i class="fas fa-arrow-left"></i> Back to Dashboard
            </a>
            <a href="<c:url value='/photos'/>" class="btn secondary">
                <i class="fas fa-images"></i> View Public Gallery
            </a>
        </div>
    </div>
</body>
</html>
