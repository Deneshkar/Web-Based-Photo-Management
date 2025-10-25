-- =====================================================
-- 1️⃣ USER MANAGEMENT AND ADMIN PANEL
-- Authentication & Roles
-- =====================================================

-- Schema for users table
CREATE TABLE IF NOT EXISTS users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create indexes for better performance
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_status ON users(status);

-- Sample users for testing
-- Note: These are placeholder hashed passwords. In production, use proper password hashing
INSERT INTO users (name, email, password, role, status, created_at, updated_at) VALUES
-- Admin user
('Admin User', 'admin@emotions.com', 'hashed_admin_password', 'ADMIN', 'ACTIVE', NOW(), NOW()),

-- Photographer users
('Alex Johnson', 'alex.johnson@example.com', 'hashed_password_123', 'PHOTOGRAPHER', 'ACTIVE', NOW(), NOW()),
('Maria Garcia', 'maria.garcia@example.com', 'hashed_password_123', 'PHOTOGRAPHER', 'ACTIVE', NOW(), NOW()),
('David Chen', 'david.chen@example.com', 'hashed_password_123', 'PHOTOGRAPHER', 'ACTIVE', NOW(), NOW()),
('Lisa Thompson', 'lisa.thompson@example.com', 'hashed_password_123', 'PHOTOGRAPHER', 'ACTIVE', NOW(), NOW()),

-- Client users
('Sarah Wilson', 'sarah.wilson@example.com', 'hashed_password_123', 'CLIENT', 'ACTIVE', NOW(), NOW()),
('Michael Brown', 'michael.brown@example.com', 'hashed_password_123', 'CLIENT', 'ACTIVE', NOW(), NOW()),
('Emma Davis', 'emma.davis@example.com', 'hashed_password_123', 'CLIENT', 'ACTIVE', NOW(), NOW()),

-- Studio Manager
('John Smith', 'john.smith@example.com', 'hashed_password_123', 'STUDIO_MANAGER', 'ACTIVE', NOW(), NOW()),

-- Photo Editor
('Anna Wilson', 'anna.wilson@example.com', 'hashed_password_123', 'PHOTO_EDITOR', 'ACTIVE', NOW(), NOW());

-- Optional: Create dedicated database user for the application
-- Replace 'photo123' with a strong password in production
CREATE USER IF NOT EXISTS 'photoapp'@'localhost' IDENTIFIED BY 'photo123';
GRANT ALL PRIVILEGES ON project_database.* TO 'photoapp'@'localhost';
GRANT SELECT ON mysql.* TO 'photoapp'@'localhost';
FLUSH PRIVILEGES;
