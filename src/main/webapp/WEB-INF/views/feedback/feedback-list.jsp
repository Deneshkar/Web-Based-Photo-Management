<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Feedback & Reviews - eMotions</title>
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
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 40px 20px;
        }
        
        .header {
            text-align: center;
            margin-bottom: 40px;
        }
        
        .header h1 {
            color: #8b7355;
            font-size: 2.5rem;
            margin-bottom: 10px;
            font-weight: 300;
        }
        
        .header p {
            color: #666;
            font-size: 1.1rem;
        }
        
        .actions {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }
        
        .btn {
            padding: 12px 25px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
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
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(139, 115, 85, 0.3);
        }
        
        .btn-secondary {
            background-color: #f8f9fa;
            color: #666;
            border: 2px solid #e8d5c4;
        }
        
        .btn-secondary:hover {
            background-color: #e8d5c4;
            color: #8b7355;
        }
        
        .btn-danger {
            background-color: #dc3545;
            color: #fff;
            font-size: 14px;
            padding: 8px 15px;
        }
        
        .btn-danger:hover {
            background-color: #c82333;
        }
        
        .btn-warning {
            background-color: #ffc107;
            color: #212529;
            font-size: 14px;
            padding: 8px 15px;
        }
        
        .btn-warning:hover {
            background-color: #e0a800;
        }
        
        .feedback-grid {
            display: grid;
            gap: 25px;
        }
        
        .feedback-card {
            background: #fff;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .feedback-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }
        
        .feedback-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
            flex-wrap: wrap;
            gap: 10px;
        }
        
        .client-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .client-avatar {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, #8b7355, #a68b5b);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-weight: bold;
            font-size: 16px;
        }
        
        .client-details h3 {
            color: #8b7355;
            font-size: 1.1rem;
            margin-bottom: 2px;
        }
        
        .client-details p {
            color: #666;
            font-size: 0.9rem;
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
            font-size: 16px;
        }
        
        .star.empty {
            color: #ddd;
        }
        
        .rating-number {
            color: #8b7355;
            font-weight: bold;
            margin-left: 5px;
        }
        
        .event-info {
            background-color: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 15px;
            border-left: 4px solid #8b7355;
        }
        
        .event-info h4 {
            color: #8b7355;
            margin-bottom: 5px;
            font-size: 1rem;
        }
        
        .event-info p {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 3px;
        }
        
        .feedback-comment {
            color: #555;
            font-style: italic;
            margin-bottom: 15px;
            line-height: 1.5;
        }
        
        .feedback-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 15px;
            border-top: 1px solid #e8d5c4;
            flex-wrap: wrap;
            gap: 10px;
        }
        
        .feedback-date {
            color: #999;
            font-size: 0.9rem;
        }
        
        .feedback-actions {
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
        
        .stats-bar {
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            text-align: center;
        }
        
        .stat-item h3 {
            color: #8b7355;
            font-size: 2rem;
            margin-bottom: 5px;
        }
        
        .stat-item p {
            color: #666;
            font-size: 0.9rem;
        }
        
        @media (max-width: 768px) {
            .container {
                padding: 20px 15px;
            }
            
            .header h1 {
                font-size: 2rem;
            }
            
            .actions {
                flex-direction: column;
                align-items: center;
            }
            
            .feedback-header {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .feedback-meta {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .feedback-actions {
                width: 100%;
                justify-content: flex-start;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>
                <c:choose>
                    <c:when test="${isMyFeedback}">
                        <i class="fas fa-user"></i> My Feedback
                    </c:when>
                    <c:when test="${not empty eventId}">
                        <i class="fas fa-calendar-alt"></i> Event Feedback
                    </c:when>
                    <c:otherwise>
                        <i class="fas fa-star"></i> Customer Reviews
                    </c:otherwise>
                </c:choose>
            </h1>
            <p>
                <c:choose>
                    <c:when test="${isMyFeedback}">
                        Manage your feedback and reviews
                    </c:when>
                    <c:when test="${not empty eventId}">
                        Reviews for this specific event
                    </c:when>
                    <c:otherwise>
                        See what our customers are saying about us
                    </c:otherwise>
                </c:choose>
            </p>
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

        <div class="actions">
            <a href="<c:url value='/feedback/add'/>" class="btn btn-primary">
                <i class="fas fa-plus"></i> Add New Feedback
            </a>
            <c:if test="${not isMyFeedback}">
                <a href="<c:url value='/feedback/my'/>" class="btn btn-secondary">
                    <i class="fas fa-user"></i> My Feedback
                </a>
            </c:if>
            <c:if test="${isMyFeedback}">
                <a href="<c:url value='/feedback/all'/>" class="btn btn-secondary">
                    <i class="fas fa-list"></i> All Feedback
                </a>
            </c:if>
            <a href="<c:url value='/'/>" class="btn btn-secondary">
                <i class="fas fa-home"></i> Home
            </a>
        </div>

        <c:choose>
            <c:when test="${not empty feedbacks}">
                <c:if test="${not isMyFeedback && empty eventId}">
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
                        </div>
                    </div>
                </c:if>

                <div class="feedback-grid">
                    <c:forEach var="feedback" items="${feedbacks}">
                        <div class="feedback-card">
                            <div class="feedback-header">
                                <div class="client-info">
                                    <div class="client-avatar">
                                        ${feedback.client.name.charAt(0)}
                                    </div>
                                    <div class="client-details">
                                        <h3>${feedback.client.name}</h3>
                                        <p>${feedback.client.email}</p>
                                    </div>
                                </div>
                                <div class="rating-display">
                                    <div class="stars">
                                        <c:forEach begin="1" end="5" var="i">
                                            <i class="fas fa-star star <c:if test="${i > feedback.rating}">empty</c:if>"></i>
                                        </c:forEach>
                                    </div>
                                    <span class="rating-number">${feedback.rating}/5</span>
                                </div>
                            </div>

                            <div class="event-info">
                                <h4><i class="fas fa-calendar-alt"></i> ${feedback.event.name}</h4>
                                <p><strong>Date:</strong> ${feedback.event.eventDate}</p>
                                <c:if test="${not empty feedback.event.location}">
                                    <p><strong>Location:</strong> ${feedback.event.location}</p>
                                </c:if>
                            </div>

                            <c:if test="${not empty feedback.comment}">
                                <div class="feedback-comment">
                                    "${feedback.comment}"
                                </div>
                            </c:if>

                            <div class="feedback-meta">
                                <div class="feedback-date">
                                    <i class="fas fa-clock"></i> 
                                    ${feedback.createdDate}
                                </div>
                                <c:if test="${user.id == feedback.client.id || user.role == 'ADMIN'}">
                                    <div class="feedback-actions">
                                        <a href="<c:url value='/feedback/edit/${feedback.id}'/>" class="btn btn-warning">
                                            <i class="fas fa-edit"></i> Edit
                                        </a>
                                        <form method="post" action="<c:url value='/feedback/delete/${feedback.id}'/>" 
                                              style="display: inline;" 
                                              onsubmit="return confirm('Are you sure you want to delete this feedback?')">
                                            <button type="submit" class="btn btn-danger">
                                                <i class="fas fa-trash"></i> Delete
                                            </button>
                                        </form>
                                    </div>
                                </c:if>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <i class="fas fa-comment-slash"></i>
                    <h3>No Feedback Yet</h3>
                    <p>
                        <c:choose>
                            <c:when test="${isMyFeedback}">
                                You haven't submitted any feedback yet. Share your experience with us!
                            </c:when>
                            <c:when test="${not empty eventId}">
                                No reviews have been submitted for this event yet.
                            </c:when>
                            <c:otherwise>
                                Be the first to share your experience with us!
                            </c:otherwise>
                        </c:choose>
                    </p>
                    <a href="<c:url value='/feedback/add'/>" class="btn btn-primary" style="margin-top: 20px;">
                        <i class="fas fa-plus"></i> Add Feedback
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <script>
        // Add some interactive effects
        document.addEventListener('DOMContentLoaded', function() {
            // Animate cards on scroll
            const cards = document.querySelectorAll('.feedback-card');
            
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = '1';
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            }, { threshold: 0.1 });

            cards.forEach(card => {
                card.style.opacity = '0';
                card.style.transform = 'translateY(20px)';
                card.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
                observer.observe(card);
            });
        });
    </script>
</body>
</html>
