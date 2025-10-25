package com.webProject.photo_management.controller;

import com.webProject.photo_management.model.Role;
import com.webProject.photo_management.model.User;
import com.webProject.photo_management.model.UserStatus;
import com.webProject.photo_management.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/admin/users")
public class AdminUserController {

    private final UserService userService;

    public AdminUserController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping
    public String userManagement(HttpSession session, Model model) {
        User admin = (User) session.getAttribute("AUTH_USER");
        if (admin == null || admin.getRole() != Role.ADMIN) {
            return "redirect:/admin/login";
        }

        List<User> users = userService.getAllUsers();
        model.addAttribute("users", users);
        model.addAttribute("admin", admin);
        return "admin/user-management";
    }

    @GetMapping("/create")
    public String createUserForm(HttpSession session, Model model) {
        User admin = (User) session.getAttribute("AUTH_USER");
        if (admin == null || admin.getRole() != Role.ADMIN) {
            return "redirect:/admin/login";
        }

        model.addAttribute("user", new User());
        model.addAttribute("roles", Role.values());
        model.addAttribute("statuses", UserStatus.values());
        model.addAttribute("admin", admin);
        return "admin/user-create";
    }

    @PostMapping("/create")
    public String createUser(@RequestParam String name,
                           @RequestParam String email,
                           @RequestParam String password,
                           @RequestParam Role role,
                           @RequestParam UserStatus status,
                           HttpSession session,
                           RedirectAttributes redirectAttributes) {
        User admin = (User) session.getAttribute("AUTH_USER");
        if (admin == null || admin.getRole() != Role.ADMIN) {
            return "redirect:/admin/login";
        }

        try {
            User newUser = userService.registerUser(name, email, password, role);
            newUser.setStatus(status);
            userService.updateUserStatus(newUser.getId(), status);
            redirectAttributes.addFlashAttribute("success", "User created successfully!");
            return "redirect:/admin/users";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error creating user: " + e.getMessage());
            return "redirect:/admin/users/create";
        }
    }

    @GetMapping("/edit/{id}")
    public String editUserForm(@PathVariable Long id, HttpSession session, Model model) {
        User admin = (User) session.getAttribute("AUTH_USER");
        if (admin == null || admin.getRole() != Role.ADMIN) {
            return "redirect:/admin/login";
        }

        User user = userService.findById(id)
            .orElseThrow(() -> new IllegalArgumentException("User not found"));
        
        model.addAttribute("user", user);
        model.addAttribute("roles", Role.values());
        model.addAttribute("statuses", UserStatus.values());
        model.addAttribute("admin", admin);
        return "admin/user-edit";
    }

    @PostMapping("/edit/{id}")
    public String updateUser(@PathVariable Long id,
                           @RequestParam String name,
                           @RequestParam String email,
                           @RequestParam Role role,
                           @RequestParam UserStatus status,
                           HttpSession session,
                           RedirectAttributes redirectAttributes) {
        User admin = (User) session.getAttribute("AUTH_USER");
        if (admin == null || admin.getRole() != Role.ADMIN) {
            return "redirect:/admin/login";
        }

        try {
            userService.updateUser(id, name, email);
            userService.updateUserRole(id, role);
            userService.updateUserStatus(id, status);
            redirectAttributes.addFlashAttribute("success", "User updated successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error updating user: " + e.getMessage());
        }

        return "redirect:/admin/users";
    }

    @PostMapping("/delete/{id}")
    public String deleteUser(@PathVariable Long id,
                           HttpSession session,
                           RedirectAttributes redirectAttributes) {
        User admin = (User) session.getAttribute("AUTH_USER");
        if (admin == null || admin.getRole() != Role.ADMIN) {
            return "redirect:/admin/login";
        }

        try {
            // Prevent admin from deleting themselves
            if (admin.getId().equals(id)) {
                redirectAttributes.addFlashAttribute("error", "You cannot delete your own account!");
                return "redirect:/admin/users";
            }

            userService.deleteUser(id);
            redirectAttributes.addFlashAttribute("success", "User deleted successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error deleting user: " + e.getMessage());
        }

        return "redirect:/admin/users";
    }

    @GetMapping("/view/{id}")
    public String viewUser(@PathVariable Long id, HttpSession session, Model model) {
        User admin = (User) session.getAttribute("AUTH_USER");
        if (admin == null || admin.getRole() != Role.ADMIN) {
            return "redirect:/admin/login";
        }

        User user = userService.findById(id)
            .orElseThrow(() -> new IllegalArgumentException("User not found"));
        
        model.addAttribute("user", user);
        model.addAttribute("admin", admin);
        return "admin/user-details";
    }
}
