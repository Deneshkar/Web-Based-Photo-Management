-- =====================================================
-- 6️⃣ FEEDBACK & REVIEWS
-- =====================================================

-- Schema for feedback table
CREATE TABLE IF NOT EXISTS feedback (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    client_id BIGINT NOT NULL,
    event_id BIGINT NOT NULL,
    rating INT NOT NULL CHECK (rating >= 1 AND rating <= 5),
    comment TEXT,
    created_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (client_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
    UNIQUE KEY unique_client_event_feedback (client_id, event_id)
);

-- Create indexes for better performance
CREATE INDEX idx_feedback_client_id ON feedback(client_id);
CREATE INDEX idx_feedback_event_id ON feedback(event_id);
CREATE INDEX idx_feedback_rating ON feedback(rating);
CREATE INDEX idx_feedback_created_date ON feedback(created_date);

-- Sample feedback for testing
INSERT INTO feedback (client_id, event_id, rating, comment, created_date, updated_date) VALUES
(6, 1, 5, 'Absolutely amazing experience! The photographer captured every special moment perfectly. The quality of the photos exceeded our expectations.', NOW(), NOW()),
(7, 1, 4, 'Great service and professional team. The photos turned out beautiful and we received them quickly. Highly recommended!', NOW(), NOW()),
(8, 2, 5, 'Outstanding work! The attention to detail and creativity in the shots was impressive. Worth every penny.', NOW(), NOW()),
(6, 2, 3, 'Good service overall. The photos were nice but took a bit longer to receive than expected.', NOW(), NOW()),
(7, 3, 5, 'Exceptional photography service! The team was friendly, professional, and the final results were stunning.', NOW(), NOW()),
(8, 3, 4, 'Very satisfied with the service. The photographer was skilled and the photos captured our special day beautifully.', NOW(), NOW()),
(6, 4, 5, 'Perfect! The photographer understood exactly what we wanted and delivered beyond our expectations.', NOW(), NOW()),
(7, 4, 4, 'Great experience from start to finish. Professional service and beautiful photos that we will treasure forever.', NOW(), NOW()),
(8, 5, 5, 'Absolutely love our photos! The photographer was creative and captured all the candid moments perfectly.', NOW(), NOW()),
(6, 5, 3, 'Good service but communication could have been better. Photos were delivered as promised though.', NOW(), NOW()),
(7, 6, 4, 'Good overall experience. The photographer was professional and the photos were good quality.', NOW(), NOW()),
(8, 6, 5, 'Fantastic service! The photographer went above and beyond to capture our special moments. Highly recommend!', NOW(), NOW()),
(6, 7, 4, 'Very pleased with the results. The team was professional and the photos turned out great.', NOW(), NOW()),
(7, 7, 5, 'Outstanding photography service! The creativity and quality of the photos was exceptional.', NOW(), NOW()),
(8, 8, 4, 'Great service and beautiful photos. The photographer was very professional and easy to work with.', NOW(), NOW());

-- Example queries for feedback management
-- Get average rating for an event
/*
SELECT 
    e.name as event_name,
    AVG(f.rating) as average_rating,
    COUNT(f.id) as total_reviews
FROM events e
LEFT JOIN feedback f ON e.id = f.event_id
WHERE e.id = 1
GROUP BY e.id, e.name;
*/

-- Get all feedback for an event
/*
SELECT 
    f.rating,
    f.comment,
    f.created_date,
    u.name as client_name
FROM feedback f
JOIN users u ON f.client_id = u.id
WHERE f.event_id = 1
ORDER BY f.created_date DESC;
*/

-- Get feedback statistics
/*
SELECT 
    rating,
    COUNT(*) as count,
    ROUND((COUNT(*) * 100.0 / (SELECT COUNT(*) FROM feedback)), 2) as percentage
FROM feedback
GROUP BY rating
ORDER BY rating DESC;
*/
