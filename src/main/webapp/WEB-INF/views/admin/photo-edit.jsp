<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Photo - Admin Panel</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Georgia', serif;
            background-color: #f5f3f0;
            color: #333;
            margin: 0;
            padding: 0;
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
            margin: 0;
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
        
        .primary { background: #8b7355; color: #fff; }
        .primary:hover { background: #7a6249; }
        
        .secondary { background: #6c757d; color: #fff; }
        .secondary:hover { background: #5a6268; }
        
        .danger { background: #dc3545; color: #fff; }
        .danger:hover { background: #c82333; }
        
        .success { background: #28a745; color: #fff; }
        .success:hover { background: #218838; }
        
        .form-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            margin-top: 20px;
        }
        
        .photo-preview {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 20px;
            text-align: center;
        }
        
        .photo-preview img {
            max-width: 100%;
            max-height: 400px;
            border-radius: 8px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .photo-info {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-top: 20px;
        }
        
        .photo-info h3 {
            color: #8b7355;
            margin-bottom: 15px;
        }
        
        .photo-info p {
            margin-bottom: 10px;
            color: #555;
        }
        
        .photo-info p strong {
            color: #333;
        }
        
        .form-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #333;
        }
        
        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
            font-family: inherit;
        }
        
        .form-group textarea {
            height: 100px;
            resize: vertical;
        }
        
        .checkbox-group {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .checkbox-group input[type="checkbox"] {
            width: auto;
            margin: 0;
        }
        
        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #ddd;
        }
        
        .alert {
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        
        .alert-success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .alert-error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .watermark-indicator {
            display: inline-block;
            background: rgba(139, 115, 85, 0.8);
            color: white;
            padding: 5px 10px;
            border-radius: 5px;
            font-size: 12px;
            font-weight: bold;
            margin-left: 10px;
        }
        
        @media (max-width: 768px) {
            .form-container {
                grid-template-columns: 1fr;
            }
            
            .container {
                margin: 20px;
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
        <h1><i class="fas fa-edit"></i> Edit Photo</h1>
            <div>
                <a href="<c:url value='/admin/photos/album/${photo.album.id}'/>" class="btn secondary">
                    <i class="fas fa-arrow-left"></i> Back to Album
                </a>
                <a href="<c:url value='/admin/photos'/>" class="btn secondary">
                    <i class="fas fa-images"></i> All Albums
                </a>
            </div>
        </div>

        <c:if test="${not empty success}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> ${success}
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>

        <div class="form-container">
            <!-- Photo Preview -->
        <div class="photo-preview">
                <h3><i class="fas fa-image"></i> Photo Preview</h3>
                <img src="<c:url value='/${photo.filePath}'/>" alt="${photo.fileName}" 
                     onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                <div style="display: none; width: 100%; height: 200px; background: #f8f9fa; align-items: center; justify-content: center; flex-direction: column; color: #8b7355;">
                    <i class="fas fa-image" style="font-size: 48px; margin-bottom: 10px;"></i>
                    <small>Image not found</small>
        </div>
        
        <div class="photo-info">
            <h3><i class="fas fa-info-circle"></i> Photo Information</h3>
                    <p><strong>File Name:</strong> ${photo.fileName}</p>
                    <p><strong>Upload Date:</strong> ${photo.uploadedDate}</p>
                    <p><strong>Album:</strong> ${photo.album.title}</p>
                    <c:if test="${photo.album.booking != null}">
            <p><strong>Event:</strong> ${photo.album.booking.event.name}</p>
            <p><strong>Client:</strong> ${photo.album.booking.client.name}</p>
                        <p><strong>Event Date:</strong> ${photo.album.booking.event.eventDate}</p>
                    </c:if>
                    <p><strong>Current Tags:</strong> 
                        <c:choose>
                            <c:when test="${not empty photo.tags}">${photo.tags}</c:when>
                            <c:otherwise>No tags</c:otherwise>
                        </c:choose>
                    </p>
                    <p><strong>Watermark Status:</strong> 
                        <c:choose>
                            <c:when test="${photo.watermark}">
                                <span class="watermark-indicator">WATERMARKED</span>
                            </c:when>
                            <c:otherwise>No watermark</c:otherwise>
                        </c:choose>
                    </p>
                </div>
        </div>
        
            <!-- Edit Form -->
            <div class="form-section">
                <h3><i class="fas fa-edit"></i> Edit Photo Details</h3>
                
                <form action="<c:url value='/admin/photos/update/${photo.id}'/>" method="post">
            <div class="form-group">
                        <label for="tags">
                            <i class="fas fa-tags"></i> Tags
                        </label>
                        <textarea id="tags" name="tags" placeholder="Enter tags separated by commas (e.g., wedding, ceremony, bride, groom)">${photo.tags}</textarea>
                        <small style="color: #666; font-size: 12px;">Separate multiple tags with commas</small>
            </div>
            
            <div class="form-group">
                <div class="checkbox-group">
                            <input type="checkbox" id="watermark" name="watermark" value="true" 
                                   <c:if test="${photo.watermark}">checked</c:if>>
                            <label for="watermark">
                                <i class="fas fa-stamp"></i> Apply Watermark
                            </label>
                </div>
                        <small style="color: #666; font-size: 12px;">Watermarked photos are considered premium quality and featured on homepage</small>
            </div>
            
                    <div class="form-actions">
                        <button type="submit" class="btn success">
                    <i class="fas fa-save"></i> Update Photo
                </button>
                        <a href="<c:url value='/admin/photos/album/${photo.album.id}'/>" class="btn secondary">
                    <i class="fas fa-times"></i> Cancel
                </a>
                        <button type="button" class="btn danger" onclick="confirmDelete()">
                            <i class="fas fa-trash"></i> Delete Photo
                        </button>
            </div>
        </form>
    </div>
        </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div id="deleteModal" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 1000; align-items: center; justify-content: center;">
        <div style="background: white; padding: 30px; border-radius: 10px; max-width: 400px; text-align: center;">
            <h3 style="color: #dc3545; margin-bottom: 20px;">
                <i class="fas fa-exclamation-triangle"></i> Confirm Delete
            </h3>
            <p style="margin-bottom: 20px;">Are you sure you want to delete this photo?</p>
            <p style="font-size: 14px; color: #666; margin-bottom: 30px;">
                <strong>File:</strong> ${photo.fileName}<br>
                <strong>Album:</strong> ${photo.album.title}
            </p>
            <div style="display: flex; gap: 15px; justify-content: center;">
                <form action="<c:url value='/admin/photos/delete/${photo.id}'/>" method="post" style="display: inline;">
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
        function confirmDelete() {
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
