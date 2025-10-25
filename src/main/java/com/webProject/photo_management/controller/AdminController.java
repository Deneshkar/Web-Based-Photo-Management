package com.webProject.photo_management.controller;

import com.webProject.photo_management.model.Feedback;
import com.webProject.photo_management.model.Role;
import com.webProject.photo_management.model.User;
import com.webProject.photo_management.model.UserStatus;
import com.webProject.photo_management.service.FeedbackService;
import com.webProject.photo_management.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminController {

	private final UserService userService;
	private final FeedbackService feedbackService;

	public AdminController(UserService userService, FeedbackService feedbackService) {
		this.userService = userService;
		this.feedbackService = feedbackService;
	}

	@GetMapping("/login")
	public String adminLoginPage() {
		return "admin/login";
	}

	@PostMapping("/login")
	public String adminLogin(@RequestParam String username,
			@RequestParam String password,
			HttpSession session,
			Model model) {
		// Hardcoded admin credentials
		if ("admin".equals(username) && "admin123".equals(password)) {
			// Create or get admin user
			User adminUser = userService.findByEmail("admin@emotions.com")
				.orElseGet(() -> {
					try {
						return userService.registerUser("Admin", "admin@emotions.com", "admin123", Role.ADMIN);
					} catch (Exception e) {
						// If user exists, just return it
						return userService.findByEmail("admin@emotions.com").orElse(null);
					}
				});
			
			if (adminUser != null) {
				session.setAttribute("AUTH_USER", adminUser);
				return "redirect:/admin/dashboard";
			}
		}
		
		model.addAttribute("error", "Invalid admin credentials");
		return "admin/login";
	}

	@GetMapping("/dashboard")
	public String adminDashboard(HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null || user.getRole() != Role.ADMIN) {
			return "redirect:/admin/login";
		}
		model.addAttribute("user", user);
		return "admin/dashboard";
	}

	@GetMapping("/logout")
	public String adminLogout(HttpSession session) {
		session.invalidate();
		return "redirect:/";
	}

	/**
	 * Show all feedback for admin management
	 */
	@GetMapping("/feedback")
	public String adminFeedbackManagement(HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null || user.getRole() != Role.ADMIN) {
			return "redirect:/admin/login";
		}

		List<Feedback> allFeedback = feedbackService.getAllFeedback();
		model.addAttribute("user", user);
		model.addAttribute("feedbacks", allFeedback);
		
		return "admin/feedback-management";
	}

	/**
	 * Delete feedback (admin only)
	 */
	@PostMapping("/feedback/delete/{id}")
	public String adminDeleteFeedback(@PathVariable Long id,
	                                HttpSession session,
	                                RedirectAttributes redirectAttributes) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null || user.getRole() != Role.ADMIN) {
			return "redirect:/admin/login";
		}

		try {
			// Admin can delete any feedback without ownership check
			feedbackService.deleteFeedback(id, null);
			redirectAttributes.addFlashAttribute("success", "Feedback deleted successfully!");
		} catch (Exception e) {
			redirectAttributes.addFlashAttribute("error", "Error deleting feedback: " + e.getMessage());
		}

		return "redirect:/admin/feedback";
	}
}
