<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment Statistics - Admin Dashboard</title>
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
            max-width: 1200px;
            margin: 0 auto;
            padding: 40px 20px;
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
        
        .page-header {
            text-align: center;
            margin-bottom: 40px;
        }
        
        .page-title {
            font-size: 2rem;
            color: #8b7355;
            margin-bottom: 10px;
        }
        
        .page-subtitle {
            color: #666;
            font-size: 1.1rem;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }
        
        .stat-card {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }
        
        .stat-icon {
            font-size: 3rem;
            margin-bottom: 15px;
        }
        
        .stat-icon.pending {
            color: #ffc107;
        }
        
        .stat-icon.paid {
            color: #28a745;
        }
        
        .stat-icon.failed {
            color: #dc3545;
        }
        
        .stat-icon.refunded {
            color: #17a2b8;
        }
        
        .stat-icon.total {
            color: #8b7355;
        }
        
        .stat-number {
            font-size: 2.5rem;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }
        
        .stat-label {
            color: #666;
            font-size: 1rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .chart-container {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        
        .chart-title {
            font-size: 1.5rem;
            color: #8b7355;
            margin-bottom: 20px;
            text-align: center;
        }
        
        .chart-placeholder {
            height: 300px;
            background: #f8f9fa;
            border: 2px dashed #dee2e6;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #6c757d;
            font-size: 1.1rem;
        }
        
        .actions {
            text-align: center;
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
            margin: 0 10px;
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
        
        @media (max-width: 768px) {
            .container {
                padding: 20px 10px;
            }
            
            .stats-grid {
                grid-template-columns: 1fr;
            }
            
            .actions {
                display: flex;
                flex-direction: column;
                gap: 10px;
            }
            
            .btn {
                margin: 0;
            }
        }
    </style>
</head>
<body>
    <div class="admin-header">
        <h1 class="admin-title">Payment Statistics</h1>
        <p class="admin-subtitle">eMotions Wedding Videography Management</p>
    </div>
    
    <div class="container">
        <a href="<c:url value='/admin/dashboard'/>" class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to Admin Dashboard
        </a>
        
        <div class="page-header">
            <h2 class="page-title">
                <i class="fas fa-chart-bar"></i> Payment Analytics
            </h2>
            <p class="page-subtitle">Overview of all payment transactions and revenue</p>
        </div>
        
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon pending">
                    <i class="fas fa-clock"></i>
                </div>
                <div class="stat-number">${pendingCount}</div>
                <div class="stat-label">Pending Payments</div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon paid">
                    <i class="fas fa-check-circle"></i>
                </div>
                <div class="stat-number">${paidCount}</div>
                <div class="stat-label">Paid Payments</div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon failed">
                    <i class="fas fa-times-circle"></i>
                </div>
                <div class="stat-number">${failedCount}</div>
                <div class="stat-label">Failed Payments</div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon refunded">
                    <i class="fas fa-undo"></i>
                </div>
                <div class="stat-number">${refundedCount}</div>
                <div class="stat-label">Refunded Payments</div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon total">
                    <i class="fas fa-dollar-sign"></i>
                </div>
                <div class="stat-number">
                    <fmt:formatNumber value="${totalPaid}" type="currency" currencySymbol="$" maxFractionDigits="0"/>
                </div>
                <div class="stat-label">Total Revenue</div>
            </div>
        </div>
        
        <div class="chart-container">
            <h3 class="chart-title">Payment Status Distribution</h3>
            <div class="chart-placeholder">
                <div>
                    <i class="fas fa-chart-pie" style="font-size: 3rem; margin-bottom: 15px; display: block;"></i>
                    <p>Payment Status Chart</p>
                    <p style="font-size: 0.9rem; margin-top: 10px;">
                        Pending: ${pendingCount} | Paid: ${paidCount} | Failed: ${failedCount} | Refunded: ${refundedCount}
                    </p>
                </div>
            </div>
        </div>
        
        <div class="actions">
            <a href="<c:url value='/payments/manage'/>" class="btn">
                <i class="fas fa-list"></i> Manage Payments
            </a>
            <a href="<c:url value='/admin/dashboard'/>" class="btn btn-secondary">
                <i class="fas fa-home"></i> Admin Dashboard
            </a>
        </div>
    </div>
</body>
</html>
