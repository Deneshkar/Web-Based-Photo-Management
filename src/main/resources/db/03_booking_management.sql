-- =====================================================
-- 3️⃣ BOOKING MANAGEMENT
-- =====================================================

-- Schema for bookings table
CREATE TABLE IF NOT EXISTS bookings (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    event_id BIGINT NOT NULL,
    client_id BIGINT NOT NULL,
    photographer_id BIGINT,
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    created_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (event_id) REFERENCES events(id),
    FOREIGN KEY (client_id) REFERENCES users(id),
    FOREIGN KEY (photographer_id) REFERENCES users(id)
);

-- Create indexes for better performance
CREATE INDEX idx_bookings_event_id ON bookings(event_id);
CREATE INDEX idx_bookings_client_id ON bookings(client_id);
CREATE INDEX idx_bookings_photographer_id ON bookings(photographer_id);
CREATE INDEX idx_bookings_status ON bookings(status);
CREATE INDEX idx_bookings_created_date ON bookings(created_date);

-- Sample bookings for testing
-- Note: These assume users and events exist from previous SQL files
INSERT INTO bookings (event_id, client_id, photographer_id, status, created_date, updated_date) VALUES
(1, 6, 2, 'CONFIRMED', '2024-11-01 10:00:00', '2024-11-01 10:00:00'),
(2, 7, 3, 'PENDING', '2024-11-05 14:30:00', '2024-11-05 14:30:00'),
(3, 8, 4, 'COMPLETED', '2024-11-10 09:15:00', '2024-11-15 16:45:00'),
(4, 6, 5, 'PENDING', '2024-11-12 11:20:00', '2024-11-12 11:20:00'),
(5, 7, 2, 'CONFIRMED', '2024-11-15 13:45:00', '2024-11-15 13:45:00'),
(6, 8, 3, 'PENDING', '2024-11-20 15:30:00', '2024-11-20 15:30:00'),
(7, 6, 4, 'CONFIRMED', '2024-11-25 12:00:00', '2024-11-25 12:00:00'),
(8, 7, 5, 'PENDING', '2024-11-30 16:45:00', '2024-11-30 16:45:00');
