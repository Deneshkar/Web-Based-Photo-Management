package com.webProject.photo_management.controller;

import com.webProject.photo_management.model.Event;
import com.webProject.photo_management.model.Feedback;
import com.webProject.photo_management.model.Photo;
import com.webProject.photo_management.model.PhotoAlbum;
import com.webProject.photo_management.service.EventService;
import com.webProject.photo_management.service.FeedbackService;
import com.webProject.photo_management.service.PhotoService;
import com.webProject.photo_management.service.PhotoAlbumService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
public class HomeController {

	private final EventService eventService;
	private final FeedbackService feedbackService;
	private final PhotoService photoService;
	private final PhotoAlbumService photoAlbumService;

	@Autowired
	public HomeController(EventService eventService, FeedbackService feedbackService, 
						 PhotoService photoService, PhotoAlbumService photoAlbumService) {
		this.eventService = eventService;
		this.feedbackService = feedbackService;
		this.photoService = photoService;
		this.photoAlbumService = photoAlbumService;
	}

	@GetMapping("/")
	public String index(Model model) {
		List<Event> activeEvents = eventService.getActiveEvents();
		List<Feedback> recentFeedback = feedbackService.getAllFeedback();
		
		// Get featured photos for homepage display
		List<Photo> featuredPhotos = photoService.getFeaturedPhotos();
		
		// Get recent albums with photos for showcase
		List<PhotoAlbum> recentAlbums = photoAlbumService.getRecentAlbumsWithPhotos();
		
		// Limit to 6 most recent feedback for homepage display
		if (recentFeedback.size() > 6) {
			recentFeedback = recentFeedback.subList(0, 6);
		}
		
		// Limit to 8 featured photos for homepage display
		if (featuredPhotos.size() > 8) {
			featuredPhotos = featuredPhotos.subList(0, 8);
		}
		
		// Limit to 4 recent albums for homepage display
		if (recentAlbums.size() > 4) {
			recentAlbums = recentAlbums.subList(0, 4);
		}
		
		model.addAttribute("events", activeEvents);
		model.addAttribute("feedbacks", recentFeedback);
		model.addAttribute("featuredPhotos", featuredPhotos);
		model.addAttribute("recentAlbums", recentAlbums);
		
		System.out.println("HomeController: Loaded " + featuredPhotos.size() + " featured photos and " + recentAlbums.size() + " recent albums");
		
		return "index";
	}
}


