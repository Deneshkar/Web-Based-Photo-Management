-- =====================================================
-- 4️⃣ PHOTO & ALBUM MANAGEMENT
-- =====================================================

-- Schema for albums table
CREATE TABLE IF NOT EXISTS albums (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    booking_id BIGINT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    created_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES bookings(id) ON DELETE SET NULL
);

-- Schema for photos table
CREATE TABLE IF NOT EXISTS photos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    album_id BIGINT NOT NULL,
    file_path VARCHAR(500) NOT NULL,
    tags VARCHAR(500),
    watermark BOOLEAN DEFAULT FALSE,
    uploaded_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (album_id) REFERENCES albums(id) ON DELETE CASCADE
);

-- Create indexes for better performance
CREATE INDEX idx_albums_booking_id ON albums(booking_id);
CREATE INDEX idx_albums_created_date ON albums(created_date);
CREATE INDEX idx_photos_album_id ON photos(album_id);
CREATE INDEX idx_photos_uploaded_date ON photos(uploaded_date);
CREATE INDEX idx_photos_tags ON photos(tags);

-- Sample albums for testing
INSERT INTO albums (booking_id, title, description, created_date) VALUES
(1, 'Wedding Ceremony Highlights', 'Beautiful moments from the wedding ceremony', NOW()),
(1, 'Reception Photos', 'Fun and candid shots from the reception party', NOW()),
(2, 'Conference Sessions', 'Professional photos from all conference sessions', NOW()),
(3, 'Birthday Celebration', 'Emma\'s 25th birthday party photos', NOW()),
(4, 'Graduation Ceremony', 'Official graduation ceremony and celebration photos', NOW()),
(5, 'Anniversary Memories', 'Golden anniversary celebration photos', NOW()),
(6, 'Product Launch Gallery', 'Product launch event documentation', NOW()),
(7, 'Charity Gala Photos', 'Charity fundraising gala moments', NOW()),
(8, 'Concert Highlights', 'Live music performance photos', NOW());

-- Sample photos for testing
INSERT INTO photos (album_id, file_path, tags, watermark, uploaded_date) VALUES
-- Wedding Ceremony Photos
(1, 'uploads/photos/wedding_ceremony_001.jpg', 'ceremony, bride, groom, vows', TRUE, NOW()),
(1, 'uploads/photos/wedding_ceremony_002.jpg', 'ceremony, rings, exchange', FALSE, NOW()),
(1, 'uploads/photos/wedding_ceremony_003.jpg', 'ceremony, kiss, celebration', TRUE, NOW()),

-- Reception Photos
(2, 'uploads/photos/reception_001.jpg', 'reception, dancing, party', FALSE, NOW()),
(2, 'uploads/photos/reception_002.jpg', 'reception, cake, cutting', TRUE, NOW()),
(2, 'uploads/photos/reception_003.jpg', 'reception, guests, celebration', FALSE, NOW()),

-- Conference Photos
(3, 'uploads/photos/conference_001.jpg', 'conference, speaker, presentation', FALSE, NOW()),
(3, 'uploads/photos/conference_002.jpg', 'conference, audience, networking', FALSE, NOW()),

-- Birthday Photos
(4, 'uploads/photos/birthday_001.jpg', 'birthday, cake, celebration', TRUE, NOW()),
(4, 'uploads/photos/birthday_002.jpg', 'birthday, friends, party', FALSE, NOW()),

-- Graduation Photos
(5, 'uploads/photos/graduation_001.jpg', 'graduation, cap, gown, diploma', TRUE, NOW()),
(5, 'uploads/photos/graduation_002.jpg', 'graduation, family, celebration', FALSE, NOW()),

-- Anniversary Photos
(6, 'uploads/photos/anniversary_001.jpg', 'anniversary, couple, celebration', TRUE, NOW()),
(6, 'uploads/photos/anniversary_002.jpg', 'anniversary, family, memories', FALSE, NOW()),

-- Product Launch Photos
(7, 'uploads/photos/launch_001.jpg', 'product, launch, presentation', FALSE, NOW()),
(7, 'uploads/photos/launch_002.jpg', 'product, demo, audience', FALSE, NOW()),

-- Charity Gala Photos
(8, 'uploads/photos/gala_001.jpg', 'charity, gala, fundraising', TRUE, NOW()),
(8, 'uploads/photos/gala_002.jpg', 'charity, event, guests', FALSE, NOW()),

-- Concert Photos
(9, 'uploads/photos/concert_001.jpg', 'music, concert, performance', FALSE, NOW()),
(9, 'uploads/photos/concert_002.jpg', 'music, stage, audience', FALSE, NOW());
