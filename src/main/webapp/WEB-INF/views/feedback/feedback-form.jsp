<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Feedback Form - eMotions</title>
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
            max-width: 800px;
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
        
        .form-container {
            background: #fff;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        
        .form-group {
            margin-bottom: 25px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #8b7355;
            font-weight: 500;
            font-size: 1.1rem;
        }
        
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e8d5c4;
            border-radius: 8px;
            font-size: 16px;
            font-family: inherit;
            transition: border-color 0.3s ease;
        }
        
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #8b7355;
        }
        
        .form-group textarea {
            min-height: 120px;
            resize: vertical;
        }
        
        .rating-group {
            display: flex;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }
        
        .rating-stars {
            display: flex;
            gap: 5px;
        }
        
        .star {
            font-size: 24px;
            color: #ddd;
            cursor: pointer;
            transition: color 0.2s ease;
        }
        
        .star:hover,
        .star.active {
            color: #ffd700;
        }
        
        .rating-input {
            display: none;
        }
        
        .rating-text {
            color: #666;
            font-size: 14px;
            margin-left: 10px;
        }
        
        .button-group {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
        }
        
        .btn {
            padding: 12px 30px;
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
        
        .event-info {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 25px;
            border-left: 4px solid #8b7355;
        }
        
        .event-info h3 {
            color: #8b7355;
            margin-bottom: 10px;
        }
        
        .event-info p {
            color: #666;
            margin-bottom: 5px;
        }
        
        .required {
            color: #dc3545;
        }
        
        @media (max-width: 768px) {
            .container {
                padding: 20px 15px;
            }
            
            .form-container {
                padding: 25px;
            }
            
            .header h1 {
                font-size: 2rem;
            }
            
            .rating-group {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .button-group {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>
                <c:choose>
                    <c:when test="${not empty feedback.id}">
                        <i class="fas fa-edit"></i> Edit Feedback
                    </c:when>
                    <c:otherwise>
                        <i class="fas fa-star"></i> Share Your Experience
                    </c:otherwise>
                </c:choose>
            </h1>
            <p>Your feedback helps us improve our services</p>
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

        <div class="form-container">
            <c:if test="${not empty eventId && not hasReviewed}">
                <div class="event-info">
                    <h3><i class="fas fa-calendar-alt"></i> Event Information</h3>
                    <c:forEach var="event" items="${events}">
                        <c:if test="${event.id == eventId}">
                            <p><strong>Event:</strong> ${event.name}</p>
                            <p><strong>Date:</strong> ${event.eventDate}</p>
                            <c:if test="${not empty event.location}">
                                <p><strong>Location:</strong> ${event.location}</p>
                            </c:if>
                        </c:if>
                    </c:forEach>
                </div>
            </c:if>

            <form method="post" action="<c:choose><c:when test="${not empty feedback.id}"><c:url value='/feedback/edit/${feedback.id}'/></c:when><c:otherwise><c:url value='/feedback/add'/></c:otherwise></c:choose>">
                
                <c:if test="${empty feedback.id}">
                    <div class="form-group">
                        <label for="eventId">Select Event <span class="required">*</span></label>
                        <select name="eventId" id="eventId" required>
                            <option value="">Choose an event...</option>
                            <c:forEach var="event" items="${events}">
                                <option value="${event.id}" 
                                    <c:if test="${eventId == event.id}">selected</c:if>>
                                    ${event.name} - ${event.eventDate}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                </c:if>

                <div class="form-group">
                    <label>Rating <span class="required">*</span></label>
                    <div class="rating-group">
                        <div class="rating-stars" id="ratingStars">
                            <span class="star" data-rating="1"><i class="fas fa-star"></i></span>
                            <span class="star" data-rating="2"><i class="fas fa-star"></i></span>
                            <span class="star" data-rating="3"><i class="fas fa-star"></i></span>
                            <span class="star" data-rating="4"><i class="fas fa-star"></i></span>
                            <span class="star" data-rating="5"><i class="fas fa-star"></i></span>
                        </div>
                        <input type="hidden" name="rating" id="ratingInput" value="${feedback.rating}" required>
                        <span class="rating-text" id="ratingText">Click stars to rate</span>
                    </div>
                </div>

                <div class="form-group">
                    <label for="comment">Comments</label>
                    <textarea name="comment" id="comment" placeholder="Share your experience, suggestions, or any additional comments...">${feedback.comment}</textarea>
                </div>

                <div class="button-group">
                    <button type="submit" class="btn btn-primary">
                        <c:choose>
                            <c:when test="${not empty feedback.id}">
                                <i class="fas fa-save"></i> Update Feedback
                            </c:when>
                            <c:otherwise>
                                <i class="fas fa-paper-plane"></i> Submit Feedback
                            </c:otherwise>
                        </c:choose>
                    </button>
                    <a href="<c:url value='/feedback/all'/>" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i> Back to Feedback
                    </a>
                </div>
            </form>
        </div>
    </div>

    <script>
        // Rating stars functionality
        const stars = document.querySelectorAll('.star');
        const ratingInput = document.getElementById('ratingInput');
        const ratingText = document.getElementById('ratingText');
        
        const ratingTexts = {
            1: 'Poor',
            2: 'Fair', 
            3: 'Good',
            4: 'Very Good',
            5: 'Excellent'
        };

        // Initialize rating if editing existing feedback
        const initialRating = ratingInput.value;
        if (initialRating) {
            setRating(parseInt(initialRating));
        }

        stars.forEach((star, index) => {
            star.addEventListener('click', () => {
                setRating(index + 1);
            });

            star.addEventListener('mouseenter', () => {
                highlightStars(index + 1);
            });
        });

        document.getElementById('ratingStars').addEventListener('mouseleave', () => {
            const currentRating = parseInt(ratingInput.value) || 0;
            highlightStars(currentRating);
        });

        function setRating(rating) {
            ratingInput.value = rating;
            ratingText.textContent = ratingTexts[rating];
            highlightStars(rating);
        }

        function highlightStars(rating) {
            stars.forEach((star, index) => {
                if (index < rating) {
                    star.classList.add('active');
                } else {
                    star.classList.remove('active');
                }
            });
        }

        // Form validation
        document.querySelector('form').addEventListener('submit', function(e) {
            const rating = ratingInput.value;
            const eventId = document.getElementById('eventId');
            
            if (!rating) {
                e.preventDefault();
                alert('Please select a rating');
                return;
            }
            
            if (eventId && !eventId.value) {
                e.preventDefault();
                alert('Please select an event');
                return;
            }
        });
    </script>
</body>
</html>
