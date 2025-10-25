-- =====================================================
-- 5️⃣ PAYMENT PROCESSING
-- =====================================================

-- Schema for payments table
CREATE TABLE IF NOT EXISTS payments (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    booking_id BIGINT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('PENDING', 'PAID', 'FAILED', 'REFUNDED') DEFAULT 'PENDING',
    invoice_no VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES bookings(id) ON DELETE CASCADE,
    INDEX idx_booking_id (booking_id),
    INDEX idx_status (status),
    INDEX idx_payment_date (payment_date),
    INDEX idx_invoice_no (invoice_no)
);

-- Create a sequence table for invoice number generation
CREATE TABLE IF NOT EXISTS payment_sequence (
    id INT AUTO_INCREMENT PRIMARY KEY,
    next_invoice_number INT DEFAULT 1001
);

-- Insert initial sequence value
INSERT INTO payment_sequence (next_invoice_number) VALUES (1001) ON DUPLICATE KEY UPDATE next_invoice_number = next_invoice_number;

-- Sample payments for testing
INSERT INTO payments (booking_id, amount, payment_date, status, invoice_no, created_at, updated_at) VALUES
(1, 1500.00, NOW(), 'PAID', 'INV-1001', NOW(), NOW()),
(2, 800.00, NOW(), 'PENDING', 'INV-1002', NOW(), NOW()),
(3, 1200.00, NOW(), 'PAID', 'INV-1003', NOW(), NOW()),
(4, 900.00, NOW(), 'PENDING', 'INV-1004', NOW(), NOW()),
(5, 2000.00, NOW(), 'PAID', 'INV-1005', NOW(), NOW()),
(6, 750.00, NOW(), 'PENDING', 'INV-1006', NOW(), NOW()),
(7, 1800.00, NOW(), 'PAID', 'INV-1007', NOW(), NOW()),
(8, 1100.00, NOW(), 'PENDING', 'INV-1008', NOW(), NOW());

-- Example queries for payment management
-- Get payment statistics
/*
SELECT 
    status,
    COUNT(*) as count,
    SUM(amount) as total_amount
FROM payments 
GROUP BY status;
*/

-- Get user payment history
/*
SELECT 
    p.invoice_no,
    p.amount,
    p.payment_date,
    p.status,
    e.name as event_name,
    e.event_date
FROM payments p
JOIN bookings b ON p.booking_id = b.id
JOIN events e ON b.event_id = e.id
WHERE b.client_id = 6
ORDER BY p.payment_date DESC;
*/

-- Update payment status example
/*
UPDATE payments SET status = 'PAID', updated_at = NOW() WHERE id = 1;
*/
