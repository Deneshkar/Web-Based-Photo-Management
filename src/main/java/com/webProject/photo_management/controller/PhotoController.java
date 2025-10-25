package com.webProject.photo_management.controller;

import com.webProject.photo_management.model.Booking;
import com.webProject.photo_management.model.Photo;
import com.webProject.photo_management.model.PhotoAlbum;
import com.webProject.photo_management.model.Role;
import com.webProject.photo_management.model.User;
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
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.List;

@Controller
@RequestMapping("/photos")
public class PhotoController {

	private final PhotoService photoService;
	private final PhotoAlbumService photoAlbumService;

	public PhotoController(PhotoService photoService, PhotoAlbumService photoAlbumService) {
		this.photoService = photoService;
		this.photoAlbumService = photoAlbumService;
	}

	@GetMapping
	public String listAllPhotos(HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		List<Photo> photos;
		List<PhotoAlbum> albums;
		
		if (user.getRole() == Role.ADMIN) {
			photos = photoService.getAllPhotos();
			albums = photoAlbumService.getAllAlbums();
		} else if (user.getRole() == Role.PHOTOGRAPHER) {
			photos = photoService.getPhotosByPhotographer(user.getId());
			albums = photoAlbumService.getAlbumsByPhotographer(user.getId());
		} else {
			photos = photoService.getPhotosByClient(user.getId());
			albums = photoAlbumService.getAlbumsByClient(user.getId());
		}
		
		System.out.println("👤 User " + user.getName() + " (" + user.getRole() + ") viewing photos: " + photos.size() + " photos, " + albums.size() + " albums");

		model.addAttribute("photos", photos);
		model.addAttribute("albums", albums);
		model.addAttribute("user", user);
		return "photo/photo-gallery";
	}

	@GetMapping("/album/{albumId}")
	public String listPhotosByAlbum(@PathVariable Long albumId, HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		PhotoAlbum album = photoAlbumService.getAlbumById(albumId)
			.orElseThrow(() -> new IllegalArgumentException("Album not found"));

		Booking booking = album.getBooking();

		// Check if user has access to this album
		boolean hasAccess = user.getRole() == Role.ADMIN ||
			(user.getRole() == Role.CLIENT && booking.getClient().getId().equals(user.getId())) ||
			(user.getRole() == Role.PHOTOGRAPHER && booking.getPhotographer() != null && 
			 booking.getPhotographer().getId().equals(user.getId()));

		if (!hasAccess) {
			return "redirect:/albums/booking/" + booking.getId();
		}

		List<Photo> photos = photoService.getPhotosByAlbum(albumId);
		model.addAttribute("photos", photos);
		model.addAttribute("album", album);
		model.addAttribute("booking", booking);
		model.addAttribute("user", user);
		return "photo/album-details";
	}

	@GetMapping("/upload/{albumId}")
	public String uploadPhotoForm(@PathVariable Long albumId, HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		PhotoAlbum album = photoAlbumService.getAlbumById(albumId)
			.orElseThrow(() -> new IllegalArgumentException("Album not found"));

		Booking booking = album.getBooking();

		// Only photographers and admins can upload photos
		if (user.getRole() != Role.PHOTOGRAPHER && user.getRole() != Role.ADMIN) {
			return "redirect:/albums/" + albumId;
		}

		// Check if photographer is assigned to this booking
		if (user.getRole() == Role.PHOTOGRAPHER && 
			(booking.getPhotographer() == null || !booking.getPhotographer().getId().equals(user.getId()))) {
			return "redirect:/albums/" + albumId;
		}

		model.addAttribute("album", album);
		model.addAttribute("booking", booking);
		model.addAttribute("user", user);
		return "photo/photo-upload";
	}

	@PostMapping("/upload/{albumId}")
	public String uploadPhoto(@PathVariable Long albumId,
			@RequestParam("file") MultipartFile file,
			@RequestParam(required = false) String tags,
			@RequestParam(defaultValue = "false") Boolean watermark,
			HttpSession session,
			Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		PhotoAlbum album = photoAlbumService.getAlbumById(albumId)
			.orElseThrow(() -> new IllegalArgumentException("Album not found"));

		Booking booking = album.getBooking();

		// Only photographers and admins can upload photos
		if (user.getRole() != Role.PHOTOGRAPHER && user.getRole() != Role.ADMIN) {
			return "redirect:/albums/" + albumId;
		}

		// Check if photographer is assigned to this booking
		if (user.getRole() == Role.PHOTOGRAPHER && 
			(booking.getPhotographer() == null || !booking.getPhotographer().getId().equals(user.getId()))) {
			return "redirect:/albums/" + albumId;
		}

		try {
			// Validate file
			if (file.isEmpty()) {
				model.addAttribute("error", "Please select a file to upload");
				model.addAttribute("album", album);
				model.addAttribute("booking", booking);
				model.addAttribute("user", user);
				return "photo/photo-upload";
			}

			if (!photoService.isValidImageFile(file)) {
				model.addAttribute("error", "Please upload a valid image file");
				model.addAttribute("album", album);
				model.addAttribute("booking", booking);
				model.addAttribute("user", user);
				return "photo/photo-upload";
			}

			photoService.uploadPhoto(albumId, file, tags, watermark);
			return "redirect:/albums/" + albumId;
		} catch (IOException e) {
			model.addAttribute("error", "Failed to upload file: " + e.getMessage());
			model.addAttribute("album", album);
			model.addAttribute("booking", booking);
			model.addAttribute("user", user);
			return "photo/photo-upload";
		} catch (Exception e) {
			model.addAttribute("error", e.getMessage());
			model.addAttribute("album", album);
			model.addAttribute("booking", booking);
			model.addAttribute("user", user);
			return "photo/photo-upload";
		}
	}

	@GetMapping("/{id}")
	public String viewPhoto(@PathVariable Long id, HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		Photo photo = photoService.getPhotoById(id)
			.orElseThrow(() -> new IllegalArgumentException("Photo not found"));

		PhotoAlbum album = photo.getAlbum();
		Booking booking = album.getBooking();

		// Check if user has access to this photo
		boolean hasAccess = user.getRole() == Role.ADMIN ||
			(user.getRole() == Role.CLIENT && booking.getClient().getId().equals(user.getId())) ||
			(user.getRole() == Role.PHOTOGRAPHER && booking.getPhotographer() != null && 
			 booking.getPhotographer().getId().equals(user.getId()));

		if (!hasAccess) {
			return "redirect:/albums/" + album.getId();
		}

		model.addAttribute("photo", photo);
		model.addAttribute("album", album);
		model.addAttribute("booking", booking);
		model.addAttribute("user", user);
		return "photo/photo-details";
	}

	@PostMapping("/delete/{id}")
	public String deletePhoto(@PathVariable Long id, HttpSession session) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		Photo photo = photoService.getPhotoById(id)
			.orElseThrow(() -> new IllegalArgumentException("Photo not found"));

		PhotoAlbum album = photo.getAlbum();
		Booking booking = album.getBooking();

		// Only photographers and admins can delete photos
		if (user.getRole() != Role.PHOTOGRAPHER && user.getRole() != Role.ADMIN) {
			return "redirect:/albums/" + album.getId();
		}

		// Check if photographer is assigned to this booking
		if (user.getRole() == Role.PHOTOGRAPHER && 
			(booking.getPhotographer() == null || !booking.getPhotographer().getId().equals(user.getId()))) {
			return "redirect:/albums/" + album.getId();
		}

		try {
			photoService.deletePhoto(id);
			return "redirect:/albums/" + album.getId();
		} catch (Exception e) {
			return "redirect:/albums/" + album.getId();
		}
	}

	@PostMapping("/update/{id}")
	public String updatePhoto(@PathVariable Long id,
			@RequestParam(required = false) String tags,
			@RequestParam(defaultValue = "false") Boolean watermark,
			HttpSession session) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		Photo photo = photoService.getPhotoById(id)
			.orElseThrow(() -> new IllegalArgumentException("Photo not found"));

		PhotoAlbum album = photo.getAlbum();
		Booking booking = album.getBooking();

		// Only photographers and admins can update photos
		if (user.getRole() != Role.PHOTOGRAPHER && user.getRole() != Role.ADMIN) {
			return "redirect:/albums/" + album.getId();
		}

		// Check if photographer is assigned to this booking
		if (user.getRole() == Role.PHOTOGRAPHER && 
			(booking.getPhotographer() == null || !booking.getPhotographer().getId().equals(user.getId()))) {
			return "redirect:/albums/" + album.getId();
		}

		try {
			photoService.updatePhoto(id, tags, watermark);
			return "redirect:/albums/" + album.getId();
		} catch (Exception e) {
			return "redirect:/albums/" + album.getId();
		}
	}
}