package com.webProject.photo_management.controller;

import com.webProject.photo_management.model.Booking;
import com.webProject.photo_management.model.Photo;
import com.webProject.photo_management.model.PhotoAlbum;
import com.webProject.photo_management.model.Role;
import com.webProject.photo_management.model.User;
import com.webProject.photo_management.service.BookingService;
import com.webProject.photo_management.service.DatabaseValidationService;
import com.webProject.photo_management.service.PhotoAlbumService;
import com.webProject.photo_management.service.PhotoService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/admin/photos")
public class AdminPhotoController {

	private final PhotoService photoService;
	private final PhotoAlbumService photoAlbumService;
	private final BookingService bookingService;
	private final DatabaseValidationService databaseValidationService;

	public AdminPhotoController(PhotoService photoService, PhotoAlbumService photoAlbumService, BookingService bookingService, DatabaseValidationService databaseValidationService) {
		this.photoService = photoService;
		this.photoAlbumService = photoAlbumService;
		this.bookingService = bookingService;
		this.databaseValidationService = databaseValidationService;
	}

	@GetMapping
	public String managePhotos(HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null || user.getRole() != Role.ADMIN) {
			return "redirect:/auth/login";
		}

		List<PhotoAlbum> albums = photoAlbumService.getAllAlbums();
		List<Booking> bookings = bookingService.getAllBookings();
		
		System.out.println("📊 Admin Photo Management - Found " + albums.size() + " albums and " + bookings.size() + " bookings");

		// Create a map of booking ID to albums for easier access in JSP
		Map<Long, List<PhotoAlbum>> albumsByBooking = new HashMap<>();
		for (Booking booking : bookings) {
			List<PhotoAlbum> bookingAlbums = photoAlbumService.getAlbumsByBooking(booking.getId());
			albumsByBooking.put(booking.getId(), bookingAlbums);
			System.out.println("📁 Booking " + booking.getId() + " (" + booking.getEvent().getName() + ") has " + bookingAlbums.size() + " albums");
		}

		// Get photo counts for each album
		Map<Long, Long> photoCountsByAlbum = new HashMap<>();
		for (PhotoAlbum album : albums) {
			long photoCount = photoService.getPhotoCountByAlbum(album.getId());
			photoCountsByAlbum.put(album.getId(), photoCount);
			System.out.println("📸 Album '" + album.getTitle() + "' has " + photoCount + " photos");
		}

		model.addAttribute("albums", albums);
		model.addAttribute("bookings", bookings);
		model.addAttribute("albumsByBooking", albumsByBooking);
		model.addAttribute("photoCountsByAlbum", photoCountsByAlbum);
		model.addAttribute("user", user);
		return "admin/photo-management";
	}

	@GetMapping("/album/{albumId}")
	public String viewAlbumPhotos(@PathVariable Long albumId, HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null || user.getRole() != Role.ADMIN) {
			return "redirect:/auth/login";
		}

		PhotoAlbum album = photoAlbumService.getAlbumById(albumId)
			.orElseThrow(() -> new IllegalArgumentException("Album not found"));

		List<Photo> photos = photoService.getPhotosByAlbum(albumId);
		Booking booking = album.getBooking();

		model.addAttribute("album", album);
		model.addAttribute("photos", photos);
		model.addAttribute("booking", booking);
		model.addAttribute("user", user);
		return "admin/album-photos";
	}

	@GetMapping("/test-workflow")
	@ResponseBody
	public String testWorkflow() {
		StringBuilder result = new StringBuilder();
		result.append("🧪 Testing Complete Workflow:\n\n");
		
		// Test 1: Check bookings
		List<Booking> bookings = bookingService.getAllBookings();
		result.append("📅 Found ").append(bookings.size()).append(" bookings:\n");
		for (Booking booking : bookings) {
			result.append("  - Booking ").append(booking.getId()).append(": ").append(booking.getEvent().getName())
				  .append(" by ").append(booking.getClient().getName()).append("\n");
		}
		
		// Test 2: Check albums
		List<PhotoAlbum> albums = photoAlbumService.getAllAlbums();
		result.append("\n📁 Found ").append(albums.size()).append(" albums:\n");
		for (PhotoAlbum album : albums) {
			result.append("  - Album ").append(album.getId()).append(": ").append(album.getTitle());
			if (album.getBooking() != null) {
				result.append(" (Booking ").append(album.getBooking().getId()).append(")");
			}
			result.append("\n");
		}
		
		// Test 3: Check photos
		List<Photo> photos = photoService.getAllPhotos();
		result.append("\n📸 Found ").append(photos.size()).append(" photos:\n");
		for (Photo photo : photos) {
			result.append("  - Photo ").append(photo.getId()).append(": ").append(photo.getFileName())
				  .append(" in album ").append(photo.getAlbum().getTitle()).append("\n");
		}
		
		return result.toString();
	}

	@GetMapping("/add")
	public String addPhotoForm(HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null || user.getRole() != Role.ADMIN) {
			return "redirect:/auth/login";
		}

		// Validate albums table exists
		if (!databaseValidationService.validateAlbumsTableExists()) {
			model.addAttribute("error", "Albums table not found. Please ensure the database schema is properly initialized.");
			model.addAttribute("user", user);
			return "admin/photo-add";
		}

		List<PhotoAlbum> albums = photoAlbumService.getAllAlbums();
		List<Booking> bookings = bookingService.getAllBookings();
		
		// Create a map of booking ID to albums for easier access in JSP
		Map<Long, List<PhotoAlbum>> albumsByBooking = new HashMap<>();
		for (Booking booking : bookings) {
			List<PhotoAlbum> bookingAlbums = photoAlbumService.getAlbumsByBooking(booking.getId());
			albumsByBooking.put(booking.getId(), bookingAlbums);
		}
		
		// Check if albums exist
		boolean hasAlbums = databaseValidationService.hasAlbums();
		long albumsCount = databaseValidationService.getAlbumsCount();
		
		model.addAttribute("albums", albums);
		model.addAttribute("bookings", bookings);
		model.addAttribute("albumsByBooking", albumsByBooking);
		model.addAttribute("hasAlbums", hasAlbums);
		model.addAttribute("albumsCount", albumsCount);
		model.addAttribute("user", user);
		
		if (!hasAlbums) {
			model.addAttribute("warning", "No albums found. You must create an album before uploading photos. Every photo must be assigned to an album.");
		}
		
		return "admin/photo-add";
	}

	@PostMapping("/add")
	public String addPhoto(@RequestParam Long albumId,
			@RequestParam(value = "file", required = false) MultipartFile file,
			@RequestParam(value = "photoUrl", required = false) String photoUrl,
			@RequestParam(required = false) String tags,
			@RequestParam(defaultValue = "false") Boolean watermark,
			HttpSession session,
			Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null || user.getRole() != Role.ADMIN) {
			return "redirect:/auth/login";
		}

		try {
			// Validate album selection is mandatory
			if (albumId == null) {
				model.addAttribute("error", "Album selection is required. Every photo must be assigned to an album.");
				List<PhotoAlbum> albums = photoAlbumService.getAllAlbums();
				List<Booking> bookings = bookingService.getAllBookings();
				model.addAttribute("albums", albums);
				model.addAttribute("bookings", bookings);
				model.addAttribute("user", user);
				return "admin/photo-add";
			}

			// Validate that either file or URL is provided
			if ((file == null || file.isEmpty()) && (photoUrl == null || photoUrl.trim().isEmpty())) {
				model.addAttribute("error", "Please select a file or provide a photo URL");
				List<PhotoAlbum> albums = photoAlbumService.getAllAlbums();
				List<Booking> bookings = bookingService.getAllBookings();
				model.addAttribute("albums", albums);
				model.addAttribute("bookings", bookings);
				model.addAttribute("user", user);
				return "admin/photo-add";
			}

			// Handle file upload
			if (file != null && !file.isEmpty()) {
				if (!photoService.isValidImageFile(file)) {
					model.addAttribute("error", "Please upload a valid image file");
					List<PhotoAlbum> albums = photoAlbumService.getAllAlbums();
					List<Booking> bookings = bookingService.getAllBookings();
					model.addAttribute("albums", albums);
					model.addAttribute("bookings", bookings);
					model.addAttribute("user", user);
					return "admin/photo-add";
				}
				photoService.uploadPhoto(albumId, file, tags, watermark);
			} else {
				// Handle URL upload
				if (!photoService.isValidImageUrl(photoUrl)) {
					model.addAttribute("error", "Please provide a valid image URL");
					List<PhotoAlbum> albums = photoAlbumService.getAllAlbums();
					List<Booking> bookings = bookingService.getAllBookings();
					model.addAttribute("albums", albums);
					model.addAttribute("bookings", bookings);
					model.addAttribute("user", user);
					return "admin/photo-add";
				}
				photoService.uploadPhotoFromUrl(albumId, photoUrl, tags, watermark);
			}

			return "redirect:/admin/photos";
		} catch (IOException e) {
			model.addAttribute("error", "Failed to upload file: " + e.getMessage());
			List<PhotoAlbum> albums = photoAlbumService.getAllAlbums();
			List<Booking> bookings = bookingService.getAllBookings();
			model.addAttribute("albums", albums);
			model.addAttribute("bookings", bookings);
			model.addAttribute("user", user);
			return "admin/photo-add";
		} catch (Exception e) {
			model.addAttribute("error", e.getMessage());
			List<PhotoAlbum> albums = photoAlbumService.getAllAlbums();
			List<Booking> bookings = bookingService.getAllBookings();
			model.addAttribute("albums", albums);
			model.addAttribute("bookings", bookings);
			model.addAttribute("user", user);
			return "admin/photo-add";
		}
	}

	@GetMapping("/view/{id}")
	public String viewPhoto(@PathVariable Long id, HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null || user.getRole() != Role.ADMIN) {
			return "redirect:/auth/login";
		}

		Photo photo = photoService.getPhotoById(id)
			.orElseThrow(() -> new IllegalArgumentException("Photo not found"));

		model.addAttribute("photo", photo);
		model.addAttribute("user", user);
		return "admin/photo-details";
	}

	@PostMapping("/albums/create")
	@ResponseBody
	public Map<String, Object> createAlbum(@RequestParam String title,
			@RequestParam(required = false) String description,
			HttpSession session) {
		Map<String, Object> response = new HashMap<>();
		
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null || user.getRole() != Role.ADMIN) {
			response.put("success", false);
			response.put("message", "Unauthorized access");
			return response;
		}

		try {
			// Create album without booking requirement
			PhotoAlbum album = photoAlbumService.createStandaloneAlbum(title, description);
			
			response.put("success", true);
			response.put("albumId", album.getId());
			response.put("eventName", "General Album");
			response.put("eventDate", "N/A");
			return response;
		} catch (Exception e) {
			response.put("success", false);
			response.put("message", e.getMessage());
			return response;
		}
	}
	
	/**
	 * Delete photo endpoint
	 */
	@PostMapping("/delete/{photoId}")
	public String deletePhoto(@PathVariable Long photoId, HttpSession session, RedirectAttributes redirectAttributes) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null || user.getRole() != Role.ADMIN) {
			redirectAttributes.addFlashAttribute("error", "Unauthorized access");
			return "redirect:/admin/photos";
		}

		try {
			photoService.deletePhoto(photoId);
			redirectAttributes.addFlashAttribute("success", "Photo deleted successfully");
			System.out.println("AdminPhotoController: Photo " + photoId + " deleted by admin " + user.getName());
		} catch (Exception e) {
			redirectAttributes.addFlashAttribute("error", "Failed to delete photo: " + e.getMessage());
			System.err.println("AdminPhotoController: Failed to delete photo " + photoId + ": " + e.getMessage());
		}

		return "redirect:/admin/photos";
	}
	
	/**
	 * Show photo edit form
	 */
	@GetMapping("/edit/{photoId}")
	public String editPhotoForm(@PathVariable Long photoId, HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null || user.getRole() != Role.ADMIN) {
			return "redirect:/auth/login";
		}

		try {
			Photo photo = photoService.getPhotoById(photoId)
				.orElseThrow(() -> new IllegalArgumentException("Photo not found"));
			
			model.addAttribute("photo", photo);
			model.addAttribute("user", user);
			return "admin/photo-edit";
		} catch (Exception e) {
			model.addAttribute("error", "Photo not found: " + e.getMessage());
			return "redirect:/admin/photos";
		}
	}
	
	/**
	 * Update photo endpoint
	 */
	@PostMapping("/update/{photoId}")
	public String updatePhoto(@PathVariable Long photoId, 
							  @RequestParam("tags") String tags,
							  @RequestParam(value = "watermark", required = false) Boolean watermark,
							  HttpSession session, RedirectAttributes redirectAttributes) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null || user.getRole() != Role.ADMIN) {
			redirectAttributes.addFlashAttribute("error", "Unauthorized access");
			return "redirect:/admin/photos";
		}

		try {
			// Handle watermark checkbox (if not checked, it's null)
			if (watermark == null) {
				watermark = false;
			}
			
			Photo updatedPhoto = photoService.updatePhoto(photoId, tags, watermark);
			redirectAttributes.addFlashAttribute("success", "Photo updated successfully");
			System.out.println("AdminPhotoController: Photo " + photoId + " updated by admin " + user.getName());
			
			// Redirect back to the album view
			return "redirect:/admin/photos/album/" + updatedPhoto.getAlbum().getId();
		} catch (Exception e) {
			redirectAttributes.addFlashAttribute("error", "Failed to update photo: " + e.getMessage());
			System.err.println("AdminPhotoController: Failed to update photo " + photoId + ": " + e.getMessage());
			return "redirect:/admin/photos/edit/" + photoId;
		}
	}
}
