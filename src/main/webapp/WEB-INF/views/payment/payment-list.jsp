<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment Management - Admin Dashboard</title>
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
        
        .admin-header {
            background: linear-gradient(135deg, #8b7355, #a68b5b);
            color: white;
            padding: 20px 0;
            text-align: center;
        }
        
        .admin-title {
            font-size: 2.5rem;
            margin-bottom: 10px;
            font-weight: 300;
        }
        
        .admin-subtitle {
            font-size: 1.1rem;
            opacity: 0.9;
        }
        
        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 40px 20px;
        }
        
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }
        
        .page-title {
            font-size: 2rem;
            color: #8b7355;
        }
        
        .btn {
            display: inline-block;
            padding: 12px 25px;
            background: #8b7355;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            transition: background 0.3s ease;
        }
        
        .btn:hover {
            background: #7a6249;
        }
        
        .btn-info {
            background: #17a2b8;
        }
        
        .btn-info:hover {
            background: #138496;
        }
        
        .btn-success {
            background: #28a745;
        }
        
        .btn-success:hover {
            background: #218838;
        }
        
        .btn-danger {
            background: #dc3545;
        }
        
        .btn-danger:hover {
            background: #c82333;
        }
        
        .btn-warning {
            background: #ffc107;
            color: #212529;
        }
        
        .btn-warning:hover {
            background: #e0a800;
        }
        
        .alert {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 8px;
            font-weight: 500;
        }
        
        .alert-success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .alert-danger {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .payments-table {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        .table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .table th {
            background: #8b7355;
            color: white;
            padding: 20px;
            text-align: left;
            font-weight: 600;
        }
        
        .table td {
            padding: 20px;
            border-bottom: 1px solid #e0e0e0;
        }
        
        .table tr:hover {
            background: #f8f9fa;
        }
        
        .status-badge {
            display: inline-block;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 12px;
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
        
        .btn-sm {
            padding: 8px 15px;
            font-size: 12px;
        }
        
        .no-payments {
            text-align: center;
            padding: 60px 20px;
            color: #666;
        }
        
        .no-payments i {
            font-size: 4rem;
            color: #ddd;
            margin-bottom: 20px;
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
        
        .amount {
            font-weight: bold;
            color: #8b7355;
        }
        
        .status-form {
            display: inline-block;
        }
        
        .status-select {
            padding: 5px 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 12px;
        }
        
        .update-btn {
            padding: 5px 10px;
            font-size: 12px;
            margin-left: 5px;
        }
        
        @media (max-width: 768px) {
            .payments-table {
                overflow-x: auto;
            }
            
            .table {
                min-width: 800px;
            }
            
            .page-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
        }
    </style>
</head>
<body>
    <div class="admin-header">
        <h1 class="admin-title">Payment Management</h1>
        <p class="admin-subtitle">Manage all payment transactions</p>
    </div>
    
    <div class="container">
        <a href="<c:url value='/admin/dashboard'/>" class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to Admin Dashboard
        </a>
        
        <div class="page-header">
            <h2 class="page-title">All Payments</h2>
            <a href="<c:url value='/payments/stats'/>" class="btn btn-info">
                <i class="fas fa-chart-bar"></i> Payment Statistics
            </a>
        </div>
        
        <c:if test="${not empty success}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> ${success}
            </div>
        </c:if>
        
        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>
        
        <c:choose>
            <c:when test="${not empty payments}">
                <div class="payments-table">
                    <table class="table">
                        <thead>
                            <tr>
                                <th>Invoice No</th>
                                <th>Booking ID</th>
                                <th>Customer</th>
                                <th>Amount</th>
                                <th>Payment Date</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="payment" items="${payments}">
                                <tr>
                                    <td>
                                        <strong>${payment.invoiceNo}</strong>
                                    </td>
                                    <td>#${payment.booking.id}</td>
                                    <td>${payment.booking.client.name}</td>
                                    <td class="amount">$${payment.amount}</td>
                                    <td>${payment.paymentDate}</td>
                                    <td>
                                        <span class="status-badge status-${payment.status.name().toLowerCase()}">
                                            ${payment.status.name()}
                                        </span>
                                    </td>
                                    <td>
                                        <div style="display: flex; gap: 5px; flex-wrap: wrap;">
                                            <a href="<c:url value='/payments/invoice/${payment.id}'/>" 
                                               class="btn btn-info btn-sm">
                                                <i class="fas fa-eye"></i> View
                                            </a>
                                            
                                            <form method="post" action="<c:url value='/payments/update/${payment.id}'/>" 
                                                  class="status-form">
                                                <select name="status" class="status-select">
                                                    <option value="PENDING" ${payment.status.name() == 'PENDING' ? 'selected' : ''}>PENDING</option>
                                                    <option value="PAID" ${payment.status.name() == 'PAID' ? 'selected' : ''}>PAID</option>
                                                    <option value="FAILED" ${payment.status.name() == 'FAILED' ? 'selected' : ''}>FAILED</option>
                                                    <option value="REFUNDED" ${payment.status.name() == 'REFUNDED' ? 'selected' : ''}>REFUNDED</option>
                                                </select>
                                                <button type="submit" class="btn btn-warning btn-sm update-btn">
                                                    <i class="fas fa-save"></i> Update
                                                </button>
                                            </form>
                                            
                                            <form method="post" action="<c:url value='/payments/delete/${payment.id}'/>" 
                                                  class="status-form" 
                                                  onsubmit="return confirm('Are you sure you want to delete this payment? This action cannot be undone.');">
                                                <button type="submit" class="btn btn-danger btn-sm">
                                                    <i class="fas fa-trash"></i> Delete
                                                </button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:when>
            <c:otherwise>
                <div class="no-payments">
                    <i class="fas fa-credit-card"></i>
                    <h3>No Payments Found</h3>
                    <p>There are no payments in the system yet.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
