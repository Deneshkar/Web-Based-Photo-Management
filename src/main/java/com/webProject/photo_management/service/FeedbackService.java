package com.webProject.photo_management.service;

import com.webProject.photo_management.model.Event;
import com.webProject.photo_management.model.Feedback;
import com.webProject.photo_management.model.User;
import com.webProject.photo_management.repository.FeedbackRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class FeedbackService {

    private final FeedbackRepository feedbackRepository;
    private final UserService userService;
    private final EventService eventService;

    @Autowired
    public FeedbackService(FeedbackRepository feedbackRepository, UserService userService, EventService eventService) {
        this.feedbackRepository = feedbackRepository;
        this.userService = userService;
        this.eventService = eventService;
    }

    /**
     * Add new feedback
     */
    public Feedback addFeedback(Feedback feedback) {
        // Validate rating
        if (feedback.getRating() == null || feedback.getRating() < 1 || feedback.getRating() > 5) {
            throw new IllegalArgumentException("Rating must be between 1 and 5");
        }

        // Check if client already reviewed this event
        Optional<Feedback> existingFeedback = feedbackRepository.findByClientIdAndEventId(
                feedback.getClient().getId(), feedback.getEvent().getId());
        
        if (existingFeedback.isPresent()) {
            throw new IllegalArgumentException("You have already reviewed this event");
        }

        return feedbackRepository.save(feedback);
    }

    /**
     * Update existing feedback (only if belongs to the client)
     */
    public Feedback updateFeedback(Long id, Feedback feedback, Long clientId) {
        Optional<Feedback> existingFeedback = feedbackRepository.findById(id);
        
        if (existingFeedback.isEmpty()) {
            throw new IllegalArgumentException("Feedback not found");
        }

        Feedback feedbackToUpdate = existingFeedback.get();
        
        // Check if the feedback belongs to the client
        if (!feedbackToUpdate.getClient().getId().equals(clientId)) {
            throw new IllegalArgumentException("You can only update your own feedback");
        }

        // Validate rating
        if (feedback.getRating() != null && (feedback.getRating() < 1 || feedback.getRating() > 5)) {
            throw new IllegalArgumentException("Rating must be between 1 and 5");
        }

        // Update fields
        if (feedback.getRating() != null) {
            feedbackToUpdate.setRating(feedback.getRating());
        }
        if (feedback.getComment() != null) {
            feedbackToUpdate.setComment(feedback.getComment());
        }

        return feedbackRepository.save(feedbackToUpdate);
    }

    /**
     * Delete feedback (only if belongs to the client, or if clientId is null for admin)
     */
    public void deleteFeedback(Long id, Long clientId) {
        Optional<Feedback> feedback = feedbackRepository.findById(id);
        
        if (feedback.isEmpty()) {
            throw new IllegalArgumentException("Feedback not found");
        }

        // If clientId is null, it's an admin deletion (skip ownership check)
        if (clientId != null && !feedback.get().getClient().getId().equals(clientId)) {
            throw new IllegalArgumentException("You can only delete your own feedback");
        }

        feedbackRepository.deleteById(id);
    }

    /**
     * Get all feedback for a specific event
     */
    @Transactional(readOnly = true)
    public List<Feedback> getFeedbackByEvent(Long eventId) {
        return feedbackRepository.findByEventIdOrderByCreatedDateDesc(eventId);
    }

    /**
     * Get all feedback
     */
    @Transactional(readOnly = true)
    public List<Feedback> getAllFeedback() {
        return feedbackRepository.findAllByOrderByCreatedDateDesc();
    }

    /**
     * Get feedback by client
     */
    @Transactional(readOnly = true)
    public List<Feedback> getFeedbackByClient(Long clientId) {
        return feedbackRepository.findByClientIdOrderByCreatedDateDesc(clientId);
    }

    /**
     * Get specific feedback by ID
     */
    @Transactional(readOnly = true)
    public Optional<Feedback> getFeedbackById(Long id) {
        return feedbackRepository.findById(id);
    }

    /**
     * Check if client has already reviewed an event
     */
    @Transactional(readOnly = true)
    public boolean hasClientReviewedEvent(Long clientId, Long eventId) {
        return feedbackRepository.findByClientIdAndEventId(clientId, eventId).isPresent();
    }

    /**
     * Get average rating for an event
     */
    @Transactional(readOnly = true)
    public Double getAverageRatingForEvent(Long eventId) {
        return feedbackRepository.getAverageRatingByEventId(eventId);
    }

    /**
     * Get total feedback count for an event
     */
    @Transactional(readOnly = true)
    public Long getFeedbackCountForEvent(Long eventId) {
        return feedbackRepository.countByEventId(eventId);
    }

    /**
     * Create feedback with client and event IDs
     */
    public Feedback createFeedback(Long clientId, Long eventId, Integer rating, String comment) {
        User client = userService.findById(clientId)
                .orElseThrow(() -> new IllegalArgumentException("Client not found"));
        
        Event event = eventService.getEventById(eventId)
                .orElseThrow(() -> new IllegalArgumentException("Event not found"));

        Feedback feedback = new Feedback(client, event, rating, comment);
        return addFeedback(feedback);
    }

    /**
     * Get feedback statistics for an event
     */
    @Transactional(readOnly = true)
    public FeedbackStats getFeedbackStatsForEvent(Long eventId) {
        List<Feedback> feedbacks = getFeedbackByEvent(eventId);
        Double averageRating = getAverageRatingForEvent(eventId);
        Long totalCount = getFeedbackCountForEvent(eventId);

        return new FeedbackStats(feedbacks, averageRating, totalCount);
    }

    /**
     * Inner class for feedback statistics
     */
    public static class FeedbackStats {
        private final List<Feedback> feedbacks;
        private final Double averageRating;
        private final Long totalCount;

        public FeedbackStats(List<Feedback> feedbacks, Double averageRating, Long totalCount) {
            this.feedbacks = feedbacks;
            this.averageRating = averageRating;
            this.totalCount = totalCount;
        }

        public List<Feedback> getFeedbacks() {
            return feedbacks;
        }

        public Double getAverageRating() {
            return averageRating;
        }

        public Long getTotalCount() {
            return totalCount;
        }
    }
}