<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Photo - Admin Panel</title>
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
            max-width: 800px;
            margin: 40px auto;
            background: #fff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        
        h1 {
            font-weight: 300;
            color: #8b7355;
            margin-bottom: 30px;
            text-align: center;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            color: #666;
            font-weight: 500;
        }
        
        input[type="file"], input[type="text"], select, textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
            background: #fff;
        }
        
        input[type="file"]:focus, input[type="text"]:focus, select:focus, textarea:focus {
            outline: none;
            border-color: #8b7355;
        }
        
        textarea {
            resize: vertical;
            min-height: 80px;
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
        
        .btn {
            display: inline-block;
            padding: 12px 25px;
            border-radius: 8px;
            text-decoration: none;
            margin-right: 10px;
            cursor: pointer;
            border: none;
            font-size: 16px;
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
        
        .actions {
            margin-top: 30px;
            text-align: center;
        }
        
        .create-album-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            border: 1px solid #e9ecef;
        }
        
        .create-album-section h3 {
            color: #8b7355;
            margin-bottom: 15px;
            font-size: 16px;
        }
        
        .create-album-form {
            display: none;
            margin-top: 15px;
        }
        
        .create-album-form.show {
            display: block;
        }
        
        .toggle-album-btn {
            background: #28a745;
            color: #fff;
            padding: 8px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
        }
        
        .toggle-album-btn:hover {
            background: #218838;
        }
        
        .toggle-album-btn.cancel {
            background: #6c757d;
        }
        
        .toggle-album-btn.cancel:hover {
            background: #5a6268;
        }
        
        .required-note {
            color: #dc3545;
            font-size: 12px;
            font-weight: normal;
        }
        
        .error-message {
            color: #dc3545;
            font-size: 14px;
            margin-top: 5px;
        }
        
        .error {
            color: #dc3545;
            margin-bottom: 20px;
            padding: 10px;
            background: rgba(220, 53, 69, 0.1);
            border-radius: 5px;
            text-align: center;
        }
        
        .file-info {
            background: #e9ecef;
            padding: 10px;
            border-radius: 5px;
            margin-top: 10px;
            font-size: 14px;
            color: #666;
        }
        
        .upload-area {
            border: 2px dashed #8b7355;
            border-radius: 8px;
            padding: 40px;
            text-align: center;
            background: #f8f9fa;
            transition: background 0.3s ease;
        }
        
        .upload-area:hover {
            background: #e9ecef;
        }
        
        .upload-area i {
            font-size: 48px;
            color: #8b7355;
            margin-bottom: 15px;
        }
        
        .upload-area p {
            color: #666;
            margin-bottom: 10px;
        }
        
        .supported-formats {
            font-size: 12px;
            color: #999;
        }
        
        .album-info {
            background: #f8f9fa;
            padding: 15px;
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
        
        .upload-method-toggle {
            display: flex;
            gap: 10px;
            margin-bottom: 15px;
        }
        
        .method-btn {
            flex: 1;
            padding: 12px 20px;
            border: 2px solid #ddd;
            background: #fff;
            color: #666;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        
        .method-btn:hover {
            border-color: #8b7355;
            color: #8b7355;
        }
        
        .method-btn.active {
            background: #8b7355;
            color: #fff;
            border-color: #8b7355;
        }
        
        .url-info {
            background: #e9ecef;
            padding: 10px;
            border-radius: 5px;
            margin-top: 10px;
            font-size: 14px;
            color: #666;
        }
        
        /* Style for optgroups in select dropdown */
        optgroup {
            font-weight: bold;
            color: #8b7355;
            background-color: #f8f9fa;
            padding: 5px;
        }
        
        optgroup option {
            font-weight: normal;
            color: #333;
            padding-left: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1><i class="fas fa-plus"></i> Add New Photo</h1>
        
        <c:if test="${not empty error}">
            <div class="error">${error}</div>
        </c:if>
        
        <c:if test="${not empty warning}">
            <div class="warning" style="background: #fff3cd; color: #856404; padding: 15px; border: 1px solid #ffeaa7; border-radius: 5px; margin-bottom: 20px;">
                <i class="fas fa-exclamation-triangle"></i> ${warning}
            </div>
        </c:if>
        
        <!-- Create New Album Section -->
        <div class="create-album-section">
            <h3><i class="fas fa-plus"></i> Don't see the right album?</h3>
            <p>Create a new album for this photo</p>
            <button type="button" class="toggle-album-btn" onclick="toggleAlbumForm()">
                <i class="fas fa-plus"></i> Create New Album
            </button>
            
            <div class="create-album-form" id="albumForm">
                <div class="form-group">
                    <label for="newAlbumTitle">Album Title *</label>
                    <input type="text" id="newAlbumTitle" name="newAlbumTitle" placeholder="e.g., Wedding Ceremony Photos" />
                </div>
                <div class="form-group">
                    <label for="newAlbumDescription">Album Description</label>
                    <textarea id="newAlbumDescription" name="newAlbumDescription" placeholder="Describe the photos in this album..."></textarea>
                </div>
                <div style="margin-top: 15px;">
                    <button type="button" class="btn primary" onclick="createAlbum()">
                        <i class="fas fa-plus"></i> Create Album
                    </button>
                    <button type="button" class="toggle-album-btn cancel" onclick="toggleAlbumForm()">
                        <i class="fas fa-times"></i> Cancel
                    </button>
                </div>
            </div>
        </div>

        <form action="<c:url value='/admin/photos/add'/>" method="post" enctype="multipart/form-data" id="photoForm">
            <div class="form-group">
                <label for="albumId">Select Album * <span class="required-note">(Required - Every photo must be assigned to an album)</span></label>
                <c:choose>
                    <c:when test="${hasAlbums}">
                        <select id="albumId" name="albumId" required onchange="validateAlbumSelection()">
                            <option value="">Choose an album...</option>
                            <c:forEach var="booking" items="${bookings}">
                                <c:set var="bookingAlbums" value="${albumsByBooking[booking.id]}" />
                                <c:if test="${not empty bookingAlbums}">
                                    <optgroup label="📅 ${booking.event.name} - ${booking.client.name} (${booking.event.eventDate})">
                                        <c:forEach var="album" items="${bookingAlbums}">
                                            <option value="${album.id}">📸 ${album.title}</option>
                                        </c:forEach>
                                    </optgroup>
                                </c:if>
                            </c:forEach>
                            <!-- General albums (without booking) -->
                            <c:forEach var="album" items="${albums}">
                                <c:if test="${album.booking == null}">
                                    <optgroup label="📁 General Albums">
                                        <option value="${album.id}">📸 ${album.title}</option>
                                    </optgroup>
                                </c:if>
                            </c:forEach>
                        </select>
                    </c:when>
                    <c:otherwise>
                        <div style="background: #f8f9fa; padding: 15px; border: 1px solid #dee2e6; border-radius: 5px; color: #6c757d;">
                            <i class="fas fa-info-circle"></i> No albums available. Please create an album first using the form above.
                        </div>
                        <select id="albumId" name="albumId" required onchange="validateAlbumSelection()" disabled>
                            <option value="">No albums available</option>
                        </select>
                    </c:otherwise>
                </c:choose>
                <div id="albumError" class="error-message" style="display: none; color: #dc3545; font-size: 14px; margin-top: 5px;">
                    Please select an album. Every photo must be assigned to an album.
                </div>
            </div>
            
            <div class="form-group">
                <label>Upload Method *</label>
                <div class="upload-method-toggle">
                    <button type="button" class="method-btn active" id="fileMethodBtn" onclick="switchUploadMethod('file')">
                        <i class="fas fa-upload"></i> Upload File
                    </button>
                    <button type="button" class="method-btn" id="urlMethodBtn" onclick="switchUploadMethod('url')">
                        <i class="fas fa-link"></i> Upload from URL
                    </button>
                </div>
            </div>
            
            <!-- File Upload Section -->
            <div class="form-group" id="fileUploadSection">
                <label for="file">Select Photo *</label>
                <div class="upload-area">
                    <i class="fas fa-cloud-upload-alt"></i>
                    <p>Click to select a photo or drag and drop</p>
                    <input type="file" id="file" name="file" accept="image/*" />
                    <div class="supported-formats">Supported formats: JPG, JPEG, PNG, GIF, BMP, WEBP</div>
                </div>
                <div class="file-info" id="file-info" style="display: none;">
                    <i class="fas fa-file-image"></i> <span id="file-name"></span>
                </div>
            </div>
            
            <!-- URL Upload Section -->
            <div class="form-group" id="urlUploadSection" style="display: none;">
                <label for="photoUrl">Photo URL *</label>
                <input type="url" id="photoUrl" name="photoUrl" placeholder="https://example.com/image.jpg" />
                <div class="url-info" id="url-info" style="display: none;">
                    <i class="fas fa-link"></i> <span id="url-preview"></span>
                </div>
                <small style="color: #666;">Enter a direct link to an image file</small>
            </div>
            
            <div class="form-group">
                <label for="tags">Tags (Optional)</label>
                <input type="text" id="tags" name="tags" placeholder="e.g., ceremony, reception, group photos" />
                <small style="color: #666;">Separate multiple tags with commas</small>
            </div>
            
            <div class="form-group">
                <div class="checkbox-group">
                    <input type="checkbox" id="watermark" name="watermark" value="true" />
                    <label for="watermark">Add watermark to this photo</label>
                </div>
            </div>
            
            <div class="actions">
                <button type="submit" class="btn primary">
                    <i class="fas fa-upload"></i> Add Photo
                </button>
                <a href="<c:url value='/admin/photos'/>" class="btn secondary">
                    <i class="fas fa-times"></i> Cancel
                </a>
            </div>
        </form>
    </div>
    
    <script>
        // File input change handler
        document.getElementById('file').addEventListener('change', function(e) {
            const file = e.target.files[0];
            const fileInfo = document.getElementById('file-info');
            const fileName = document.getElementById('file-name');
            
            if (file) {
                fileName.textContent = file.name + ' (' + (file.size / 1024 / 1024).toFixed(2) + ' MB)';
                fileInfo.style.display = 'block';
            } else {
                fileInfo.style.display = 'none';
            }
        });
        
        // Drag and drop functionality
        const uploadArea = document.querySelector('.upload-area');
        const fileInput = document.getElementById('file');
        
        uploadArea.addEventListener('dragover', function(e) {
            e.preventDefault();
            uploadArea.style.background = '#e9ecef';
        });
        
        uploadArea.addEventListener('dragleave', function(e) {
            e.preventDefault();
            uploadArea.style.background = '#f8f9fa';
        });
        
        uploadArea.addEventListener('drop', function(e) {
            e.preventDefault();
            uploadArea.style.background = '#f8f9fa';
            
            const files = e.dataTransfer.files;
            if (files.length > 0) {
                fileInput.files = files;
                fileInput.dispatchEvent(new Event('change'));
            }
        });
        
        // Click to select file
        uploadArea.addEventListener('click', function() {
            fileInput.click();
        });
        
        // Toggle album creation form
        function toggleAlbumForm() {
            const form = document.getElementById('albumForm');
            const button = document.querySelector('.toggle-album-btn');
            
            if (form.classList.contains('show')) {
                form.classList.remove('show');
                button.innerHTML = '<i class="fas fa-plus"></i> Create New Album';
            } else {
                form.classList.add('show');
                button.innerHTML = '<i class="fas fa-times"></i> Cancel';
            }
        }
        
        // Validate album selection
        function validateAlbumSelection() {
            const albumSelect = document.getElementById('albumId');
            const errorDiv = document.getElementById('albumError');
            
            if (albumSelect.value === '') {
                errorDiv.style.display = 'block';
                return false;
            } else {
                errorDiv.style.display = 'none';
                return true;
            }
        }
        
        // Handle album creation
        function createAlbum() {
            const title = document.getElementById('newAlbumTitle').value;
            const description = document.getElementById('newAlbumDescription').value;
            
            if (!title) {
                alert('Please fill in the album title');
                return;
            }
            
            // Create album via AJAX
            const formData = new FormData();
            formData.append('title', title);
            formData.append('description', description);
            
            fetch('<c:url value="/admin/photos/albums/create"/>', {
                method: 'POST',
                body: formData
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    // Add new album to dropdown
                    const select = document.getElementById('albumId');
                    const option = document.createElement('option');
                    option.value = data.albumId;
                    option.textContent = `${title} - ${data.eventName} (${data.eventDate})`;
                    option.selected = true;
                    select.appendChild(option);
                    
                    // Hide form and reset
                    toggleAlbumForm();
                    document.getElementById('newAlbumTitle').value = '';
                    document.getElementById('newAlbumDescription').value = '';
                    
                    // Clear any album validation errors
                    document.getElementById('albumError').style.display = 'none';
                    
                    alert('Album created successfully!');
                } else {
                    alert('Error creating album: ' + data.message);
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('Error creating album');
            });
        }
        
        // Switch upload method
        function switchUploadMethod(method) {
            const fileSection = document.getElementById('fileUploadSection');
            const urlSection = document.getElementById('urlUploadSection');
            const fileBtn = document.getElementById('fileMethodBtn');
            const urlBtn = document.getElementById('urlMethodBtn');
            const fileInput = document.getElementById('file');
            const urlInput = document.getElementById('photoUrl');
            
            if (method === 'file') {
                fileSection.style.display = 'block';
                urlSection.style.display = 'none';
                fileBtn.classList.add('active');
                urlBtn.classList.remove('active');
                fileInput.required = true;
                urlInput.required = false;
                urlInput.value = '';
                document.getElementById('url-info').style.display = 'none';
            } else {
                fileSection.style.display = 'none';
                urlSection.style.display = 'block';
                urlBtn.classList.add('active');
                fileBtn.classList.remove('active');
                urlInput.required = true;
                fileInput.required = false;
                fileInput.value = '';
                document.getElementById('file-info').style.display = 'none';
            }
        }
        
        // URL validation and preview
        document.getElementById('photoUrl').addEventListener('input', function(e) {
            const url = e.target.value;
            const urlInfo = document.getElementById('url-info');
            const urlPreview = document.getElementById('url-preview');
            
            if (url && isValidImageUrl(url)) {
                urlPreview.textContent = url;
                urlInfo.style.display = 'block';
            } else {
                urlInfo.style.display = 'none';
            }
        });
        
        // Validate image URL
        function isValidImageUrl(url) {
            try {
                const urlObj = new URL(url);
                const pathname = urlObj.pathname.toLowerCase();
                const hostname = urlObj.hostname.toLowerCase();
                
                // Check for common image hosting services that don't use file extensions
                const imageHostingServices = [
                    'via.placeholder.com',
                    'placeholder.com',
                    'picsum.photos',
                    'unsplash.com',
                    'images.unsplash.com',
                    'source.unsplash.com',
                    'pixabay.com',
                    'imgur.com',
                    'i.imgur.com',
                    'flickr.com',
                    'staticflickr.com',
                    'googleusercontent.com',
                    'drive.google.com',
                    'openlibrary.org',
                    'covers.openlibrary.org'
                ];
                
                // Check if it's a known image hosting service
                if (imageHostingServices.some(service => hostname.includes(service))) {
                    return true;
                }
                
                // Check for file extensions
                const imageExtensions = ['.jpg', '.jpeg', '.png', '.gif', '.bmp', '.webp'];
                return imageExtensions.some(ext => pathname.endsWith(ext));
            } catch {
                return false;
            }
        }
        
        // Form submission validation
        document.getElementById('photoForm').addEventListener('submit', function(e) {
            const albumSelect = document.getElementById('albumId');
            const fileInput = document.getElementById('file');
            const urlInput = document.getElementById('photoUrl');
            const isFileMethod = document.getElementById('fileMethodBtn').classList.contains('active');
            
            // Check if albums exist
            if (albumSelect.disabled) {
                e.preventDefault();
                alert('No albums available. Please create an album first before uploading photos.');
                return false;
            }
            
            if (!validateAlbumSelection()) {
                e.preventDefault();
                alert('Please select an album. Every photo must be assigned to an album.');
                return false;
            }
            
            // Validate upload method
            if (isFileMethod) {
                if (!fileInput.files || fileInput.files.length === 0) {
                    e.preventDefault();
                    alert('Please select a file to upload.');
                    return false;
                }
            } else {
                if (!urlInput.value || !isValidImageUrl(urlInput.value)) {
                    e.preventDefault();
                    alert('Please enter a valid image URL.');
                    return false;
                }
            }
        });
    </script>
</body>
</html>
