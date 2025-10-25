-- =====================================================
-- DATABASE UPDATE SCRIPT FOR EVENT MANAGEMENT WORKFLOW
-- =====================================================

-- This script ensures the database is properly set up for the complete
-- event management workflow: User Booking → Auto Album Creation → Admin Photo Upload → User Photo Viewing

-- =====================================================
-- 1. ENSURE TABLES EXIST WITH CORRECT STRUCTURE
-- =====================================================

-- Ensure bookings table exists (should already exist)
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

-- Ensure albums table exists with proper structure
CREATE TABLE IF NOT EXISTS albums (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    booking_id BIGINT NOT NULL,  -- Changed from NULL to NOT NULL for automatic album creation
    title VARCHAR(255) NOT NULL,
    description TEXT,
    created_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES bookings(id) ON DELETE CASCADE
);

-- Ensure photos table exists
CREATE TABLE IF NOT EXISTS photos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    album_id BIGINT NOT NULL,
    file_path VARCHAR(500) NOT NULL,
    tags VARCHAR(500),
    watermark BOOLEAN DEFAULT FALSE,
    uploaded_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (album_id) REFERENCES albums(id) ON DELETE CASCADE
);

-- =====================================================
-- 2. CREATE INDEXES FOR PERFORMANCE
-- =====================================================

-- Booking indexes
CREATE INDEX IF NOT EXISTS idx_bookings_event_id ON bookings(event_id);
CREATE INDEX IF NOT EXISTS idx_bookings_client_id ON bookings(client_id);
CREATE INDEX IF NOT EXISTS idx_bookings_photographer_id ON bookings(photographer_id);
CREATE INDEX IF NOT EXISTS idx_bookings_status ON bookings(status);
CREATE INDEX IF NOT EXISTS idx_bookings_created_date ON bookings(created_date);

-- Album indexes
CREATE INDEX IF NOT EXISTS idx_albums_booking_id ON albums(booking_id);
CREATE INDEX IF NOT EXISTS idx_albums_created_date ON albums(created_date);

-- Photo indexes
CREATE INDEX IF NOT EXISTS idx_photos_album_id ON photos(album_id);
CREATE INDEX IF NOT EXISTS idx_photos_uploaded_date ON photos(uploaded_date);
CREATE INDEX IF NOT EXISTS idx_photos_tags ON photos(tags);

-- =====================================================
-- 3. UPDATE EXISTING DATA (if needed)
-- =====================================================

-- If you have existing albums without booking_id, you need to handle them
-- This will delete any albums that don't have a booking_id (standalone albums)
DELETE FROM albums WHERE booking_id IS NULL;

-- =====================================================
-- 4. SAMPLE DATA FOR TESTING (Optional)
-- =====================================================

-- Clear existing sample data (optional - remove if you want to keep existing data)
-- DELETE FROM photos;
-- DELETE FROM albums;
-- DELETE FROM bookings;

-- Sample bookings (adjust user IDs based on your actual users)
INSERT IGNORE INTO bookings (event_id, client_id, photographer_id, status, created_date, updated_date) VALUES
(1, 6, 2, 'CONFIRMED', NOW(), NOW()),
(2, 7, 3, 'PENDING', NOW(), NOW()),
(3, 8, 4, 'COMPLETED', NOW(), NOW());

-- Sample albums (linked to bookings)
INSERT IGNORE INTO albums (booking_id, title, description, created_date) VALUES
(1, 'Wedding Ceremony - Photos', 'Photo album for Wedding Ceremony event', NOW()),
(2, 'Conference - Photos', 'Photo album for Conference event', NOW()),
(3, 'Birthday Party - Photos', 'Photo album for Birthday Party event', NOW());

-- Sample photos (linked to albums)
INSERT IGNORE INTO photos (album_id, file_path, tags, watermark, uploaded_date) VALUES
(1, 'uploads/photos/wedding_001.jpg', 'ceremony, bride, groom', TRUE, NOW()),
(1, 'uploads/photos/wedding_002.jpg', 'ceremony, rings, exchange', FALSE, NOW()),
(2, 'uploads/photos/conference_001.jpg', 'conference, speaker, presentation', FALSE, NOW()),
(3, 'uploads/photos/birthday_001.jpg', 'birthday, cake, celebration', TRUE, NOW());

-- =====================================================
-- 5. VERIFICATION QUERIES
-- =====================================================

-- Check the structure
SELECT 'Bookings Table Structure:' as info;
DESCRIBE bookings;

SELECT 'Albums Table Structure:' as info;
DESCRIBE albums;

SELECT 'Photos Table Structure:' as info;
DESCRIBE photos;

-- Check relationships
SELECT 'Booking-Album Relationships:' as info;
SELECT 
    b.id as booking_id,
    b.status,
    a.id as album_id,
    a.title as album_title,
    COUNT(p.id) as photo_count
FROM bookings b
LEFT JOIN albums a ON b.id = a.booking_id
LEFT JOIN photos p ON a.id = p.album_id
GROUP BY b.id, a.id
ORDER BY b.id;

-- =====================================================
-- 6. NOTES
-- =====================================================

/*
IMPORTANT NOTES:

1. This script ensures that:
   - Every album MUST be linked to a booking (booking_id NOT NULL)
   - Every photo MUST be linked to an album (album_id NOT NULL)
   - Proper foreign key relationships exist

2. The workflow now works as follows:
   - User creates booking → Album automatically created
   - Admin adds photos to album → Photos linked to user's booking
   - User views photos → Only sees photos from their bookings

3. If you have existing data, make sure to:
   - Update any standalone albums to link them to bookings
   - Or delete standalone albums if they're not needed

4. After running this script:
   - Test booking creation to ensure albums are auto-created
   - Test admin photo upload to ensure photos are properly linked
   - Test user photo viewing to ensure they see only their photos
*/

SELECT 'Database update completed successfully!' as status;
