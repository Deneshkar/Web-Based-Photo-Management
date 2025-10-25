package com.webProject.photo_management.controller;

import com.webProject.photo_management.model.Booking;
import com.webProject.photo_management.model.PhotoAlbum;
import com.webProject.photo_management.model.Role;
import com.webProject.photo_management.model.User;
import com.webProject.photo_management.service.BookingService;
import com.webProject.photo_management.service.PhotoAlbumService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
@RequestMapping("/albums")
public class PhotoAlbumController {

	private final PhotoAlbumService photoAlbumService;
	private final BookingService bookingService;

	public PhotoAlbumController(PhotoAlbumService photoAlbumService, BookingService bookingService) {
		this.photoAlbumService = photoAlbumService;
		this.bookingService = bookingService;
	}

	@GetMapping
	public String listAllAlbums(HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		List<PhotoAlbum> albums;
		if (user.getRole() == Role.ADMIN) {
			albums = photoAlbumService.getAllAlbums();
		} else if (user.getRole() == Role.PHOTOGRAPHER) {
			albums = photoAlbumService.getAlbumsByPhotographer(user.getId());
		} else {
			// Allow clients to see their own albums
			albums = photoAlbumService.getAlbumsByClient(user.getId());
		}

		model.addAttribute("albums", albums);
		model.addAttribute("user", user);
		return "photo/album-list-all";
	}

	@GetMapping("/booking/{bookingId}")
	public String listAlbumsByBooking(@PathVariable Long bookingId, HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		Booking booking = bookingService.getBookingById(bookingId)
			.orElseThrow(() -> new IllegalArgumentException("Booking not found"));

		// Check if user has access to this booking
		boolean hasAccess = user.getRole() == Role.ADMIN ||
			(user.getRole() == Role.CLIENT && booking.getClient().getId().equals(user.getId())) ||
			(user.getRole() == Role.PHOTOGRAPHER && booking.getPhotographer() != null && 
			 booking.getPhotographer().getId().equals(user.getId()));

		if (!hasAccess) {
			return "redirect:/bookings";
		}

		List<PhotoAlbum> albums = photoAlbumService.getAlbumsByBooking(bookingId);
		model.addAttribute("albums", albums);
		model.addAttribute("booking", booking);
		model.addAttribute("user", user);
		return "photo/album-list";
	}

	@GetMapping("/create/{bookingId}")
	public String createAlbumForm(@PathVariable Long bookingId, HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		Booking booking = bookingService.getBookingById(bookingId)
			.orElseThrow(() -> new IllegalArgumentException("Booking not found"));

		// Only photographers and admins can create albums
		if (user.getRole() != Role.PHOTOGRAPHER && user.getRole() != Role.ADMIN) {
			return "redirect:/albums/booking/" + bookingId;
		}

		// Check if photographer is assigned to this booking
		if (user.getRole() == Role.PHOTOGRAPHER && 
			(booking.getPhotographer() == null || !booking.getPhotographer().getId().equals(user.getId()))) {
			return "redirect:/albums/booking/" + bookingId;
		}

		model.addAttribute("booking", booking);
		model.addAttribute("user", user);
		return "photo/album-create";
	}

	@PostMapping("/create/{bookingId}")
	public String createAlbum(@PathVariable Long bookingId,
			@RequestParam String title,
			@RequestParam(required = false) String description,
			HttpSession session,
			Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		Booking booking = bookingService.getBookingById(bookingId)
			.orElseThrow(() -> new IllegalArgumentException("Booking not found"));

		// Only photographers and admins can create albums
		if (user.getRole() != Role.PHOTOGRAPHER && user.getRole() != Role.ADMIN) {
			return "redirect:/albums/booking/" + bookingId;
		}

		// Check if photographer is assigned to this booking
		if (user.getRole() == Role.PHOTOGRAPHER && 
			(booking.getPhotographer() == null || !booking.getPhotographer().getId().equals(user.getId()))) {
			return "redirect:/albums/booking/" + bookingId;
		}

		try {
			PhotoAlbum album = photoAlbumService.createAlbum(bookingId, title, description);
			return "redirect:/albums/" + album.getId();
		} catch (Exception e) {
			model.addAttribute("error", e.getMessage());
			model.addAttribute("booking", booking);
			model.addAttribute("user", user);
			return "photo/album-create";
		}
	}

	@GetMapping("/{id}")
	public String viewAlbum(@PathVariable Long id, HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		PhotoAlbum album = photoAlbumService.getAlbumById(id)
			.orElseThrow(() -> new IllegalArgumentException("Album not found"));

		Booking booking = album.getBooking();

		// Check if user has access to this album
		boolean hasAccess = user.getRole() == Role.ADMIN ||
			(user.getRole() == Role.CLIENT && booking.getClient().getId().equals(user.getId())) ||
			(user.getRole() == Role.PHOTOGRAPHER && booking.getPhotographer() != null && 
			 booking.getPhotographer().getId().equals(user.getId()));

		if (!hasAccess) {
			return "redirect:/bookings";
		}

		model.addAttribute("album", album);
		model.addAttribute("booking", booking);
		model.addAttribute("user", user);
		return "photo/album-details";
	}

	@PostMapping("/delete/{id}")
	public String deleteAlbum(@PathVariable Long id, HttpSession session) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		PhotoAlbum album = photoAlbumService.getAlbumById(id)
			.orElseThrow(() -> new IllegalArgumentException("Album not found"));

		Booking booking = album.getBooking();

		// Only photographers and admins can delete albums
		if (user.getRole() != Role.PHOTOGRAPHER && user.getRole() != Role.ADMIN) {
			return "redirect:/albums/" + id;
		}

		// Check if photographer is assigned to this booking
		if (user.getRole() == Role.PHOTOGRAPHER && 
			(booking.getPhotographer() == null || !booking.getPhotographer().getId().equals(user.getId()))) {
			return "redirect:/albums/" + id;
		}

		try {
			photoAlbumService.deleteAlbum(id);
			return "redirect:/albums/booking/" + booking.getId();
		} catch (Exception e) {
			return "redirect:/albums/" + id;
		}
	}
}
