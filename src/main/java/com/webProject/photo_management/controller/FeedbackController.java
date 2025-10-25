package com.webProject.photo_management.controller;

import com.webProject.photo_management.model.Feedback;
import com.webProject.photo_management.model.Role;
import com.webProject.photo_management.model.User;
import com.webProject.photo_management.service.FeedbackService;
import com.webProject.photo_management.service.EventService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/feedback")
public class FeedbackController {

    private final FeedbackService feedbackService;
    private final EventService eventService;

    @Autowired
    public FeedbackController(FeedbackService feedbackService, EventService eventService) {
        this.feedbackService = feedbackService;
        this.eventService = eventService;
    }

    /**
     * Show feedback form for adding new feedback
     */
    @GetMapping("/add")
    public String showFeedbackForm(@RequestParam(required = false) Long eventId, 
                                 HttpSession session, Model model) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null) {
            return "redirect:/auth/login";
        }

        model.addAttribute("user", user);
        model.addAttribute("feedback", new Feedback());
        
        // If eventId is provided, check if user already reviewed this event
        if (eventId != null) {
            boolean hasReviewed = feedbackService.hasClientReviewedEvent(user.getId(), eventId);
            if (hasReviewed) {
                model.addAttribute("error", "You have already reviewed this event");
            }
            model.addAttribute("eventId", eventId);
            model.addAttribute("hasReviewed", hasReviewed);
        }

        // Get all events for dropdown
        model.addAttribute("events", eventService.getAllEvents());
        
        return "feedback/feedback-form";
    }

    /**
     * Process feedback form submission
     */
    @PostMapping("/add")
    public String addFeedback(@RequestParam Long eventId,
                            @RequestParam Integer rating,
                            @RequestParam(required = false) String comment,
                            HttpSession session,
                            RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null) {
            return "redirect:/auth/login";
        }

        try {
            feedbackService.createFeedback(user.getId(), eventId, rating, comment);
            redirectAttributes.addFlashAttribute("success", "Thank you for your feedback!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error adding feedback: " + e.getMessage());
        }

        return "redirect:/feedback/all";
    }

    /**
     * Show edit feedback form
     */
    @GetMapping("/edit/{id}")
    public String showEditFeedbackForm(@PathVariable Long id, 
                                     HttpSession session, Model model,
                                     RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null) {
            return "redirect:/auth/login";
        }

        Optional<Feedback> feedback = feedbackService.getFeedbackById(id);
        if (feedback.isEmpty()) {
            return "redirect:/feedback/all";
        }

        // Check if user owns this feedback
        if (!feedback.get().getClient().getId().equals(user.getId())) {
            redirectAttributes.addFlashAttribute("error", "You can only edit your own feedback");
            return "redirect:/feedback/all";
        }

        model.addAttribute("user", user);
        model.addAttribute("feedback", feedback.get());
        
        return "feedback/feedback-form";
    }

    /**
     * Process feedback update
     */
    @PostMapping("/edit/{id}")
    public String updateFeedback(@PathVariable Long id,
                               @RequestParam Integer rating,
                               @RequestParam(required = false) String comment,
                               HttpSession session,
                               RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null) {
            return "redirect:/auth/login";
        }

        try {
            Feedback feedback = new Feedback();
            feedback.setRating(rating);
            feedback.setComment(comment);
            
            feedbackService.updateFeedback(id, feedback, user.getId());
            redirectAttributes.addFlashAttribute("success", "Feedback updated successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error updating feedback: " + e.getMessage());
        }

        return "redirect:/feedback/all";
    }

    /**
     * Delete feedback
     */
    @PostMapping("/delete/{id}")
    public String deleteFeedback(@PathVariable Long id,
                               HttpSession session,
                               RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null) {
            return "redirect:/auth/login";
        }

        try {
            feedbackService.deleteFeedback(id, user.getId());
            redirectAttributes.addFlashAttribute("success", "Feedback deleted successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error deleting feedback: " + e.getMessage());
        }

        return "redirect:/feedback/all";
    }

    /**
     * Show all feedback
     */
    @GetMapping("/all")
    public String showAllFeedback(HttpSession session, Model model) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null) {
            return "redirect:/auth/login";
        }

        List<Feedback> allFeedback = feedbackService.getAllFeedback();
        model.addAttribute("user", user);
        model.addAttribute("feedbacks", allFeedback);
        
        return "feedback/feedback-list";
    }

    /**
     * Show feedback for a specific event
     */
    @GetMapping("/event/{eventId}")
    public String showFeedbackForEvent(@PathVariable Long eventId,
                                     HttpSession session, Model model) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null) {
            return "redirect:/auth/login";
        }

        List<Feedback> eventFeedback = feedbackService.getFeedbackByEvent(eventId);
        model.addAttribute("user", user);
        model.addAttribute("feedbacks", eventFeedback);
        model.addAttribute("eventId", eventId);
        
        return "feedback/feedback-list";
    }

    /**
     * Show user's own feedback
     */
    @GetMapping("/my")
    public String showMyFeedback(HttpSession session, Model model) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null) {
            return "redirect:/auth/login";
        }

        List<Feedback> myFeedback = feedbackService.getFeedbackByClient(user.getId());
        model.addAttribute("user", user);
        model.addAttribute("feedbacks", myFeedback);
        model.addAttribute("isMyFeedback", true);
        
        return "feedback/feedback-list";
    }

    /**
     * AJAX endpoint to get feedback statistics for an event
     */
    @GetMapping("/stats/{eventId}")
    @ResponseBody
    public FeedbackService.FeedbackStats getFeedbackStats(@PathVariable Long eventId) {
        return feedbackService.getFeedbackStatsForEvent(eventId);
    }

    /**
     * AJAX endpoint to check if user has reviewed an event
     */
    @GetMapping("/check/{eventId}")
    @ResponseBody
    public boolean hasUserReviewedEvent(@PathVariable Long eventId, HttpSession session) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null) {
            return false;
        }
        return feedbackService.hasClientReviewedEvent(user.getId(), eventId);
    }
}