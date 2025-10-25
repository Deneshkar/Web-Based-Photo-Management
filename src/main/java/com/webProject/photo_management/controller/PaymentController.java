package com.webProject.photo_management.controller;

import com.webProject.photo_management.model.Payment;
import com.webProject.photo_management.model.PaymentStatus;
import com.webProject.photo_management.model.Role;
import com.webProject.photo_management.model.User;
import com.webProject.photo_management.service.PaymentService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/payments")
public class PaymentController {

    private final PaymentService paymentService;

    public PaymentController(PaymentService paymentService) {
        this.paymentService = paymentService;
    }

    @GetMapping("/create")
    public String createPaymentForm(@RequestParam(required = false) Long bookingId, 
                                  HttpSession session, Model model) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null) {
            return "redirect:/auth/login";
        }

        model.addAttribute("bookingId", bookingId);
        model.addAttribute("user", user);
        return "payment/payment-form";
    }

    @PostMapping("/create")
    public String createPayment(@RequestParam Long bookingId,
                              @RequestParam BigDecimal amount,
                              HttpSession session,
                              RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null) {
            return "redirect:/auth/login";
        }

        try {
            Payment payment = paymentService.createPayment(bookingId, amount);
            redirectAttributes.addFlashAttribute("success", 
                "Payment created successfully! Invoice Number: " + payment.getInvoiceNo());
            return "redirect:/payments/history";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", 
                "Error creating payment: " + e.getMessage());
            return "redirect:/payments/create?bookingId=" + bookingId;
        }
    }

    @PostMapping("/pay-now")
    public String payNow(@RequestParam Long bookingId,
                       @RequestParam BigDecimal amount,
                       HttpSession session,
                       RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null) {
            return "redirect:/auth/login";
        }

        try {
            Payment payment = paymentService.createPayment(bookingId, amount);
            paymentService.updatePaymentStatus(payment.getId(), PaymentStatus.PAID);
            redirectAttributes.addFlashAttribute("success",
                "Payment successful! Invoice Number: " + payment.getInvoiceNo());
            return "redirect:/payments/invoice/" + payment.getId();
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error",
                "Error processing payment: " + e.getMessage());
            return "redirect:/payments/create?bookingId=" + bookingId;
        }
    }

    @GetMapping("/history")
    public String paymentHistory(HttpSession session, Model model) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null) {
            return "redirect:/auth/login";
        }

        List<Payment> payments = paymentService.getPaymentsByUser(user.getId());
        model.addAttribute("payments", payments);
        model.addAttribute("user", user);
        return "payment/payment-history";
    }

    @GetMapping("/invoice/{id}")
    public String viewInvoice(@PathVariable Long id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null) {
            return "redirect:/auth/login";
        }

        Optional<Payment> payment = paymentService.getPaymentById(id);
        if (payment.isEmpty()) {
            return "redirect:/payments/history";
        }

        // Check if user owns this payment or is admin
        if (!user.getRole().equals(Role.ADMIN) && 
            !payment.get().getBooking().getClient().getId().equals(user.getId())) {
            return "redirect:/payments/history";
        }

        model.addAttribute("payment", payment.get());
        model.addAttribute("user", user);
        return "payment/invoice";
    }

    @GetMapping("/manage")
    public String managePayments(HttpSession session, Model model) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null || !user.getRole().equals(Role.ADMIN)) {
            return "redirect:/admin/login";
        }

        List<Payment> payments = paymentService.getAllPayments();
        model.addAttribute("payments", payments);
        model.addAttribute("user", user);
        return "payment/payment-list";
    }

    @PostMapping("/update/{id}")
    public String updatePaymentStatus(@PathVariable Long id,
                                    @RequestParam PaymentStatus status,
                                    HttpSession session,
                                    RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null || !user.getRole().equals(Role.ADMIN)) {
            return "redirect:/admin/login";
        }

        try {
            paymentService.updatePaymentStatus(id, status);
            redirectAttributes.addFlashAttribute("success", 
                "Payment status updated successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", 
                "Error updating payment status: " + e.getMessage());
        }

        return "redirect:/payments/manage";
    }

    @PostMapping("/delete/{id}")
    public String deletePayment(@PathVariable Long id,
                              HttpSession session,
                              RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null || !user.getRole().equals(Role.ADMIN)) {
            return "redirect:/admin/login";
        }

        try {
            paymentService.deletePayment(id);
            redirectAttributes.addFlashAttribute("success", 
                "Payment deleted successfully");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", 
                "Error deleting payment: " + e.getMessage());
        }

        return "redirect:/payments/manage";
    }

    @GetMapping("/stats")
    public String paymentStats(HttpSession session, Model model) {
        User user = (User) session.getAttribute("AUTH_USER");
        if (user == null || !user.getRole().equals(Role.ADMIN)) {
            return "redirect:/admin/login";
        }

        long pendingCount = paymentService.getPaymentCountByStatus(PaymentStatus.PENDING);
        long paidCount = paymentService.getPaymentCountByStatus(PaymentStatus.PAID);
        long failedCount = paymentService.getPaymentCountByStatus(PaymentStatus.FAILED);
        long refundedCount = paymentService.getPaymentCountByStatus(PaymentStatus.REFUNDED);
        BigDecimal totalPaid = paymentService.getTotalPaidAmount();

        model.addAttribute("pendingCount", pendingCount);
        model.addAttribute("paidCount", paidCount);
        model.addAttribute("failedCount", failedCount);
        model.addAttribute("refundedCount", refundedCount);
        model.addAttribute("totalPaid", totalPaid);
        model.addAttribute("user", user);
        
        return "payment/payment-stats";
    }
}