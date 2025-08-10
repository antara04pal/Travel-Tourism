<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Travel Management System</title>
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
            background: #f8f9fa;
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
            align-items: center;
        }
        .nav-links a {
            color: white;
            text-decoration: none;
            transition: color 0.3s ease;
        }
        .nav-links a:hover {
            color: #ffd700;
        }
        .welcome-section {
            background: white;
            margin: 2rem auto;
            max-width: 1200px;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .packages-section {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 2rem;
        }
        .section-title {
            font-size: 2rem;
            margin-bottom: 2rem;
            color: #333;
            text-align: center;
        }
        .package-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }
        .package-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            overflow: hidden;
            transition: transform 0.3s ease;
        }
        .package-card:hover {
            transform: translateY(-5px);
        }
        .package-card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }
        .package-info {
            padding: 1.5rem;
        }
        .package-info h3 {
            color: #667eea;
            margin-bottom: 0.5rem;
        }
        .package-price {
            font-size: 1.5rem;
            font-weight: bold;
            color: #ff6b6b;
            margin: 1rem 0;
        }
        .btn {
            display: inline-block;
            padding: 10px 20px;
            background: #ff6b6b;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            border: none;
            cursor: pointer;
            transition: background 0.3s ease;
        }
        .btn:hover {
            background: #ff5252;
        }
        .btn-primary {
            background: #667eea;
        }
        .btn-primary:hover {
            background: #5a67d8;
        }
        .booking-form {
            background: #f8f9fa;
            padding: 1rem;
            border-radius: 5px;
            margin-top: 1rem;
            display: none;
        }
        .form-group {
            margin-bottom: 1rem;
        }
        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: bold;
        }
        .form-group input {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .alert {
            padding: 12px;
            border-radius: 5px;
            margin-bottom: 1rem;
        }
        .alert-success {
            background: #d4edda;
            border: 1px solid #c3e6cb;
            color: #155724;
        }
    </style>
    <script>
        function toggleBookingForm(packageId) {
            var form = document.getElementById('booking-form-' + packageId);
            if (form.style.display === 'none' || form.style.display === '') {
                form.style.display = 'block';
            } else {
                form.style.display = 'none';
            }
        }
    </script>
</head>
<body>
    <nav class="navbar">
        <div class="nav-container">
            <a href="/dashboard" class="logo">TravelHub</a>
            <ul class="nav-links">
                <li><a href="/dashboard">Dashboard</a></li>
                <li><a href="/bookings">My Bookings</a></li>
                <li><a href="/contact">Contact</a></li>
                <li>Welcome, ${user.fullName}</li>
                <li><a href="/logout">Logout</a></li>
            </ul>
        </div>
    </nav>

    <div class="welcome-section">
        <h1>Welcome to Your Dashboard, ${user.fullName}!</h1>
        <p>Explore our amazing travel packages and book your next adventure.</p>
    </div>

    <c:if test="${not empty success}">
        <div class="packages-section">
            <div class="alert alert-success">${success}</div>
        </div>
    </c:if>

    <div class="packages-section">
        <h2 class="section-title">Available Tour Packages</h2>
        <div class="package-grid">            <c:choose>
                <c:when test="${not empty packages}">
                    <c:forEach var="pkg" items="${packages}">
                        <div class="package-card">
                            <img src="${pkg.imageUrl != null ? pkg.imageUrl : 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80'}" 
                                 alt="${pkg.packageName}">
                            <div class="package-info">
                                <h3>${pkg.packageName}</h3>
                                <p><strong>Destination:</strong> ${pkg.destination}</p>
                                <p>${pkg.description}</p>
                                <p><strong>Duration:</strong> ${pkg.duration} days</p>
                                <div class="package-price">₹${pkg.price}</div>
                                <button class="btn btn-primary" onclick="toggleBookingForm(${pkg.id})">Book Now</button>
                                
                                <div id="booking-form-${pkg.id}" class="booking-form">
                                    <form action="/book-package" method="post">
                                        <input type="hidden" name="packageId" value="${pkg.id}">
                                        <div class="form-group">
                                            <label for="travelDate-${pkg.id}">Travel Date:</label>
                                            <input type="date" id="travelDate-${pkg.id}" name="travelDate" required>
                                        </div>
                                        <div class="form-group">
                                            <label for="numberOfPersons-${pkg.id}">Number of Persons:</label>
                                            <input type="number" id="numberOfPersons-${pkg.id}" name="numberOfPersons" min="1" max="10" required>
                                        </div>
                                        <button type="submit" class="btn">Confirm Booking</button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div style="grid-column: 1 / -1; text-align: center; color: #666;">
                        <p>No packages available at the moment. Please check back later!</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>
