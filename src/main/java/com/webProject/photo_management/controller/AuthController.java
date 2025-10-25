package com.webProject.photo_management.controller;

import com.webProject.photo_management.model.Role;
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
@RequestMapping("/auth")
public class AuthController {

	private final UserService userService;

	public AuthController(UserService userService) {
		this.userService = userService;
	}

	@GetMapping("/login")
	public String loginPage() { return "auth/login"; }

	@GetMapping("/register")
	public String registerPage() {
		return "auth/register";
	}

	@PostMapping("/register")
	public String register(@RequestParam String name,
			@RequestParam String email,
			@RequestParam String password,
			@RequestParam(required = false) String role,
			Model model) {
		Role assigned = role == null || role.isBlank() ? Role.CLIENT : Role.valueOf(role);
		try {
			User user = userService.registerUser(name, email, password, assigned);
			model.addAttribute("success", "Registration successful. Please log in.");
			return "redirect:/auth/login";
		} catch (IllegalArgumentException ex) {
			model.addAttribute("error", ex.getMessage());
			return "auth/register";
		}
	}

	@PostMapping("/login")
	public String doLogin(@RequestParam String username,
			@RequestParam String password,
			HttpSession session,
			Model model) {
		return userService.authenticate(username, password)
			.map(user -> {
				session.setAttribute("AUTH_USER", user);
				if (user.getRole() == Role.ADMIN) {
					return "redirect:/admin/dashboard";
				}
				return "redirect:/";
			})
			.orElseGet(() -> {
				model.addAttribute("error", "Invalid credentials");
				return "auth/login";
			});
	}

	@GetMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:/";
	}
}

