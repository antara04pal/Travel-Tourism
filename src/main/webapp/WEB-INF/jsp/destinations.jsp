<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Destinations - Travel Management System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Arial', sans-serif;
            line-height: 1.6;
            color: #333;
        }
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 1rem 0;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .nav-container {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 2rem;
        }
        .logo {
            color: white;
            font-size: 1.8rem;
            font-weight: bold;
            text-decoration: none;
        }
        .nav-links {
            display: flex;
            list-style: none;
            gap: 2rem;
        }
        .nav-links a {
            color: white;
            text-decoration: none;
            transition: color 0.3s ease;
        }
        .nav-links a:hover {
            color: #ffd700;
        }
        .hero-small {
            background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), url('https://images.unsplash.com/photo-1469474968028-56623f02e42e?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80');
            background-size: cover;
            background-position: center;
            height: 40vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
        }
        .hero-small h1 {
            font-size: 3rem;
            margin-bottom: 1rem;
        }
        .packages {
            padding: 4rem 2rem;
            max-width: 1200px;
            margin: 0 auto;
        }
        .packages h2 {
            text-align: center;
            margin-bottom: 3rem;
            font-size: 2.5rem;
            color: #333;
        }
        .package-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 2rem;
        }
        .package-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            overflow: hidden;
            transition: transform 0.3s ease;
        }
        .package-card:hover {
            transform: translateY(-10px);
        }
        .package-card img {
            width: 100%;
            height: 250px;
            object-fit: cover;
        }
        .package-info {
            padding: 2rem;
        }
        .package-info h3 {
            color: #667eea;
            margin-bottom: 1rem;
            font-size: 1.5rem;
        }
        .package-info p {
            color: #666;
            margin-bottom: 1rem;
            line-height: 1.6;
        }
        .package-details {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 1rem;
            margin: 1.5rem 0;
        }
        .detail-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            font-size: 0.9rem;
            color: #666;
        }
        .detail-icon {
            font-size: 1.2rem;
        }
        .package-price {
            font-size: 2rem;
            font-weight: bold;
            color: #ff6b6b;
            margin: 1rem 0;
        }
        .btn {
            display: inline-block;
            padding: 12px 30px;
            background: #ff6b6b;
            color: white;
            text-decoration: none;
            border-radius: 25px;
            transition: background 0.3s ease;
            border: none;
            cursor: pointer;
            font-size: 1rem;
            width: 100%;
            text-align: center;
        }
        .btn:hover {
            background: #ff5252;
        }
        .footer {
            background: #333;
            color: white;
            text-align: center;
            padding: 2rem 0;
            margin-top: 4rem;
        }
        .no-packages {
            text-align: center;
            padding: 4rem 2rem;
            color: #666;
        }
        .no-packages h3 {
            margin-bottom: 1rem;
            font-size: 2rem;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="nav-container">
            <a href="/" class="logo">TravelHub</a>
            <ul class="nav-links">
                <li><a href="/">Home</a></li>
                <li><a href="/destinations">Destinations</a></li>
                <li><a href="/contact">Contact</a></li>
                <li><a href="/login">Login</a></li>
                <li><a href="/register">Register</a></li>
            </ul>
        </div>
    </nav>

    <section class="hero-small">
        <div>
            <h1>Explore Destinations</h1>
            <p>Discover amazing places around the world</p>
        </div>
    </section>

    <section class="packages">
        <h2>All Destinations</h2>
        <div class="package-grid">            <c:choose>
                <c:when test="${not empty packages}">
                    <c:forEach var="pkg" items="${packages}">
                        <div class="package-card">
                            <img src="${pkg.imageUrl != null ? pkg.imageUrl : 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80'}" 
                                 alt="${pkg.packageName}">
                            <div class="package-info">
                                <h3>${pkg.packageName}</h3>
                                <p>${pkg.description}</p>
                                
                                <div class="package-details">
                                    <div class="detail-item">
                                        <span class="detail-icon">📍</span>
                                        <span>${pkg.destination}</span>
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-icon">⏰</span>
                                        <span>${pkg.duration} days</span>
                                    </div>
                                </div>
                                
                                <div class="package-price">₹${pkg.price}</div>
                                <a href="/login" class="btn">Book This Package</a>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="no-packages">
                        <h3>No destinations available</h3>
                        <p>We're working on adding amazing destinations for you. Please check back soon!</p>
                        <a href="/" class="btn" style="margin-top: 2rem; width: auto; display: inline-block;">Go Home</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </section>

    <footer class="footer">
        <p>&copy; 2025 TravelHub. All rights reserved.</p>
    </footer>
</body>
</html>
