<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Photo Details - Admin Panel</title>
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
            max-width: 1000px;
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
        
        .photo-display {
            text-align: center;
            margin-bottom: 30px;
            padding: 40px;
            background: #f8f9fa;
            border-radius: 10px;
        }
        
        .photo-display i {
            font-size: 120px;
            color: #8b7355;
            margin-bottom: 20px;
        }
        
        .photo-display h2 {
            color: #8b7355;
            margin-bottom: 10px;
        }
        
        .photo-display p {
            color: #666;
            font-size: 16px;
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
        
        .watermark-badge {
            background: #28a745;
            color: #fff;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: bold;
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
        
        .actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #eee;
        }
        
        .tags-display {
            background: #e9ecef;
            padding: 10px;
            border-radius: 5px;
            margin-top: 10px;
        }
        
        .tags-display i {
            color: #8b7355;
            margin-right: 5px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-image"></i> Photo Details</h1>
            <div>
                <a href="<c:url value='/admin/photos/edit/${photo.id}'/>" class="btn success">
                    <i class="fas fa-edit"></i> Edit Photo
                </a>
                <a href="<c:url value='/admin/photos'/>" class="btn secondary">
                    <i class="fas fa-arrow-left"></i> Back to Photos
                </a>
            </div>
        </div>
        
        <div class="photo-display">
            <div class="photo-image-container">
                <img src="<c:url value='/${photo.filePath}'/>" alt="${photo.fileName}" 
                     style="max-width: 100%; max-height: 500px; border-radius: 10px; box-shadow: 0 5px 15px rgba(0,0,0,0.2);" 
                     onerror="this.style.display='none'; this.nextElementSibling.style.display='block';">
                <div style="display: none; text-align: center;">
                    <i class="fas fa-image" style="font-size: 120px; color: #8b7355; margin-bottom: 20px;"></i>
                    <p style="color: #dc3545;">Image not found: ${photo.filePath}</p>
                </div>
            </div>
            <h2>${photo.fileName}</h2>
            <p>Photo in album: ${photo.album.title}</p>
            <c:if test="${photo.watermark}">
                <span class="watermark-badge">WATERMARKED</span>
            </c:if>
        </div>
        
        <div class="details-grid">
            <div class="detail-section">
                <h3><i class="fas fa-info-circle"></i> Photo Information</h3>
                <div class="detail-item">
                    <span class="detail-label">File Name</span>
                    <span class="detail-value">${photo.fileName}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">File Path</span>
                    <span class="detail-value">${photo.filePath}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">File Extension</span>
                    <span class="detail-value">${photo.fileExtension}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Uploaded Date</span>
                    <span class="detail-value">${photo.uploadedDate}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Watermark</span>
                    <span class="detail-value">${photo.watermark ? 'Yes' : 'No'}</span>
                </div>
                <c:if test="${not empty photo.tags}">
                    <div class="tags-display">
                        <i class="fas fa-tags"></i> ${photo.tags}
                    </div>
                </c:if>
            </div>
            
            <div class="detail-section">
                <h3><i class="fas fa-images"></i> Album Information</h3>
                <div class="detail-item">
                    <span class="detail-label">Album Title</span>
                    <span class="detail-value">${photo.album.title}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Album Description</span>
                    <span class="detail-value">${photo.album.description}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Album Created</span>
                    <span class="detail-value">${photo.album.createdDate}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Photos in Album</span>
                    <span class="detail-value">${photo.album.photoCount}</span>
                </div>
            </div>
            
            <div class="detail-section">
                <h3><i class="fas fa-calendar-check"></i> Booking Information</h3>
                <div class="detail-item">
                    <span class="detail-label">Event Name</span>
                    <span class="detail-value">${photo.album.booking.event.name}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Event Date</span>
                    <span class="detail-value">${photo.album.booking.event.eventDate}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Event Location</span>
                    <span class="detail-value">${photo.album.booking.event.location}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Client</span>
                    <span class="detail-value">${photo.album.booking.client.name}</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Client Email</span>
                    <span class="detail-value">${photo.album.booking.client.email}</span>
                </div>
                <c:if test="${not empty photo.album.booking.photographer}">
                    <div class="detail-item">
                        <span class="detail-label">Photographer</span>
                        <span class="detail-value">${photo.album.booking.photographer.name}</span>
                    </div>
                </c:if>
                <div class="detail-item">
                    <span class="detail-label">Booking Status</span>
                    <span class="detail-value">${photo.album.booking.status}</span>
                </div>
            </div>
        </div>
        
        <div class="actions">
            <a href="<c:url value='/admin/photos/edit/${photo.id}'/>" class="btn success">
                <i class="fas fa-edit"></i> Edit Photo
            </a>
            <form action="<c:url value='/admin/photos/delete/${photo.id}'/>" method="post" style="display:inline">
                <button type="submit" class="btn danger" onclick="return confirm('Delete this photo? This action cannot be undone.');">
                    <i class="fas fa-trash"></i> Delete Photo
                </button>
            </form>
            <a href="<c:url value='/albums/${photo.album.id}'/>" class="btn primary">
                <i class="fas fa-images"></i> View Album
            </a>
            <a href="<c:url value='/bookings/${photo.album.booking.id}'/>" class="btn primary">
                <i class="fas fa-calendar-check"></i> View Booking
            </a>
            <a href="<c:url value='/admin/photos'/>" class="btn secondary">
                <i class="fas fa-arrow-left"></i> Back to Photos
            </a>
        </div>
    </div>
</body>
</html>
