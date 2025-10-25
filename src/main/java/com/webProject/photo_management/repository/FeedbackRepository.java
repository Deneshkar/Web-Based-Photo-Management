package com.webProject.photo_management.repository;

import com.webProject.photo_management.model.Feedback;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface FeedbackRepository extends JpaRepository<Feedback, Long> {

    /**
     * Find all feedback for a specific event
     */
    List<Feedback> findByEventId(Long eventId);

    /**
     * Find all feedback by a specific client
     */
    List<Feedback> findByClientId(Long clientId);

    /**
     * Find feedback by client and event (to check if client already reviewed this event)
     */
    Optional<Feedback> findByClientIdAndEventId(Long clientId, Long eventId);

    /**
     * Find all feedback ordered by creation date (newest first)
     */
    List<Feedback> findAllByOrderByCreatedDateDesc();

    /**
     * Find all feedback for a specific event ordered by creation date (newest first)
     */
    List<Feedback> findByEventIdOrderByCreatedDateDesc(Long eventId);

    /**
     * Find all feedback by a specific client ordered by creation date (newest first)
     */
    List<Feedback> findByClientIdOrderByCreatedDateDesc(Long clientId);

    /**
     * Get average rating for a specific event
     */
    @Query("SELECT AVG(f.rating) FROM Feedback f WHERE f.event.id = :eventId")
    Double getAverageRatingByEventId(@Param("eventId") Long eventId);

    /**
     * Count total feedback for a specific event
     */
    @Query("SELECT COUNT(f) FROM Feedback f WHERE f.event.id = :eventId")
    Long countByEventId(@Param("eventId") Long eventId);

    /**
     * Find feedback with rating greater than or equal to specified value
     */
    List<Feedback> findByRatingGreaterThanEqual(Integer rating);

    /**
     * Find feedback with rating less than or equal to specified value
     */
    List<Feedback> findByRatingLessThanEqual(Integer rating);
}