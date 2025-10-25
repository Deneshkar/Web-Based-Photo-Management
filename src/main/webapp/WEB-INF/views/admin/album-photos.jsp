<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Album Photos - Admin Panel</title>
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
        
        .album-info {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 30px;
            border-left: 4px solid #8b7355;
        }
        
        .album-title {
            font-size: 24px;
            color: #8b7355;
            margin-bottom: 10px;
        }
        
        .album-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-top: 15px;
        }
        
        .detail-item {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #666;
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
            position: relative;
            overflow: hidden;
        }
        
        .photo-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        
        .watermark-overlay {
            position: absolute;
            top: 10px;
            right: 10px;
            background: rgba(139, 115, 85, 0.9);
            color: white;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 11px;
            font-weight: bold;
        }
        
        .photo-info {
            padding: 15px;
        }
        
        .photo-filename {
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
            word-break: break-all;
        }
        
        .photo-tags {
            color: #666;
            font-size: 12px;
            margin-bottom: 10px;
        }
        
        .photo-meta {
            color: #999;
            font-size: 11px;
            margin-bottom: 15px;
        }
        
        .photo-actions {
            display: flex;
            gap: 10px;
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
        
        .empty-state h3 {
            color: #8b7355;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-images"></i> Album Photos</h1>
            <div>
                <a href="<c:url value='/admin/photos'/>" class="btn secondary">
                    <i class="fas fa-arrow-left"></i> Back to Albums
                </a>
                <a href="<c:url value='/admin/photos/add?albumId=${album.id}'/>" class="btn success">
                    <i class="fas fa-plus"></i> Add Photos
                </a>
            </div>
        </div>

        <c:if test="${not empty success}">
            <div style="background: #d4edda; color: #155724; padding: 15px; border-radius: 8px; margin-bottom: 20px; border: 1px solid #c3e6cb;">
                <i class="fas fa-check-circle"></i> ${success}
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div style="background: #f8d7da; color: #721c24; padding: 15px; border-radius: 8px; margin-bottom: 20px; border: 1px solid #f5c6cb;">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>
        
        <div class="album-info">
            <div class="album-title">${album.title}</div>
            <c:if test="${not empty album.description}">
                <p style="color: #666; margin-bottom: 15px;">${album.description}</p>
            </c:if>
            <div class="album-details">
                <c:if test="${album.booking != null}">
                    <div class="detail-item">
                        <i class="fas fa-calendar"></i>
                        <span><strong>Event:</strong> ${album.booking.event.name}</span>
                    </div>
                    <div class="detail-item">
                        <i class="fas fa-calendar-alt"></i>
                        <span><strong>Date:</strong> ${album.booking.event.eventDate}</span>
                    </div>
                    <div class="detail-item">
                        <i class="fas fa-user"></i>
                        <span><strong>Client:</strong> ${album.booking.client.name}</span>
                    </div>
                    <div class="detail-item">
                        <i class="fas fa-tag"></i>
                        <span><strong>Booking:</strong> #${album.booking.id}</span>
                    </div>
                </c:if>
                <div class="detail-item">
                    <i class="fas fa-images"></i>
                    <span><strong>Photos:</strong> ${photos.size()}</span>
                </div>
            </div>
        </div>
        
        <c:choose>
            <c:when test="${empty photos}">
                <div class="empty-state">
                    <i class="fas fa-camera"></i>
                    <h3>No photos in this album</h3>
                    <p>This album doesn't contain any photos yet.</p>
                    <a href="<c:url value='/admin/photos/add?albumId=${album.id}'/>" class="btn primary" style="margin-top: 20px;">
                        <i class="fas fa-plus"></i> Add First Photo
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="photos-grid">
                    <c:forEach var="photo" items="${photos}">
                        <div class="photo-card">
                            <div class="photo-image">
                                <img src="<c:url value='/${photo.filePath}'/>" alt="${photo.fileName}" 
                                     onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                <div style="display: none; width: 100%; height: 100%; background: #f8f9fa; align-items: center; justify-content: center; flex-direction: column;">
                                    <i class="fas fa-image" style="font-size: 48px; color: #8b7355;"></i>
                                    <small style="color: #666; margin-top: 10px;">Image not found</small>
                                </div>
                                <c:if test="${photo.watermark}">
                                    <div class="watermark-overlay">WATERMARKED</div>
                                </c:if>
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
                                </div>
                                
                                <div class="photo-actions">
                                    <a href="<c:url value='/admin/photos/edit/${photo.id}'/>" class="btn primary btn-small">
                                        <i class="fas fa-edit"></i> Edit
                                    </a>
                                    <a href="<c:url value='/admin/photos/view/${photo.id}'/>" class="btn secondary btn-small">
                                        <i class="fas fa-eye"></i> View
                                    </a>
                                    <button type="button" class="btn danger btn-small" onclick="confirmDelete(${photo.id}, '${photo.fileName}')">
                                        <i class="fas fa-trash"></i> Delete
                                    </button>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Delete Confirmation Modal -->
    <div id="deleteModal" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 1000; align-items: center; justify-content: center;">
        <div style="background: white; padding: 30px; border-radius: 10px; max-width: 400px; text-align: center;">
            <h3 style="color: #dc3545; margin-bottom: 20px;">
                <i class="fas fa-exclamation-triangle"></i> Confirm Delete
            </h3>
            <p style="margin-bottom: 20px;">Are you sure you want to delete this photo?</p>
            <p style="font-size: 14px; color: #666; margin-bottom: 30px;">
                <strong>File:</strong> <span id="deleteFileName"></span><br>
                <strong>Album:</strong> ${album.title}
            </p>
            <div style="display: flex; gap: 15px; justify-content: center;">
                <form id="deleteForm" method="post" style="display: inline;">
                    <button type="submit" class="btn danger">
                        <i class="fas fa-trash"></i> Yes, Delete
                    </button>
                </form>
                <button type="button" class="btn secondary" onclick="closeDeleteModal()">
                    <i class="fas fa-times"></i> Cancel
                </button>
            </div>
        </div>
    </div>

    <script>
        function confirmDelete(photoId, fileName) {
            document.getElementById('deleteFileName').textContent = fileName;
            document.getElementById('deleteForm').action = '<c:url value="/admin/photos/delete/"/>' + photoId;
            document.getElementById('deleteModal').style.display = 'flex';
        }
        
        function closeDeleteModal() {
            document.getElementById('deleteModal').style.display = 'none';
        }
        
        // Close modal when clicking outside
        document.getElementById('deleteModal').addEventListener('click', function(e) {
            if (e.target === this) {
                closeDeleteModal();
            }
        });
    </script>
</body>
</html>
