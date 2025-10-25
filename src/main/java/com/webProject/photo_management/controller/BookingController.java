package com.webProject.photo_management.controller;

import com.webProject.photo_management.model.Booking;
import com.webProject.photo_management.model.BookingStatus;
import com.webProject.photo_management.model.Event;
import com.webProject.photo_management.model.Role;
import com.webProject.photo_management.model.User;
import com.webProject.photo_management.service.BookingService;
import com.webProject.photo_management.service.EventService;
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
@RequestMapping("/bookings")
public class BookingController {

	private final BookingService bookingService;
	private final EventService eventService;

	public BookingController(BookingService bookingService, EventService eventService) {
		this.bookingService = bookingService;
		this.eventService = eventService;
	}

	@GetMapping
	public String listBookings(HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		List<Booking> bookings;
		if (user.getRole() == Role.ADMIN) {
			bookings = bookingService.getAllBookings();
		} else if (user.getRole() == Role.PHOTOGRAPHER) {
			bookings = bookingService.getBookingsByPhotographer(user.getId());
		} else {
			bookings = bookingService.getBookingsByClient(user.getId());
		}

		model.addAttribute("bookings", bookings);
		model.addAttribute("user", user);
		return "booking/booking-list";
	}

	@GetMapping("/client/{clientId}")
	public String listBookingsByClient(@PathVariable Long clientId, HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		// Only admin can view other clients' bookings
		if (user.getRole() != Role.ADMIN) {
			return "redirect:/bookings";
		}

		List<Booking> bookings = bookingService.getBookingsByClient(clientId);
		model.addAttribute("bookings", bookings);
		model.addAttribute("user", user);
		return "booking/booking-list";
	}

	@GetMapping("/{id}")
	public String viewBooking(@PathVariable Long id, HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		Booking booking = bookingService.getBookingById(id)
			.orElseThrow(() -> new IllegalArgumentException("Booking not found"));

		// Check if user has access to this booking
		boolean hasAccess = user.getRole() == Role.ADMIN ||
			(user.getRole() == Role.CLIENT && booking.getClient().getId().equals(user.getId())) ||
			(user.getRole() == Role.PHOTOGRAPHER && booking.getPhotographer() != null && 
			 booking.getPhotographer().getId().equals(user.getId()));

		if (!hasAccess) {
			return "redirect:/bookings";
		}

		model.addAttribute("booking", booking);
		model.addAttribute("user", user);
		return "booking/booking-details";
	}

	@GetMapping("/create")
	public String createBookingForm(HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		// Only clients can create bookings
		if (user.getRole() != Role.CLIENT) {
			return "redirect:/bookings";
		}

		List<Event> events = eventService.getActiveEvents();
		List<User> photographers = bookingService.getPhotographers();

		model.addAttribute("events", events);
		model.addAttribute("photographers", photographers);
		model.addAttribute("user", user);
		return "booking/booking-form";
	}

	@PostMapping("/create")
	public String createBooking(@RequestParam Long eventId,
			@RequestParam(required = false) Long photographerId,
			HttpSession session,
			Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		// Only clients can create bookings
		if (user.getRole() != Role.CLIENT) {
			return "redirect:/bookings";
		}

		try {
			Booking booking = bookingService.createBooking(eventId, user.getId(), photographerId);
			return "redirect:/bookings/" + booking.getId();
		} catch (Exception e) {
			model.addAttribute("error", e.getMessage());
			List<Event> events = eventService.getActiveEvents();
			List<User> photographers = bookingService.getPhotographers();
			model.addAttribute("events", events);
			model.addAttribute("photographers", photographers);
			model.addAttribute("user", user);
			return "booking/booking-form";
		}
	}

	@PostMapping("/update/{id}")
	public String updateBookingStatus(@PathVariable Long id,
			@RequestParam String status,
			HttpSession session) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		// Only admin and photographer can update booking status
		if (user.getRole() != Role.ADMIN && user.getRole() != Role.PHOTOGRAPHER) {
			return "redirect:/bookings";
		}

		try {
			BookingStatus bookingStatus = BookingStatus.valueOf(status.toUpperCase());
			bookingService.updateBookingStatus(id, bookingStatus);
		} catch (Exception e) {
			// Handle error
		}

		return "redirect:/bookings/" + id;
	}

	@PostMapping("/assign/{id}")
	public String assignPhotographer(@PathVariable Long id,
			@RequestParam Long photographerId,
			HttpSession session) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";

		// Only admin can assign photographers
		if (user.getRole() != Role.ADMIN) {
			return "redirect:/bookings";
		}

		try {
			bookingService.assignPhotographer(id, photographerId);
		} catch (Exception e) {
			// Handle error
		}

		return "redirect:/bookings/" + id;
	}
}