package com.webProject.photo_management.controller;

import com.webProject.photo_management.model.User;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class DashboardController {

	@GetMapping("/user/dashboard")
	public String userDashboard(HttpSession session, Model model) {
		User user = (User) session.getAttribute("AUTH_USER");
		if (user == null) return "redirect:/auth/login";
		model.addAttribute("user", user);
		return "user/dashboard";
	}
}


