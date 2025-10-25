package com.webProject.photo_management.controller;

import com.webProject.photo_management.model.User;
import com.webProject.photo_management.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequestMapping("/user")
public class UserController {

	private final UserService userService;

	public UserController(UserService userService) {
		this.userService = userService;
	}

	@GetMapping("/profile")
	public String viewProfile(HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";
		model.addAttribute("user", user);
		return "user/profile";
	}

	@GetMapping("/profile/edit")
	public String editProfile(HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";
		model.addAttribute("user", user);
		return "user/profile_edit";
	}

	@PostMapping("/profile/update")
	public String updateProfile(HttpSession session,
			@RequestParam String name,
			@RequestParam String email,
			Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";
		User updated = userService.updateUser(user.getId(), name, email);
		session.setAttribute("AUTH_USER", updated);
		return "redirect:/user/profile";
	}

	@PostMapping("/profile/delete")
	public String deleteAccount(HttpSession session) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";
		userService.deleteUser(user.getId());
		session.invalidate();
		return "redirect:/";
	}
}
