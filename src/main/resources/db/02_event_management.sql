-- =====================================================
-- 2️⃣ EVENT MANAGEMENT
-- =====================================================

-- Schema for events table
CREATE TABLE IF NOT EXISTS events (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    event_date DATE NOT NULL,
    event_time TIME,
    location VARCHAR(255),
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create indexes for better performance
CREATE INDEX idx_events_date ON events(event_date);
CREATE INDEX idx_events_status ON events(status);
CREATE INDEX idx_events_location ON events(location);

-- Sample events for testing
INSERT INTO events (name, description, event_date, event_time, location, status, created_at, updated_at) VALUES
('Wedding Ceremony - Sarah & John', 'Beautiful outdoor wedding ceremony with garden reception', '2024-12-15', '14:00:00', 'Garden Palace Hotel, Downtown', 'ACTIVE', NOW(), NOW()),
('Corporate Event - Tech Conference', 'Annual technology conference with keynote speakers', '2024-12-20', '09:00:00', 'Convention Center, Business District', 'ACTIVE', NOW(), NOW()),
('Birthday Party - Emma\'s 25th', 'Elegant birthday celebration with live music', '2024-12-25', '19:00:00', 'Grand Ballroom, City Center', 'ACTIVE', NOW(), NOW()),
('Graduation Ceremony - Class 2024', 'University graduation ceremony and celebration', '2024-12-30', '16:00:00', 'University Auditorium', 'ACTIVE', NOW(), NOW()),
('Anniversary Party - 50 Years', 'Golden anniversary celebration for Mr. & Mrs. Smith', '2025-01-05', '18:00:00', 'Historic Manor House', 'ACTIVE', NOW(), NOW()),
('Product Launch Event', 'New product launch with media coverage', '2025-01-10', '10:00:00', 'Tech Innovation Center', 'ACTIVE', NOW(), NOW()),
('Charity Gala', 'Annual charity fundraising gala', '2025-01-15', '18:30:00', 'Grand Hotel Ballroom', 'ACTIVE', NOW(), NOW()),
('Music Concert', 'Live music performance by local artists', '2025-01-20', '20:00:00', 'City Concert Hall', 'ACTIVE', NOW(), NOW());
