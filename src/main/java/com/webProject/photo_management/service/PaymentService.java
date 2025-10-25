package com.webProject.photo_management.service;

import com.webProject.photo_management.model.Booking;
import com.webProject.photo_management.model.Payment;
import com.webProject.photo_management.model.PaymentStatus;
import com.webProject.photo_management.repository.BookingRepository;
import com.webProject.photo_management.repository.PaymentRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class PaymentService {

    private final PaymentRepository paymentRepository;
    private final BookingRepository bookingRepository;

    public PaymentService(PaymentRepository paymentRepository, BookingRepository bookingRepository) {
        this.paymentRepository = paymentRepository;
        this.bookingRepository = bookingRepository;
    }

    public Payment createPayment(Long bookingId, BigDecimal amount) {
        Booking booking = bookingRepository.findById(bookingId)
            .orElseThrow(() -> new IllegalArgumentException("Booking not found with id: " + bookingId));
        
        String invoiceNo = generateInvoiceNumber();
        
        Payment payment = new Payment(booking, amount, invoiceNo);
        return paymentRepository.save(payment);
    }

    public List<Payment> getPaymentsByBooking(Long bookingId) {
        return paymentRepository.findByBookingId(bookingId);
    }

    public List<Payment> getAllPayments() {
        return paymentRepository.findAllOrderByPaymentDateDesc();
    }

    public List<Payment> getPaymentsByUser(Long userId) {
        return paymentRepository.findByUserId(userId);
    }

    public Optional<Payment> getPaymentById(Long id) {
        return paymentRepository.findById(id);
    }

    public Optional<Payment> getPaymentByInvoiceNo(String invoiceNo) {
        return paymentRepository.findByInvoiceNo(invoiceNo);
    }

    public Payment updatePaymentStatus(Long id, PaymentStatus status) {
        Payment payment = paymentRepository.findById(id)
            .orElseThrow(() -> new IllegalArgumentException("Payment not found with id: " + id));
        
        payment.setStatus(status);
        payment.setUpdatedAt(LocalDateTime.now());
        
        return paymentRepository.save(payment);
    }

    public List<Payment> getPaymentsByStatus(PaymentStatus status) {
        return paymentRepository.findByStatus(status);
    }

    public long getPaymentCountByStatus(PaymentStatus status) {
        return paymentRepository.countByStatus(status);
    }

    public BigDecimal getTotalPaidAmount() {
        BigDecimal total = paymentRepository.getTotalPaidAmount();
        return total != null ? total : BigDecimal.ZERO;
    }

    private String generateInvoiceNumber() {
        // Get the next invoice number from the sequence
        // In a real application, you might want to use a more sophisticated approach
        // For now, we'll use a simple timestamp-based approach
        long timestamp = System.currentTimeMillis();
        return "INV-" + timestamp;
    }

    public boolean isPaymentCompleted(Long bookingId) {
        List<Payment> payments = getPaymentsByBooking(bookingId);
        return payments.stream()
            .anyMatch(payment -> payment.getStatus() == PaymentStatus.PAID);
    }

    public BigDecimal getTotalAmountForBooking(Long bookingId) {
        List<Payment> payments = getPaymentsByBooking(bookingId);
        return payments.stream()
            .filter(payment -> payment.getStatus() == PaymentStatus.PAID)
            .map(Payment::getAmount)
            .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public void deletePayment(Long id) {
        Payment payment = paymentRepository.findById(id)
            .orElseThrow(() -> new IllegalArgumentException("Payment not found with id: " + id));
        
        paymentRepository.delete(payment);
    }
}