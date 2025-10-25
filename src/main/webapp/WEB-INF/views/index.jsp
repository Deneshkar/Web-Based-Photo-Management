<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>eMotions - Cinematic Wedding Videography</title>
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
            overflow-x: hidden;
        }
        
        /* Navigation */
        .navbar {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            z-index: 1000;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 50px;
            background: rgba(245, 243, 240, 0.95);
            backdrop-filter: blur(10px);
            transition: all 0.3s ease;
        }
        
        .navbar.scrolled {
            background: rgba(245, 243, 240, 0.98);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
        }
        
        .logo {
            font-size: 24px;
            font-weight: bold;
            color: #8b7355;
            text-decoration: none;
            font-family: 'Georgia', serif;
        }
        
        .nav-menu {
            display: flex;
            gap: 40px;
            align-items: center;
        }
        
        .nav-link {
            color: #666;
            text-decoration: none;
            font-size: 16px;
            transition: color 0.3s ease;
            position: relative;
        }
        
        .nav-link:hover {
            color: #8b7355;
        }
        
        .nav-link::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 0;
            height: 2px;
            background-color: #8b7355;
            transition: width 0.3s ease;
        }
        
        .nav-link:hover::after {
            width: 100%;
        }
        
        .login-btn {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #666;
            text-decoration: none;
            font-size: 16px;
            transition: color 0.3s ease;
        }
        
        .login-btn:hover {
            color: #8b7355;
        }
        
        /* Social Sidebar */
        .social-sidebar {
            position: fixed;
            left: 30px;
            top: 50%;
            transform: translateY(-50%);
            z-index: 500;
            display: flex;
            flex-direction: column;
            gap: 20px;
        }
        
        .contact-text {
            writing-mode: vertical-rl;
            text-orientation: mixed;
            color: #8b7355;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 20px;
            letter-spacing: 2px;
        }
        
        .social-link {
            color: #666;
            font-size: 18px;
            transition: all 0.3s ease;
            padding: 8px;
        }
        
        .social-link:hover {
            color: #8b7355;
            transform: scale(1.2);
        }
        
        /* Main Content */
        .main-content {
            margin-top: 80px;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 0 100px 0 150px;
        }
        
        .hero-section {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
            align-items: center;
            max-width: 1400px;
            width: 100%;
            min-height: 600px;
        }
        
        .hero-text {
            padding-right: 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: flex-start;
        }
        
        .hero-title {
            font-size: 4.5rem;
            line-height: 1.1;
            color: #333;
            margin-bottom: 30px;
            font-weight: 300;
            text-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .hero-tagline {
            font-size: 1.2rem;
            color: #666;
            margin-bottom: 40px;
            line-height: 1.6;
            max-width: 500px;
        }
        
        .hero-cta-button {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 15px 30px;
            background: #8b7355;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 500;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(139, 115, 85, 0.3);
        }
        
        .hero-cta-button:hover {
            background: #7a6249;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(139, 115, 85, 0.4);
        }
        
        .hero-cta-button i {
            font-size: 18px;
        }
        
        .hero-title span {
            display: block;
        }
        
        .hero-image {
            position: relative;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
            transition: transform 0.3s ease;
        }
        
        .hero-image:hover {
            transform: translateY(-10px);
        }
        
        .hero-image img {
            width: 100%;
            height: 600px;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        
        .hero-image:hover img {
            transform: scale(1.05);
        }
        
        /* Bottom Section */
        .bottom-section {
            position: absolute;
            bottom: 0;
            right: 0;
            padding: 60px 100px;
            text-align: right;
        }
        
        .tagline {
            font-size: 2rem;
            color: #333;
            margin-bottom: 30px;
            font-weight: 300;
            line-height: 1.3;
        }
        
        .cta-button {
            display: inline-block;
            padding: 15px 40px;
            border: 2px solid #8b7355;
            color: #8b7355;
            text-decoration: none;
            font-size: 16px;
            font-weight: 500;
            transition: all 0.3s ease;
            background: transparent;
            cursor: pointer;
        }
        
        .cta-button:hover {
            background-color: #8b7355;
            color: #fff;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(139, 115, 85, 0.3);
        }
        
        /* Placeholder Image */
        .placeholder-image {
            width: 100%;
            height: 600px;
            background: linear-gradient(135deg, 
                rgba(245, 243, 240, 0.9), 
                rgba(139, 115, 85, 0.1)),
                url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><rect width="100" height="100" fill="%23f5f3f0"/><circle cx="30" cy="40" r="15" fill="%23e8d5c4" opacity="0.7"/><circle cx="70" cy="60" r="20" fill="%23d4c4a8" opacity="0.5"/><path d="M20,80 Q50,60 80,80" stroke="%23c4b5a0" stroke-width="3" fill="none" opacity="0.6"/></svg>');
            background-size: cover;
            background-position: center;
            border-radius: 20px;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .placeholder-overlay {
            position: absolute;
            inset: 0;
            background: linear-gradient(45deg, 
                rgba(139, 115, 85, 0.1), 
                rgba(245, 243, 240, 0.3));
            border-radius: 20px;
        }
        
        .placeholder-content {
            text-align: center;
            z-index: 2;
            color: #8b7355;
            font-style: italic;
            font-size: 18px;
        }
        
        /* Hero Photo Gallery Styles */
        .hero-photo-gallery {
            width: 100%;
            height: 500px;
            position: relative;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            max-width: 100%;
        }
        
        .hero-photo {
            position: absolute;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
            transition: all 0.3s ease;
        }
        
        .hero-photo img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.3s ease;
        }
        
        .hero-photo:hover img {
            transform: scale(1.05);
        }
        
        .main-photo {
            width: 65%;
            height: 100%;
            top: 0;
            left: 0;
            z-index: 3;
        }
        
        .secondary-photo-1 {
            width: 30%;
            height: 40%;
            top: 0;
            right: 0;
            z-index: 2;
        }
        
        .secondary-photo-2 {
            width: 30%;
            height: 55%;
            bottom: 0;
            right: 0;
            z-index: 2;
        }
        
        .secondary-photo-3 {
            width: 20%;
            height: 25%;
            top: 50%;
            left: 70%;
            transform: translateY(-50%);
            z-index: 1;
        }
        
        .photo-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: linear-gradient(transparent, rgba(0,0,0,0.8));
            color: white;
            padding: 40px 30px 30px;
            z-index: 4;
        }
        
        .photo-overlay h3 {
            font-size: 28px;
            font-weight: 300;
            margin-bottom: 10px;
            line-height: 1.2;
        }
        
        .photo-overlay p {
            font-size: 16px;
            margin-bottom: 20px;
            opacity: 0.9;
            line-height: 1.4;
        }
        
        .photo-overlay .cta-button {
            background: rgba(255,255,255,0.2);
            border: 2px solid rgba(255,255,255,0.8);
            color: white;
            backdrop-filter: blur(10px);
        }
        
        .photo-overlay .cta-button:hover {
            background: rgba(255,255,255,0.9);
            color: #8b7355;
            border-color: white;
        }
        
        /* Responsive adjustments */
        @media (max-width: 768px) {
            .hero-photo-gallery {
                height: 350px;
            }
            
            .main-photo {
                width: 100%;
                height: 70%;
            }
            
            .secondary-photo-1,
            .secondary-photo-2,
            .secondary-photo-3 {
                width: 28%;
                height: 28%;
            }
            
            .secondary-photo-1 {
                top: 0;
                right: 0;
            }
            
            .secondary-photo-2 {
                bottom: 0;
                right: 0;
            }
            
            .secondary-photo-3 {
                bottom: 0;
                left: 0;
                transform: none;
            }
            
            .photo-overlay {
                padding: 15px 10px 10px;
            }
            
            .photo-overlay h3 {
                font-size: 18px;
            }
            
            .photo-overlay p {
                font-size: 12px;
            }
        }
        
        /* Photo Gallery Section */
        .photo-gallery-section {
            padding: 80px 0;
            background: #f8f9fa;
            margin: 60px 0;
        }
        
        .gallery-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 100px 0 150px;
        }
        
        .gallery-header {
            text-align: center;
            margin-bottom: 50px;
        }
        
        .gallery-title {
            font-size: 2.5rem;
            color: #8b7355;
            margin-bottom: 20px;
            font-weight: 300;
        }
        
        .gallery-subtitle {
            font-size: 1.1rem;
            color: #666;
            margin-bottom: 30px;
        }
        
        .gallery-preview {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }
        
        .gallery-item {
            background: #fff;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        
        .gallery-item:hover {
            transform: translateY(-5px);
        }
        
        .gallery-image {
            width: 100%;
            height: 200px;
            background: linear-gradient(135deg, #f5f3f0, #e8d5c4);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #8b7355;
            font-size: 48px;
        }
        
        .gallery-info {
            padding: 15px;
        }
        
        .gallery-item-title {
            font-weight: bold;
            color: #8b7355;
            margin-bottom: 5px;
        }
        
        .gallery-item-meta {
            font-size: 12px;
            color: #666;
        }
        
        .gallery-cta {
            text-align: center;
        }
        
        .gallery-btn {
            display: inline-block;
            padding: 15px 30px;
            background: #8b7355;
            color: #fff;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 500;
            transition: background 0.3s ease;
        }
        
        .gallery-btn:hover {
            background: #7a6249;
        }
        
        /* Responsive Design */
        @media (max-width: 1200px) {
            .main-content {
                padding: 0 50px 0 100px;
            }
            
            .hero-section {
                gap: 40px;
            }
            
            .hero-title {
                font-size: 3.5rem;
            }
            
            .gallery-container {
                padding: 0 50px 0 100px;
            }
        }
        
        @media (max-width: 768px) {
            .navbar {
                padding: 15px 30px;
            }
            
            .nav-menu {
                gap: 20px;
            }
            
            .nav-link {
                font-size: 14px;
            }
            
            .social-sidebar {
                display: none;
            }
            
            .main-content {
                margin-top: 70px;
                padding: 20px;
            }
            
            .hero-section {
                grid-template-columns: 1fr;
                gap: 30px;
                text-align: center;
                min-height: auto;
            }
            
            .hero-text {
                padding-right: 0;
                order: 2;
            }
            
            .gallery-container {
                padding: 0 20px;
            }
            
            .gallery-title {
                font-size: 2rem;
            }
            
            .gallery-preview {
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 15px;
            }
            
            .hero-image {
                order: 1;
            }
            
            .hero-title {
                font-size: 2.5rem;
                margin-bottom: 20px;
            }
            
            .placeholder-image {
                height: 400px;
            }
            
            .bottom-section {
                position: relative;
                text-align: center;
                padding: 40px 20px;
            }
            
            .tagline {
                font-size: 1.5rem;
                margin-bottom: 20px;
            }
        }
        
        @media (max-width: 480px) {
            .navbar {
                flex-direction: column;
                gap: 15px;
                padding: 15px;
            }
            
            .nav-menu {
                flex-wrap: wrap;
                justify-content: center;
                gap: 15px;
            }
            
            .main-content {
                margin-top: 120px;
            }
            
            .hero-title {
                font-size: 2rem;
            }
            
            .tagline {
                font-size: 1.2rem;
            }
        }
        
        /* Animation Effects */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .hero-text, .hero-image, .bottom-section {
            animation: fadeInUp 0.8s ease-out;
        }
        
        .hero-image {
            animation-delay: 0.2s;
        }
        
        .bottom-section {
            animation-delay: 0.4s;
        }
    </style>
    
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar" id="navbar">
        <a href="#" class="logo">eMotions</a>
        <div class="nav-menu">
            <a href="#" class="nav-link">Home</a>
            <a href="#featured-photos" class="nav-link">Featured Photos</a>
            <a href="#recent-albums" class="nav-link">Recent Albums</a>
            <a href="#customer-reviews" class="nav-link">Reviews</a>
            <c:if test="${not empty sessionScope.AUTH_USER}">
                <a href="<c:url value='/bookings'/>" class="nav-link">My Bookings</a>
                <a href="<c:url value='/payments/history'/>" class="nav-link">My Payments</a>
                <a href="<c:url value='/photos'/>" class="nav-link">View Photos</a>
                <c:if test="${sessionScope.AUTH_USER.role == 'PHOTOGRAPHER' || sessionScope.AUTH_USER.role == 'ADMIN'}">
                    <a href="<c:url value='/albums'/>" class="nav-link">Photo Albums</a>
                </c:if>
            </c:if>
            <a href="<c:url value='/auth/register'/>" class="nav-link">Register</a>
            <c:choose>
                <c:when test="${not empty sessionScope.AUTH_USER}">
                    <a href="<c:url value='/user/profile'/>" class="nav-link">View Profile</a>
                    <a href="<c:url value='/auth/logout'/>" class="nav-link">Logout</a>
                </c:when>
                <c:otherwise>
                    <a href="<c:url value='/auth/login'/>" class="login-btn">
                        <i class="fas fa-user"></i>
                        Log In
                    </a>
                    <a href="<c:url value='/admin/login'/>" class="nav-link">Admin Panel</a>
                </c:otherwise>
            </c:choose>
        </div>
    </nav>
    
    <!-- Social Sidebar -->
    <div class="social-sidebar">
        <div class="contact-text">CONTACT US</div>
        <a href="#" class="social-link"><i class="fab fa-facebook-f"></i></a>
        <a href="#" class="social-link"><i class="fab fa-instagram"></i></a>
        <a href="#" class="social-link"><i class="fab fa-twitter"></i></a>
        <a href="#" class="social-link"><i class="fab fa-youtube"></i></a>
        <a href="#" class="social-link"><i class="fab fa-vimeo-v"></i></a>
    </div>
    
    <!-- Main Content -->
    <main class="main-content">
        <section class="hero-section">
            <div class="hero-text">
                <h1 class="hero-title">
                    <span>Cinematic</span>
                    <span>Wedding</span>
                    <span>Videography</span>
                </h1>
                <p class="hero-tagline">Professional wedding videography that captures your most precious moments with cinematic beauty and emotional depth.</p>
                <a href="#featured-photos" class="hero-cta-button">
                    <i class="fas fa-play-circle"></i> View Our Work
                </a>
            </div>
            <div class="hero-image">
                <!-- Beautiful Wedding & Event Photos Showcase -->
                <div class="hero-photo-gallery">
                    <div class="hero-photo main-photo">
                        <img src="https://images.unsplash.com/photo-1519741497674-611481863552?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" 
                             alt="Beautiful Wedding Ceremony" 
                             onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                        <div style="display: none; width: 100%; height: 100%; background: linear-gradient(135deg, #8b7355, #a68b5b); align-items: center; justify-content: center; flex-direction: column; color: white;">
                            <i class="fas fa-heart" style="font-size: 48px; margin-bottom: 15px;"></i>
                            <span style="font-size: 18px; font-weight: bold;">Beautiful Wedding Moment</span>
                        </div>
                    </div>
                    
                    <div class="hero-photo secondary-photo-1">
                        <img src="https://images.unsplash.com/photo-1606800052052-a08af7148866?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80" 
                             alt="Wedding Reception" 
                             onerror="this.style.display='none';">
                    </div>
                    
                    <div class="hero-photo secondary-photo-2">
                        <img src="https://images.unsplash.com/photo-1511285560929-80b456fea0bc?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80" 
                             alt="Wedding Couple" 
                             onerror="this.style.display='none';">
                    </div>
                    
                    <div class="hero-photo secondary-photo-3">
                        <img src="https://images.unsplash.com/photo-1465495976277-4387d4b0e4a6?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80" 
                             alt="Wedding Details" 
                             onerror="this.style.display='none';">
                    </div>
                </div>
            </div>
        </section>
    </main>
    
    <!-- Events Section (below hero, not in header) -->
    <section class="photo-gallery-section" id="home-events" style="background:#fff; margin: 0 0 60px 0;">
        <div class="gallery-container">
            <div class="gallery-header">
                <h2 class="gallery-title">Upcoming Events</h2>
                <p class="gallery-subtitle">Stay updated with our latest schedules and happenings</p>
            </div>

            <c:choose>
                <c:when test="${not empty events}">
                    <div class="gallery-preview">
                        <c:forEach var="event" items="${events}">
                            <div class="gallery-item">
                                <div class="gallery-image">
                                    <i class="fas fa-calendar-alt"></i>
                                </div>
                                <div class="gallery-info">
                                    <div class="gallery-item-title">${event.name}</div>
                                    <div class="gallery-item-meta">
                                        <span>Date: ${event.eventDate}</span>
                                        <c:if test="${not empty event.eventTime}">
                                            &nbsp;|&nbsp; <span>Time: ${event.eventTime}</span>
                                        </c:if>
                                        <c:if test="${not empty event.location}">
                                            &nbsp;|&nbsp; <span>Location: ${event.location}</span>
                                        </c:if>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="gallery-header">
                        <p class="gallery-subtitle">No upcoming events at the moment. Check back soon!</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </section>

    <!-- Featured Photos Section -->
    <section class="photo-gallery-section" id="featured-photos" style="background:#f8f9fa; margin: 0 0 60px 0;">
        <div class="gallery-container">
            <div class="gallery-header">
                <h2 class="gallery-title">Featured Event Photos</h2>
                <p class="gallery-subtitle">Showcasing our best work from recent events and bookings</p>
            </div>

            <c:choose>
                <c:when test="${not empty featuredPhotos}">
                    <div class="gallery-preview">
                        <c:forEach var="photo" items="${featuredPhotos}">
                            <div class="gallery-item">
                                <div class="gallery-image">
                                    <img src="<c:url value='/${photo.filePath}'/>" alt="${photo.fileName}" 
                                         style="width: 100%; height: 100%; object-fit: cover; border-radius: 8px;"
                                         onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                    <div style="display: none; width: 100%; height: 100%; background: #f8f9fa; align-items: center; justify-content: center; flex-direction: column; color: #8b7355;">
                                        <i class="fas fa-image" style="font-size: 24px; margin-bottom: 10px;"></i>
                                        <small>Image not found</small>
                                    </div>
                                    <c:if test="${photo.watermark}">
                                        <div style="position: absolute; top: 10px; right: 10px; background: rgba(139, 115, 85, 0.8); color: white; padding: 5px 10px; border-radius: 5px; font-size: 10px; font-weight: bold;">
                                            WATERMARKED
                                        </div>
                                    </c:if>
                                </div>
                                <div class="gallery-info">
                                    <div class="gallery-item-title">${photo.fileName}</div>
                                    <div class="gallery-item-meta">
                                        <c:if test="${not empty photo.tags}">
                                            <span><i class="fas fa-tags"></i> ${photo.tags}</span>
                                        </c:if>
                                        <c:if test="${photo.album.booking != null}">
                                            <br><span><i class="fas fa-calendar"></i> ${photo.album.booking.event.name}</span>
                                        </c:if>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="gallery-preview">
                        <!-- Sample Featured Photos for Showcase -->
                        <div class="gallery-item">
                            <div class="gallery-image">
                                <img src="https://images.unsplash.com/photo-1519741497674-611481863552?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80" 
                                     alt="Wedding Ceremony" 
                                     onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                <div style="display: none; width: 100%; height: 100%; background: #f8f9fa; align-items: center; justify-content: center; flex-direction: column; color: #8b7355;">
                                    <i class="fas fa-image" style="font-size: 24px; margin-bottom: 10px;"></i>
                                    <small>Wedding Ceremony</small>
                                </div>
                                <div style="position: absolute; top: 10px; right: 10px; background: rgba(139, 115, 85, 0.8); color: white; padding: 5px 10px; border-radius: 5px; font-size: 10px; font-weight: bold;">
                                    FEATURED
                                </div>
                            </div>
                            <div class="gallery-info">
                                <div class="gallery-item-title">Wedding Ceremony</div>
                                <div class="gallery-item-meta">
                                    <span><i class="fas fa-tags"></i> ceremony, bride, groom, vows</span>
                                    <br><span><i class="fas fa-calendar"></i> Sarah & Michael's Wedding</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="gallery-item">
                            <div class="gallery-image">
                                <img src="https://images.unsplash.com/photo-1606800052052-a08af7148866?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80" 
                                     alt="Wedding Reception" 
                                     onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                <div style="display: none; width: 100%; height: 100%; background: #f8f9fa; align-items: center; justify-content: center; flex-direction: column; color: #8b7355;">
                                    <i class="fas fa-image" style="font-size: 24px; margin-bottom: 10px;"></i>
                                    <small>Wedding Reception</small>
                                </div>
                                <div style="position: absolute; top: 10px; right: 10px; background: rgba(139, 115, 85, 0.8); color: white; padding: 5px 10px; border-radius: 5px; font-size: 10px; font-weight: bold;">
                                    FEATURED
                                </div>
                            </div>
                            <div class="gallery-info">
                                <div class="gallery-item-title">Wedding Reception</div>
                                <div class="gallery-item-meta">
                                    <span><i class="fas fa-tags"></i> reception, dancing, celebration</span>
                                    <br><span><i class="fas fa-calendar"></i> Emma & James's Wedding</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="gallery-item">
                            <div class="gallery-image">
                                <img src="https://images.unsplash.com/photo-1511285560929-80b456fea0bc?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80" 
                                     alt="Wedding Couple" 
                                     onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                <div style="display: none; width: 100%; height: 100%; background: #f8f9fa; align-items: center; justify-content: center; flex-direction: column; color: #8b7355;">
                                    <i class="fas fa-image" style="font-size: 24px; margin-bottom: 10px;"></i>
                                    <small>Wedding Couple</small>
                                </div>
                                <div style="position: absolute; top: 10px; right: 10px; background: rgba(139, 115, 85, 0.8); color: white; padding: 5px 10px; border-radius: 5px; font-size: 10px; font-weight: bold;">
                                    FEATURED
                                </div>
                            </div>
                            <div class="gallery-info">
                                <div class="gallery-item-title">Wedding Portrait</div>
                                <div class="gallery-item-meta">
                                    <span><i class="fas fa-tags"></i> portrait, couple, romantic</span>
                                    <br><span><i class="fas fa-calendar"></i> Lisa & David's Wedding</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="gallery-item">
                            <div class="gallery-image">
                                <img src="https://images.unsplash.com/photo-1465495976277-4387d4b0e4a6?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80" 
                                     alt="Wedding Details" 
                                     onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                <div style="display: none; width: 100%; height: 100%; background: #f8f9fa; align-items: center; justify-content: center; flex-direction: column; color: #8b7355;">
                                    <i class="fas fa-image" style="font-size: 24px; margin-bottom: 10px;"></i>
                                    <small>Wedding Details</small>
                                </div>
                                <div style="position: absolute; top: 10px; right: 10px; background: rgba(139, 115, 85, 0.8); color: white; padding: 5px 10px; border-radius: 5px; font-size: 10px; font-weight: bold;">
                                    FEATURED
                                </div>
                            </div>
                            <div class="gallery-info">
                                <div class="gallery-item-title">Wedding Details</div>
                                <div class="gallery-item-meta">
                                    <span><i class="fas fa-tags"></i> details, flowers, decorations</span>
                                    <br><span><i class="fas fa-calendar"></i> Anna & Mark's Wedding</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="gallery-item">
                            <div class="gallery-image">
                                <img src="https://images.unsplash.com/photo-1583939003579-730e3918a45a?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80" 
                                     alt="Wedding Rings" 
                                     onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                <div style="display: none; width: 100%; height: 100%; background: #f8f9fa; align-items: center; justify-content: center; flex-direction: column; color: #8b7355;">
                                    <i class="fas fa-image" style="font-size: 24px; margin-bottom: 10px;"></i>
                                    <small>Wedding Rings</small>
                                </div>
                                <div style="position: absolute; top: 10px; right: 10px; background: rgba(139, 115, 85, 0.8); color: white; padding: 5px 10px; border-radius: 5px; font-size: 10px; font-weight: bold;">
                                    FEATURED
                                </div>
                            </div>
                            <div class="gallery-info">
                                <div class="gallery-item-title">Ring Exchange</div>
                                <div class="gallery-item-meta">
                                    <span><i class="fas fa-tags"></i> rings, ceremony, exchange</span>
                                    <br><span><i class="fas fa-calendar"></i> Jessica & Robert's Wedding</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="gallery-item">
                            <div class="gallery-image">
                                <img src="https://images.unsplash.com/photo-1520854221256-17451cc331bf?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80" 
                                     alt="Wedding Cake" 
                                     onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                <div style="display: none; width: 100%; height: 100%; background: #f8f9fa; align-items: center; justify-content: center; flex-direction: column; color: #8b7355;">
                                    <i class="fas fa-image" style="font-size: 24px; margin-bottom: 10px;"></i>
                                    <small>Wedding Cake</small>
                                </div>
                                <div style="position: absolute; top: 10px; right: 10px; background: rgba(139, 115, 85, 0.8); color: white; padding: 5px 10px; border-radius: 5px; font-size: 10px; font-weight: bold;">
                                    FEATURED
                                </div>
                            </div>
                            <div class="gallery-info">
                                <div class="gallery-item-title">Wedding Cake</div>
                                <div class="gallery-item-meta">
                                    <span><i class="fas fa-tags"></i> cake, cutting, celebration</span>
                                    <br><span><i class="fas fa-calendar"></i> Maria & Carlos's Wedding</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="gallery-item">
                            <div class="gallery-image">
                                <img src="https://images.unsplash.com/photo-1519225421980-715cb0215aed?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80" 
                                     alt="Wedding Dance" 
                                     onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                <div style="display: none; width: 100%; height: 100%; background: #f8f9fa; align-items: center; justify-content: center; flex-direction: column; color: #8b7355;">
                                    <i class="fas fa-image" style="font-size: 24px; margin-bottom: 10px;"></i>
                                    <small>Wedding Dance</small>
                                </div>
                                <div style="position: absolute; top: 10px; right: 10px; background: rgba(139, 115, 85, 0.8); color: white; padding: 5px 10px; border-radius: 5px; font-size: 10px; font-weight: bold;">
                                    FEATURED
                                </div>
                            </div>
                            <div class="gallery-info">
                                <div class="gallery-item-title">First Dance</div>
                                <div class="gallery-item-meta">
                                    <span><i class="fas fa-tags"></i> dance, first dance, romantic</span>
                                    <br><span><i class="fas fa-calendar"></i> Sophie & Alex's Wedding</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="gallery-item">
                            <div class="gallery-image">
                                <img src="https://images.unsplash.com/photo-1606800052052-a08af7148866?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80" 
                                     alt="Wedding Party" 
                                     onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                <div style="display: none; width: 100%; height: 100%; background: #f8f9fa; align-items: center; justify-content: center; flex-direction: column; color: #8b7355;">
                                    <i class="fas fa-image" style="font-size: 24px; margin-bottom: 10px;"></i>
                                    <small>Wedding Party</small>
                                </div>
                                <div style="position: absolute; top: 10px; right: 10px; background: rgba(139, 115, 85, 0.8); color: white; padding: 5px 10px; border-radius: 5px; font-size: 10px; font-weight: bold;">
                                    FEATURED
                                </div>
                            </div>
                            <div class="gallery-info">
                                <div class="gallery-item-title">Wedding Party</div>
                                <div class="gallery-item-meta">
                                    <span><i class="fas fa-tags"></i> party, bridesmaids, groomsmen</span>
                                    <br><span><i class="fas fa-calendar"></i> Rachel & Tom's Wedding</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </section>

    <!-- Recent Albums Section -->
    <c:if test="${not empty recentAlbums}">
        <section class="photo-gallery-section" id="recent-albums" style="background:#fff; margin: 0 0 60px 0;">
            <div class="gallery-container">
                <div class="gallery-header">
                    <h2 class="gallery-title">Recent Event Albums</h2>
                    <p class="gallery-subtitle">Latest photo collections from our recent bookings</p>
                </div>

                <div class="gallery-preview">
                    <c:forEach var="album" items="${recentAlbums}">
                        <div class="gallery-item">
                            <div class="gallery-image">
                                <c:choose>
                                    <c:when test="${not empty album.photos}">
                                        <img src="<c:url value='/${album.photos[0].filePath}'/>" alt="${album.title}" 
                                             style="width: 100%; height: 100%; object-fit: cover; border-radius: 8px;"
                                             onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                        <div style="display: none; width: 100%; height: 100%; background: #f8f9fa; align-items: center; justify-content: center; flex-direction: column; color: #8b7355;">
                                            <i class="fas fa-images" style="font-size: 24px; margin-bottom: 10px;"></i>
                                            <small>Album Preview</small>
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <div style="width: 100%; height: 100%; background: #f8f9fa; align-items: center; justify-content: center; flex-direction: column; color: #8b7355;">
                                            <i class="fas fa-images" style="font-size: 24px; margin-bottom: 10px;"></i>
                                            <small>Album Preview</small>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                                <div style="position: absolute; bottom: 10px; right: 10px; background: rgba(139, 115, 85, 0.8); color: white; padding: 5px 10px; border-radius: 5px; font-size: 10px; font-weight: bold;">
                                    ${fn:length(album.photos)} photos
                                </div>
                            </div>
                            <div class="gallery-info">
                                <div class="gallery-item-title">${album.title}</div>
                                <div class="gallery-item-meta">
                                    <c:if test="${album.booking != null}">
                                        <span><i class="fas fa-calendar"></i> ${album.booking.event.name}</span>
                                        <br><span><i class="fas fa-user"></i> ${album.booking.client.name}</span>
                                        <br><span><i class="fas fa-clock"></i> ${album.booking.event.eventDate}</span>
                                    </c:if>
                                    <c:if test="${not empty album.description}">
                                        <br><span style="font-style: italic; color: #666;">${album.description}</span>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
                
                <div class="gallery-cta">
                    <a href="<c:url value='/photos'/>" class="gallery-btn">
                        <i class="fas fa-images"></i> View All Albums
                    </a>
                </div>
            </div>
        </section>
    </c:if>

    <!-- Photo Gallery Section -->
    <c:if test="${not empty sessionScope.AUTH_USER}">
        <section class="photo-gallery-section">
            <div class="gallery-container">
                <div class="gallery-header">
                    <h2 class="gallery-title">Your Photo Gallery</h2>
                    <p class="gallery-subtitle">Browse through your captured memories and beautiful moments</p>
                </div>
                
                <div class="gallery-preview">
                    <div class="gallery-item">
                        <div class="gallery-image">
                            <i class="fas fa-camera"></i>
                        </div>
                        <div class="gallery-info">
                            <div class="gallery-item-title">Wedding Photos</div>
                            <div class="gallery-item-meta">Beautiful ceremony moments</div>
                        </div>
                    </div>
                    
                    <div class="gallery-item">
                        <div class="gallery-image">
                            <i class="fas fa-heart"></i>
                        </div>
                        <div class="gallery-info">
                            <div class="gallery-item-title">Reception Highlights</div>
                            <div class="gallery-item-meta">Fun and candid shots</div>
                        </div>
                    </div>
                    
                    <div class="gallery-item">
                        <div class="gallery-image">
                            <i class="fas fa-users"></i>
                        </div>
                        <div class="gallery-info">
                            <div class="gallery-item-title">Group Photos</div>
                            <div class="gallery-item-meta">Family and friends</div>
                        </div>
                    </div>
                    
                    <div class="gallery-item">
                        <div class="gallery-image">
                            <i class="fas fa-star"></i>
                        </div>
                        <div class="gallery-info">
                            <div class="gallery-item-title">Special Moments</div>
                            <div class="gallery-item-meta">Precious memories captured</div>
                        </div>
                    </div>
                </div>
                
                <div class="gallery-cta">
                    <a href="<c:url value='/photos'/>" class="gallery-btn">
                        <i class="fas fa-images"></i> View All Photos
                    </a>
                </div>
            </div>
        </section>
    </c:if>

    <!-- Customer Reviews Section -->
    <section class="photo-gallery-section" id="customer-reviews" style="background:#fff; margin: 0 0 60px 0;">
        <div class="gallery-container">
            <div class="gallery-header">
                <h2 class="gallery-title">What Our Customers Say</h2>
                <p class="gallery-subtitle">Real feedback from our satisfied clients</p>
            </div>

            <c:choose>
                <c:when test="${not empty feedbacks}">
                    <div class="gallery-preview">
                        <c:forEach var="feedback" items="${feedbacks}">
                            <div class="gallery-item">
                                <div class="gallery-image">
                                    <div style="display: flex; flex-direction: column; align-items: center; justify-content: center; height: 100%; color: #8b7355;">
                                        <div style="font-size: 24px; margin-bottom: 10px;">
                                            <c:forEach begin="1" end="5" var="i">
                                                <i class="fas fa-star" style="color: <c:choose><c:when test="${i <= feedback.rating}">#ffd700</c:when><c:otherwise>#ddd</c:otherwise></c:choose>;"></i>
                                            </c:forEach>
                                        </div>
                                        <div style="font-size: 14px; font-weight: bold;">${feedback.rating}/5</div>
                                    </div>
                                </div>
                                <div class="gallery-info">
                                    <div class="gallery-item-title">${feedback.client.name}</div>
                                    <div class="gallery-item-meta">
                                        <div style="margin-bottom: 8px; font-style: italic; color: #555;">
                                            <c:choose>
                                                <c:when test="${not empty feedback.comment}">
                                                    <c:choose>
                                                        <c:when test="${fn:length(feedback.comment) > 80}">
                                                            "${fn:substring(feedback.comment, 0, 80)}..."
                                                        </c:when>
                                                        <c:otherwise>
                                                            "${feedback.comment}"
                                                        </c:otherwise>
                                                    </c:choose>
                                                </c:when>
                                                <c:otherwise>
                                                    No comment provided
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div style="font-size: 11px; color: #999;">
                                            Event: ${feedback.event.name}
                                        </div>
                                        <c:if test="${not empty sessionScope.AUTH_USER && sessionScope.AUTH_USER.id == feedback.client.id}">
                                            <div style="margin-top: 8px;">
                                                <a href="<c:url value='/feedback/edit/${feedback.id}'/>" style="color: #8b7355; text-decoration: none; font-size: 12px; margin-right: 10px;">
                                                    <i class="fas fa-edit"></i> Edit
                                                </a>
                                                <form method="post" action="<c:url value='/feedback/delete/${feedback.id}'/>" style="display: inline;" 
                                                      onsubmit="return confirm('Are you sure you want to delete this feedback?')">
                                                    <button type="submit" style="background: none; border: none; color: #dc3545; cursor: pointer; font-size: 12px;">
                                                        <i class="fas fa-trash"></i> Delete
                                                    </button>
                                                </form>
                                            </div>
                                        </c:if>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                    
                    <div class="gallery-cta">
                        <a href="<c:url value='/feedback/all'/>" class="gallery-btn">
                            <i class="fas fa-comments"></i> View All Reviews
                        </a>
                        <c:if test="${not empty sessionScope.AUTH_USER}">
                            <a href="<c:url value='/feedback/add'/>" class="gallery-btn" style="margin-left: 15px; background: #28a745;">
                                <i class="fas fa-plus"></i> Add Review
                            </a>
                        </c:if>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="gallery-header">
                        <p class="gallery-subtitle">No reviews yet. Be the first to share your experience!</p>
                        <c:if test="${not empty sessionScope.AUTH_USER}">
                            <div style="margin-top: 20px;">
                                <a href="<c:url value='/feedback/add'/>" class="gallery-btn">
                                    <i class="fas fa-plus"></i> Add Your Review
                                </a>
                            </div>
                        </c:if>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </section>
    
    
    <script>
        // Navbar scroll effect
        window.addEventListener('scroll', function() {
            const navbar = document.getElementById('navbar');
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
            }
        });
        
        // Smooth scrolling only for in-page hash links
        document.querySelectorAll('.nav-link').forEach(link => {
            link.addEventListener('click', function(e) {
                const target = this.getAttribute('href');
                if (target && target.startsWith('#')) {
                    e.preventDefault();
                    if (target === '#') return;
                    const targetSection = document.querySelector(target);
                    if (targetSection) {
                        targetSection.scrollIntoView({ behavior: 'smooth', block: 'start' });
                    }
                }
            });
        });
        
        // CTA button interaction
        document.querySelector('.cta-button').addEventListener('click', function(e) {
            e.preventDefault();
            // Add your form modal or redirect logic here
            alert('Contact form would open here. Replace this with your actual contact form or redirect logic.');
        });
        
        // Social media link handlers
        document.querySelectorAll('.social-link').forEach(link => {
            link.addEventListener('click', function(e) {
                e.preventDefault();
                const icon = this.querySelector('i');
                const platform = icon.className.includes('facebook') ? 'Facebook' :
                               icon.className.includes('instagram') ? 'Instagram' :
                               icon.className.includes('twitter') ? 'Twitter' :
                               icon.className.includes('youtube') ? 'YouTube' :
                               icon.className.includes('vimeo') ? 'Vimeo' : 'Social Media';
                
                console.log(`Opening ${platform} profile`);
                // Replace with actual social media URLs
                // window.open('https://your-social-media-url.com', '_blank');
            });
        });
        
        // Login link navigates normally to backend; no JS override
        
        // Parallax effect for hero image
        window.addEventListener('scroll', function() {
            const scrolled = window.pageYOffset;
            const parallaxElement = document.querySelector('.hero-image');
            const rate = scrolled * -0.2;
            
            if (parallaxElement) {
                parallaxElement.style.transform = `translateY(${rate}px)`;
            }
        });
        
        // Form handling for estimate request
        function handleEstimateRequest() {
            // This would typically open a modal or redirect to a contact form
            const userConfirmed = confirm('Would you like to be redirected to our contact form to get an estimate?');
            
            if (userConfirmed) {
                // Replace with actual contact page URL
                console.log('Redirecting to contact form...');
                // window.location.href = '/contact';
            }
        }
        
        // Replace the alert in CTA button with the new function
        document.querySelector('.cta-button').addEventListener('click', function(e) {
            e.preventDefault();
            handleEstimateRequest();
        });
        
        // Intersection Observer for animations
        const observerOptions = {
            threshold: 0.1,
            rootMargin: '0px 0px -50px 0px'
        };
        
        const observer = new IntersectionObserver(function(entries) {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.style.animationPlayState = 'running';
                }
            });
        }, observerOptions);
        
        // Observe animated elements
        document.querySelectorAll('.hero-text, .hero-image, .bottom-section').forEach(el => {
            observer.observe(el);
        });
    </script>
</body>
</html>


