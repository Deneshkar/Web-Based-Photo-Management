package com.webProject.photo_management.controller;

import com.webProject.photo_management.model.Event;
import com.webProject.photo_management.model.Role;
import com.webProject.photo_management.model.User;
import com.webProject.photo_management.service.EventService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

@Controller
@RequestMapping("/admin/events")
public class EventController {

    private final EventService eventService;

    public EventController(EventService eventService) {
        this.eventService = eventService;
    }

    @GetMapping
    public String adminEventList(HttpSession session, Model model) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null || user.getRole() != Role.ADMIN) {
            return "redirect:/admin/login";
        }

        List<Event> events = eventService.getAllEvents();
        model.addAttribute("events", events);
        model.addAttribute("user", user);
        return "admin/event-management";
    }

    @GetMapping("/create")
    public String createEventForm(HttpSession session, Model model) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null || user.getRole() != Role.ADMIN) {
            return "redirect:/admin/login";
        }

        model.addAttribute("event", new Event());
        model.addAttribute("user", user);
        return "admin/event-create";
    }

    @PostMapping("/create")
    public String createEvent(@RequestParam String name,
                            @RequestParam String description,
                            @RequestParam String eventDate,
                            @RequestParam String eventTime,
                            @RequestParam String location,
                            HttpSession session,
                            RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null || user.getRole() != Role.ADMIN) {
            return "redirect:/admin/login";
        }

        try {
            LocalDate date = LocalDate.parse(eventDate);
            LocalTime time = eventTime.isEmpty() ? null : LocalTime.parse(eventTime);
            
            eventService.createEvent(name, description, date, time, location);
            redirectAttributes.addFlashAttribute("success", "Event created successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error creating event: " + e.getMessage());
        }

        return "redirect:/admin/events";
    }

    @GetMapping("/edit/{id}")
    public String editEventForm(@PathVariable Long id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null || user.getRole() != Role.ADMIN) {
            return "redirect:/admin/login";
        }

        Event event = eventService.getEventById(id)
            .orElseThrow(() -> new IllegalArgumentException("Event not found"));
        
        model.addAttribute("event", event);
        model.addAttribute("user", user);
        return "admin/event-edit";
    }

    @PostMapping("/edit/{id}")
    public String updateEvent(@PathVariable Long id,
                            @RequestParam String name,
                            @RequestParam String description,
                            @RequestParam String eventDate,
                            @RequestParam String eventTime,
                            @RequestParam String location,
                            HttpSession session,
                            RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null || user.getRole() != Role.ADMIN) {
            return "redirect:/admin/login";
        }

        try {
            LocalDate date = LocalDate.parse(eventDate);
            LocalTime time = eventTime.isEmpty() ? null : LocalTime.parse(eventTime);
            
            eventService.updateEvent(id, name, description, date, time, location);
            redirectAttributes.addFlashAttribute("success", "Event updated successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error updating event: " + e.getMessage());
        }

        return "redirect:/admin/events";
    }

    @PostMapping("/delete/{id}")
    public String deleteEvent(@PathVariable Long id,
                            HttpSession session,
                            RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null || user.getRole() != Role.ADMIN) {
            return "redirect:/admin/login";
        }

        try {
            eventService.deleteEvent(id);
            redirectAttributes.addFlashAttribute("success", "Event deleted successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error deleting event: " + e.getMessage());
        }

        return "redirect:/admin/events";
    }

    @GetMapping("/view/{id}")
    public String viewEvent(@PathVariable Long id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null || user.getRole() != Role.ADMIN) {
            return "redirect:/admin/login";
        }

        Event event = eventService.getEventById(id)
            .orElseThrow(() -> new IllegalArgumentException("Event not found"));
        
        model.addAttribute("event", event);
        model.addAttribute("user", user);
        return "admin/event-details";
    }
}
