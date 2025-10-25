<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Invoice ${payment.invoiceNo} - eMotions</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Georgia', serif;
            background-color: #f5f3f0;
            color: #333;
        }
        
        .invoice-container {
            max-width: 800px;
            margin: 0 auto;
            padding: 40px 20px;
        }
        
        .invoice {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        .invoice-header {
            background: linear-gradient(135deg, #8b7355, #a68b5b);
            color: white;
            padding: 40px;
            text-align: center;
        }
        
        .invoice-title {
            font-size: 2.5rem;
            margin-bottom: 10px;
            font-weight: 300;
        }
        
        .invoice-subtitle {
            font-size: 1.1rem;
            opacity: 0.9;
        }
        
        .invoice-body {
            padding: 40px;
        }
        
        .invoice-info {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            margin-bottom: 40px;
        }
        
        .info-section h3 {
            color: #8b7355;
            margin-bottom: 20px;
            font-size: 1.2rem;
        }
        
        .info-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            padding: 8px 0;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .info-label {
            font-weight: 600;
            color: #666;
        }
        
        .info-value {
            color: #333;
        }
        
        .payment-details {
            background: #f8f9fa;
            padding: 30px;
            border-radius: 10px;
            margin-bottom: 30px;
        }
        
        .payment-details h3 {
            color: #8b7355;
            margin-bottom: 20px;
            font-size: 1.3rem;
        }
        
        .amount-display {
            text-align: center;
            padding: 20px;
            background: white;
            border-radius: 10px;
            margin: 20px 0;
        }
        
        .amount-label {
            font-size: 1.1rem;
            color: #666;
            margin-bottom: 10px;
        }
        
        .amount-value {
            font-size: 3rem;
            font-weight: bold;
            color: #8b7355;
        }
        
        .status-badge {
            display: inline-block;
            padding: 10px 20px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .status-pending {
            background: #fff3cd;
            color: #856404;
        }
        
        .status-paid {
            background: #d4edda;
            color: #155724;
        }
        
        .status-failed {
            background: #f8d7da;
            color: #721c24;
        }
        
        .status-refunded {
            background: #d1ecf1;
            color: #0c5460;
        }
        
        .invoice-actions {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
        }
        
        .btn {
            display: inline-block;
            padding: 12px 25px;
            background: #8b7355;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            transition: background 0.3s ease;
            border: none;
            cursor: pointer;
            font-size: 16px;
            font-family: inherit;
        }
        
        .btn:hover {
            background: #7a6249;
        }
        
        .btn-secondary {
            background: #6c757d;
        }
        
        .btn-secondary:hover {
            background: #5a6268;
        }
        
        .btn-info {
            background: #17a2b8;
        }
        
        .btn-info:hover {
            background: #138496;
        }
        
        .back-btn {
            display: inline-block;
            margin-bottom: 20px;
            color: #8b7355;
            text-decoration: none;
            font-weight: 500;
        }
        
        .back-btn:hover {
            color: #7a6249;
        }
        
        .print-only {
            display: none;
        }
        
        @media print {
            body {
                background: white;
            }
            
            .invoice-container {
                padding: 0;
            }
            
            .invoice {
                box-shadow: none;
                border-radius: 0;
            }
            
            .invoice-actions {
                display: none;
            }
            
            .back-btn {
                display: none;
            }
            
            .print-only {
                display: block;
            }
        }
        
        @media (max-width: 768px) {
            .invoice-info {
                grid-template-columns: 1fr;
                gap: 20px;
            }
            
            .invoice-actions {
                flex-direction: column;
            }
            
            .invoice-body {
                padding: 20px;
            }
            
            .amount-value {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <div class="invoice-container">
        <a href="<c:url value='/payments/history'/>" class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to Payment History
        </a>
        
        <div class="invoice">
            <div class="invoice-header">
                <h1 class="invoice-title">INVOICE</h1>
                <p class="invoice-subtitle">eMotions Wedding Videography</p>
            </div>
            
            <div class="invoice-body">
                <div class="invoice-info">
                    <div class="info-section">
                        <h3>Invoice Details</h3>
                        <div class="info-item">
                            <span class="info-label">Invoice Number:</span>
                            <span class="info-value"><strong>${payment.invoiceNo}</strong></span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Invoice Date:</span>
                            <span class="info-value">${payment.paymentDate}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Status:</span>
                            <span class="info-value">
                                <span class="status-badge status-${payment.status.name().toLowerCase()}">
                                    ${payment.status.name()}
                                </span>
                            </span>
                        </div>
                    </div>
                    
                    <div class="info-section">
                        <h3>Booking Details</h3>
                        <div class="info-item">
                            <span class="info-label">Booking ID:</span>
                            <span class="info-value">#${payment.booking.id}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Event Date:</span>
                            <span class="info-value">${payment.booking.event.eventDate}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Event Time:</span>
                            <span class="info-value">${payment.booking.event.eventTime}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Location:</span>
                            <span class="info-value">${payment.booking.event.location}</span>
                        </div>
                    </div>
                </div>
                
                <div class="payment-details">
                    <h3>Payment Information</h3>
                    <div class="amount-display">
                        <div class="amount-label">Total Amount</div>
                        <div class="amount-value">$${payment.amount}</div>
                    </div>
                    
                    <div class="info-item">
                        <span class="info-label">Payment Method:</span>
                        <span class="info-value">Credit/Debit Card</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Transaction Date:</span>
                        <span class="info-value">${payment.paymentDate}</span>
                    </div>
                </div>
                
                <div class="print-only">
                    <p style="text-align: center; margin-top: 40px; color: #666;">
                        Thank you for choosing eMotions Wedding Videography!<br>
                        For any questions, please contact us at info@emotions.com
                    </p>
                </div>
                
                <div class="invoice-actions">
                    <button onclick="window.print()" class="btn">
                        <i class="fas fa-print"></i> Print Invoice
                    </button>
                    <a href="<c:url value='/payments/history'/>" class="btn btn-secondary">
                        <i class="fas fa-list"></i> Back to History
                    </a>
                    <a href="<c:url value='/bookings'/>" class="btn btn-info">
                        <i class="fas fa-calendar"></i> View Bookings
                    </a>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        // Auto-print functionality (optional)
        // window.onload = function() {
        //     setTimeout(function() {
        //         window.print();
        //     }, 1000);
        // };
    </script>
</body>
</html>
