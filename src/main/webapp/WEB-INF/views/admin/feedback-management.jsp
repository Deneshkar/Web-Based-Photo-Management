<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Feedback Management - Admin Dashboard</title>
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
            line-height: 1.6;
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
        
        .breadcrumb {
            background: white;
            padding: 15px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        
        .breadcrumb a {
            color: #8b7355;
            text-decoration: none;
        }
        
        .breadcrumb a:hover {
            text-decoration: underline;
        }
        
        .page-header {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            margin-bottom: 30px;
            text-align: center;
        }
        
        .page-title {
            color: #8b7355;
            font-size: 2rem;
            margin-bottom: 10px;
        }
        
        .page-subtitle {
            color: #666;
            font-size: 1.1rem;
        }
        
        .stats-bar {
            background: white;
            padding: 25px;
            border-radius: 15px;
            margin-bottom: 30px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            text-align: center;
        }
        
        .stat-item h3 {
            color: #8b7355;
            font-size: 2.5rem;
            margin-bottom: 5px;
        }
        
        .stat-item p {
            color: #666;
            font-size: 0.9rem;
        }
        
        .feedback-table-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        .table-header {
            background: #8b7355;
            color: white;
            padding: 20px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .table-title {
            font-size: 1.3rem;
            font-weight: 500;
        }
        
        .table-actions {
            display: flex;
            gap: 10px;
        }
        
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
            text-align: center;
        }
        
        .btn-primary {
            background-color: #8b7355;
            color: #fff;
        }
        
        .btn-primary:hover {
            background-color: #7a6249;
        }
        
        .btn-danger {
            background-color: #dc3545;
            color: #fff;
        }
        
        .btn-danger:hover {
            background-color: #c82333;
        }
        
        .btn-secondary {
            background-color: #6c757d;
            color: #fff;
        }
        
        .btn-secondary:hover {
            background-color: #5a6268;
        }
        
        .feedback-table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .feedback-table th,
        .feedback-table td {
            padding: 15px 20px;
            text-align: left;
            border-bottom: 1px solid #e8d5c4;
        }
        
        .feedback-table th {
            background-color: #f8f9fa;
            font-weight: 600;
            color: #8b7355;
        }
        
        .feedback-table tr:hover {
            background-color: #f8f9fa;
        }
        
        .client-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .client-avatar {
            width: 35px;
            height: 35px;
            background: linear-gradient(135deg, #8b7355, #a68b5b);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-weight: bold;
            font-size: 14px;
        }
        
        .client-details h4 {
            color: #333;
            font-size: 0.95rem;
            margin-bottom: 2px;
        }
        
        .client-details p {
            color: #666;
            font-size: 0.85rem;
        }
        
        .rating-display {
            display: flex;
            align-items: center;
            gap: 5px;
        }
        
        .stars {
            display: flex;
            gap: 2px;
        }
        
        .star {
            color: #ffd700;
            font-size: 14px;
        }
        
        .star.empty {
            color: #ddd;
        }
        
        .rating-number {
            color: #8b7355;
            font-weight: bold;
            margin-left: 5px;
            font-size: 0.9rem;
        }
        
        .event-info {
            max-width: 200px;
        }
        
        .event-name {
            color: #8b7355;
            font-weight: 500;
            margin-bottom: 3px;
        }
        
        .event-date {
            color: #666;
            font-size: 0.85rem;
        }
        
        .comment-cell {
            max-width: 300px;
            word-wrap: break-word;
        }
        
        .comment-text {
            color: #555;
            font-style: italic;
            font-size: 0.9rem;
            line-height: 1.4;
        }
        
        .date-cell {
            color: #666;
            font-size: 0.9rem;
        }
        
        .actions-cell {
            display: flex;
            gap: 8px;
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #666;
        }
        
        .empty-state i {
            font-size: 4rem;
            color: #ddd;
            margin-bottom: 20px;
        }
        
        .empty-state h3 {
            color: #8b7355;
            margin-bottom: 10px;
            font-size: 1.5rem;
        }
        
        .alert {
            padding: 15px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-weight: 500;
        }
        
        .alert-success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .alert-error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        @media (max-width: 768px) {
            .container {
                padding: 20px 10px;
            }
            
            .feedback-table-container {
                overflow-x: auto;
            }
            
            .feedback-table {
                min-width: 800px;
            }
            
            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }
    </style>
</head>
<body>
    <div class="admin-header">
        <h1 class="admin-title">Admin Dashboard</h1>
        <p class="admin-subtitle">eMotions Wedding Videography Management</p>
    </div>
    
    <div class="container">
        <div class="breadcrumb">
            <a href="<c:url value='/admin/dashboard'/>">Admin Dashboard</a> > Feedback Management
        </div>
        
        <div class="page-header">
            <h2 class="page-title">
                <i class="fas fa-star"></i> Feedback Management
            </h2>
            <p class="page-subtitle">View and manage all customer feedback and reviews</p>
        </div>

        <c:if test="${not empty success}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> ${success}
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>

        <c:choose>
            <c:when test="${not empty feedbacks}">
                <div class="stats-bar">
                    <div class="stats-grid">
                        <div class="stat-item">
                            <h3>${feedbacks.size()}</h3>
                            <p>Total Reviews</p>
                        </div>
                        <div class="stat-item">
                            <h3>
                                <c:set var="totalRating" value="0" />
                                <c:set var="count" value="0" />
                                <c:forEach var="feedback" items="${feedbacks}">
                                    <c:set var="totalRating" value="${totalRating + feedback.rating}" />
                                    <c:set var="count" value="${count + 1}" />
                                </c:forEach>
                                <fmt:formatNumber value="${count > 0 ? totalRating / count : 0}" 
                                    maxFractionDigits="1"/>
                            </h3>
                            <p>Average Rating</p>
                        </div>
                        <div class="stat-item">
                            <h3>5</h3>
                            <p>Highest Rating</p>
                        </div>
                        <div class="stat-item">
                            <h3>
                                <c:set var="fiveStarCount" value="0" />
                                <c:forEach var="feedback" items="${feedbacks}">
                                    <c:if test="${feedback.rating == 5}">
                                        <c:set var="fiveStarCount" value="${fiveStarCount + 1}" />
                                    </c:if>
                                </c:forEach>
                                ${fiveStarCount}
                            </h3>
                            <p>5-Star Reviews</p>
                        </div>
                    </div>
                </div>

                <div class="feedback-table-container">
                    <div class="table-header">
                        <h3 class="table-title">All Customer Feedback</h3>
                        <div class="table-actions">
                            <a href="<c:url value='/admin/dashboard'/>" class="btn btn-secondary">
                                <i class="fas fa-arrow-left"></i> Back to Dashboard
                            </a>
                        </div>
                    </div>
                    
                    <table class="feedback-table">
                        <thead>
                            <tr>
                                <th>Client</th>
                                <th>Event</th>
                                <th>Rating</th>
                                <th>Comment</th>
                                <th>Date</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="feedback" items="${feedbacks}">
                                <tr>
                                    <td>
                                        <div class="client-info">
                                            <div class="client-avatar">
                                                ${feedback.client.name.charAt(0)}
                                            </div>
                                            <div class="client-details">
                                                <h4>${feedback.client.name}</h4>
                                                <p>${feedback.client.email}</p>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="event-info">
                                            <div class="event-name">${feedback.event.name}</div>
                                            <div class="event-date">
                                                ${feedback.event.eventDate}
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="rating-display">
                                            <div class="stars">
                                                <c:forEach begin="1" end="5" var="i">
                                                    <i class="fas fa-star star <c:if test="${i > feedback.rating}">empty</c:if>"></i>
                                                </c:forEach>
                                            </div>
                                            <span class="rating-number">${feedback.rating}/5</span>
                                        </div>
                                    </td>
                                    <td class="comment-cell">
                                        <c:choose>
                                            <c:when test="${not empty feedback.comment}">
                                                <div class="comment-text">"${feedback.comment}"</div>
                                            </c:when>
                                            <c:otherwise>
                                                <span style="color: #999; font-style: italic;">No comment</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="date-cell">
                                        ${feedback.createdDate}
                                    </td>
                                    <td class="actions-cell">
                                        <form method="post" action="<c:url value='/admin/feedback/delete/${feedback.id}'/>" 
                                              style="display: inline;" 
                                              onsubmit="return confirm('Are you sure you want to delete this feedback? This action cannot be undone.')">
                                            <button type="submit" class="btn btn-danger">
                                                <i class="fas fa-trash"></i> Delete
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <i class="fas fa-comment-slash"></i>
                    <h3>No Feedback Available</h3>
                    <p>There are no customer feedback entries to display at this time.</p>
                    <a href="<c:url value='/admin/dashboard'/>" class="btn btn-primary" style="margin-top: 20px;">
                        <i class="fas fa-arrow-left"></i> Back to Dashboard
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <script>
        // Add confirmation for delete actions
        document.addEventListener('DOMContentLoaded', function() {
            const deleteForms = document.querySelectorAll('form[action*="/delete/"]');
            deleteForms.forEach(form => {
                form.addEventListener('submit', function(e) {
                    if (!confirm('Are you sure you want to delete this feedback? This action cannot be undone.')) {
                        e.preventDefault();
                    }
                });
            });
        });
    </script>
</body>
</html>
