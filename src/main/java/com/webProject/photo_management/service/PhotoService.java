package com.webProject.photo_management.service;

import com.webProject.photo_management.model.Photo;
import com.webProject.photo_management.model.PhotoAlbum;
import com.webProject.photo_management.repository.PhotoRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.net.URL;
import java.net.URLConnection;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Service
public class PhotoService {

	private final PhotoRepository photoRepository;
	private final PhotoAlbumService photoAlbumService;
	
	// File upload directory
	private static final String UPLOAD_DIR = "uploads/photos/";

	public PhotoService(PhotoRepository photoRepository, PhotoAlbumService photoAlbumService) {
		this.photoRepository = photoRepository;
		this.photoAlbumService = photoAlbumService;
	}

	@Transactional
	public Photo uploadPhoto(Long albumId, MultipartFile file, String tags, Boolean watermark) throws IOException {
		// Validate album exists
		PhotoAlbum album = photoAlbumService.getAlbumById(albumId)
			.orElseThrow(() -> new IllegalArgumentException("Album not found. Every photo must be assigned to an album."));
		
		// Validate file
		if (file.isEmpty()) {
			throw new IllegalArgumentException("File is empty");
		}
		
		// Create upload directory if it doesn't exist
		Path uploadPath = Paths.get(UPLOAD_DIR);
		if (!Files.exists(uploadPath)) {
			Files.createDirectories(uploadPath);
		}
		
		// Generate unique filename
		String originalFilename = file.getOriginalFilename();
		String fileExtension = getFileExtension(originalFilename);
		String uniqueFilename = UUID.randomUUID().toString() + "." + fileExtension;
		
		// Save file
		Path filePath = uploadPath.resolve(uniqueFilename);
		Files.copy(file.getInputStream(), filePath);
		
		// Create photo record - album is mandatory
		Photo photo = new Photo(album, UPLOAD_DIR + uniqueFilename, tags, watermark);
		photo.setUploadedDate(LocalDateTime.now());
		
		// Ensure album relationship is set
		if (photo.getAlbum() == null) {
			throw new IllegalArgumentException("Photo must be assigned to an album. Album relationship is required.");
		}
		
		return photoRepository.save(photo);
	}

	public List<Photo> getPhotosByAlbum(Long albumId) {
		return photoRepository.findByAlbumIdOrderByUploadedDateDesc(albumId);
	}

	public List<Photo> getPhotosByClient(Long clientId) {
		return photoRepository.findByClientIdOrderByUploadedDateDesc(clientId);
	}

	public List<Photo> getPhotosByPhotographer(Long photographerId) {
		return photoRepository.findByPhotographerIdOrderByUploadedDateDesc(photographerId);
	}

	/**
	 * Get featured photos for homepage display
	 * Returns recent photos with watermark (high quality) for showcase
	 */
	public List<Photo> getFeaturedPhotos() {
		System.out.println("PhotoService: Getting featured photos for homepage");
		List<Photo> featuredPhotos = photoRepository.findFeaturedPhotos();
		System.out.println("PhotoService: Found " + featuredPhotos.size() + " featured photos");
		return featuredPhotos;
	}
	
	/**
	 * Update photo information (tags, watermark status)
	 */
	@Transactional
	public Photo updatePhoto(Long photoId, String tags, Boolean watermark) {
		System.out.println("PhotoService: Updating photo ID: " + photoId);
		
		Photo photo = photoRepository.findById(photoId)
			.orElseThrow(() -> new IllegalArgumentException("Photo not found"));
		
		photo.setTags(tags);
		photo.setWatermark(watermark);
		
		Photo updatedPhoto = photoRepository.save(photo);
		System.out.println("PhotoService: Photo updated successfully");
		
		return updatedPhoto;
	}
	
	/**
	 * Delete photo from database and file system
	 */
	@Transactional
	public void deletePhoto(Long photoId) {
		System.out.println("PhotoService: Deleting photo ID: " + photoId);
		
		Photo photo = photoRepository.findById(photoId)
			.orElseThrow(() -> new IllegalArgumentException("Photo not found"));
		
		// Delete file from file system
		try {
			Path filePath = Paths.get(photo.getFilePath());
			if (Files.exists(filePath)) {
				Files.delete(filePath);
				System.out.println("PhotoService: File deleted from filesystem: " + photo.getFilePath());
			}
		} catch (IOException e) {
			System.err.println("PhotoService: Failed to delete file: " + e.getMessage());
			// Continue with database deletion even if file deletion fails
		}
		
		// Delete from database
		photoRepository.delete(photo);
		System.out.println("PhotoService: Photo deleted from database");
	}
	
	/**
	 * Get photo by ID
	 */
	public Optional<Photo> getPhotoById(Long photoId) {
		return photoRepository.findById(photoId);
	}
	
	@Transactional
	public Photo updatePhotoAlbum(Long id, Long albumId) {
		Photo photo = photoRepository.findById(id)
			.orElseThrow(() -> new IllegalArgumentException("Photo not found"));
		
		PhotoAlbum album = photoAlbumService.getAlbumById(albumId)
			.orElseThrow(() -> new IllegalArgumentException("Album not found"));
		
		photo.setAlbum(album);
		
		return photoRepository.save(photo);
	}

	public List<Photo> searchPhotosByTags(String tag) {
		return photoRepository.findByTagsContaining(tag);
	}

	public List<Photo> getPhotosByWatermark(Boolean watermark) {
		return photoRepository.findByWatermark(watermark);
	}

	public Long getPhotoCountByAlbum(Long albumId) {
		return photoRepository.countByAlbumId(albumId);
	}

	public List<Photo> getAllPhotos() {
		return photoRepository.findAll();
	}

	private String getFileExtension(String filename) {
		if (filename != null && filename.contains(".")) {
			return filename.substring(filename.lastIndexOf(".") + 1).toLowerCase();
		}
		return "";
	}

	public boolean isValidImageFile(MultipartFile file) {
		String contentType = file.getContentType();
		return contentType != null && contentType.startsWith("image/");
	}

	@Transactional
	public Photo uploadPhotoFromUrl(Long albumId, String photoUrl, String tags, Boolean watermark) throws IOException {
		// Validate album exists
		PhotoAlbum album = photoAlbumService.getAlbumById(albumId)
			.orElseThrow(() -> new IllegalArgumentException("Album not found. Every photo must be assigned to an album."));
		
		// Validate URL
		if (photoUrl == null || photoUrl.trim().isEmpty()) {
			throw new IllegalArgumentException("Photo URL is required");
		}
		
		if (!isValidImageUrl(photoUrl)) {
			throw new IllegalArgumentException("Invalid image URL format");
		}
		
		// Create upload directory if it doesn't exist
		Path uploadPath = Paths.get(UPLOAD_DIR);
		if (!Files.exists(uploadPath)) {
			Files.createDirectories(uploadPath);
		}
		
		// Download image from URL
		URL url = URI.create(photoUrl).toURL();
		URLConnection connection = url.openConnection();
		connection.setConnectTimeout(10000); // 10 seconds timeout
		connection.setReadTimeout(30000); // 30 seconds timeout
		
		// Validate content type - be more lenient for known image hosting services
		String contentType = connection.getContentType();
		String hostname = url.getHost().toLowerCase();
		
		// Check if it's a known trusted image hosting service
		String[] trustedImageServices = {
			"openlibrary.org", "covers.openlibrary.org", "via.placeholder.com", 
			"placeholder.com", "picsum.photos", "unsplash.com", "imgur.com"
		};
		
		boolean isTrustedService = false;
		for (String service : trustedImageServices) {
			if (hostname.contains(service)) {
				isTrustedService = true;
				break;
			}
		}
		
		// For trusted services, skip content type validation
		// For other URLs, validate content type
		if (!isTrustedService && (contentType == null || !contentType.startsWith("image/"))) {
			throw new IllegalArgumentException("URL does not point to a valid image file");
		}
		
		// Get file extension from URL or content type
		String fileExtension = getFileExtensionFromUrl(photoUrl, contentType);
		String uniqueFilename = UUID.randomUUID().toString() + "." + fileExtension;
		
		// Download and save file
		Path filePath = uploadPath.resolve(uniqueFilename);
		try (InputStream inputStream = connection.getInputStream()) {
			Files.copy(inputStream, filePath);
		}
		
		// Create photo record
		Photo photo = new Photo(album, UPLOAD_DIR + uniqueFilename, tags, watermark);
		photo.setUploadedDate(LocalDateTime.now());
		
		// Ensure album relationship is set
		if (photo.getAlbum() == null) {
			throw new IllegalArgumentException("Photo must be assigned to an album. Album relationship is required.");
		}
		
		return photoRepository.save(photo);
	}
	
	public boolean isValidImageUrl(String url) {
		try {
			URL urlObj = URI.create(url).toURL();
			String pathname = urlObj.getPath().toLowerCase();
			String hostname = urlObj.getHost().toLowerCase();
			
			// Check for common image hosting services that don't use file extensions
			String[] imageHostingServices = {
				"via.placeholder.com",
				"placeholder.com", 
				"picsum.photos",
				"unsplash.com",
				"images.unsplash.com",
				"source.unsplash.com",
				"pixabay.com",
				"imgur.com",
				"i.imgur.com",
				"flickr.com",
				"staticflickr.com",
				"googleusercontent.com",
				"drive.google.com",
				"openlibrary.org",
				"covers.openlibrary.org"
			};
			
			// Check if it's a known image hosting service
			for (String service : imageHostingServices) {
				if (hostname.contains(service)) {
					return true;
				}
			}
			
			// Check for file extensions
			String[] imageExtensions = {".jpg", ".jpeg", ".png", ".gif", ".bmp", ".webp"};
			for (String ext : imageExtensions) {
				if (pathname.endsWith(ext)) {
					return true;
				}
			}
			return false;
		} catch (Exception e) {
			return false;
		}
	}
	
	private String getFileExtensionFromUrl(String url, String contentType) {
		try {
			URL urlObj = URI.create(url).toURL();
			String pathname = urlObj.getPath().toLowerCase();
			String hostname = urlObj.getHost().toLowerCase();
			
			// Try to get extension from URL path
			if (pathname.contains(".")) {
				String ext = pathname.substring(pathname.lastIndexOf(".") + 1);
				if (isValidImageExtension(ext)) {
					return ext;
				}
			}
			
			// Check for known image hosting services and set appropriate extension
			if (hostname.contains("via.placeholder.com") || hostname.contains("placeholder.com")) {
				return "png"; // placeholder.com typically serves PNG
			}
			if (hostname.contains("picsum.photos")) {
				return "jpg"; // picsum.photos typically serves JPG
			}
			if (hostname.contains("unsplash.com")) {
				return "jpg"; // Unsplash typically serves JPG
			}
			if (hostname.contains("imgur.com")) {
				return "jpg"; // Imgur typically serves JPG
			}
			if (hostname.contains("openlibrary.org") || hostname.contains("covers.openlibrary.org")) {
				return "jpg"; // Open Library covers are typically JPG
			}
			
			// Fallback to content type
			if (contentType != null) {
				if (contentType.contains("jpeg")) return "jpg";
				if (contentType.contains("png")) return "png";
				if (contentType.contains("gif")) return "gif";
				if (contentType.contains("bmp")) return "bmp";
				if (contentType.contains("webp")) return "webp";
			}
			
			// Default to jpg
			return "jpg";
		} catch (Exception e) {
			return "jpg";
		}
	}
	
	private boolean isValidImageExtension(String ext) {
		String[] validExtensions = {"jpg", "jpeg", "png", "gif", "bmp", "webp"};
		for (String validExt : validExtensions) {
			if (validExt.equals(ext)) {
				return true;
			}
		}
		return false;
	}
}