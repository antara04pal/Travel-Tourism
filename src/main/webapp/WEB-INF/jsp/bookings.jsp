<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Bookings - Travel Management System</title>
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
        .main-content {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 2rem;
        }
        .page-header {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 2rem;
            text-align: center;
        }
        .bookings-grid {
            display: grid;
            gap: 1.5rem;
        }
        .booking-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            padding: 1.5rem;
            display: grid;
            grid-template-columns: 1fr auto;
            gap: 1rem;
            align-items: center;
        }
        .booking-info h3 {
            color: #667eea;
            margin-bottom: 0.5rem;
        }
        .booking-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin: 1rem 0;
        }
        .detail-item {
            background: #f8f9fa;
            padding: 0.5rem;
            border-radius: 5px;
        }
        .detail-label {
            font-weight: bold;
            color: #666;
            font-size: 0.9rem;
        }
        .detail-value {
            color: #333;
            font-size: 1rem;
        }
        .booking-actions {
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
        }
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            text-align: center;
            font-size: 0.9rem;
            transition: background 0.3s ease;
        }
        .btn-danger {
            background: #dc3545;
            color: white;
        }
        .btn-danger:hover {
            background: #c82333;
        }
        .btn-primary {
            background: #667eea;
            color: white;
        }
        .btn-primary:hover {
            background: #5a67d8;
        }
        .status-badge {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: bold;
            text-transform: uppercase;
        }
        .status-confirmed {
            background: #d4edda;
            color: #155724;
        }
        .status-cancelled {
            background: #f8d7da;
            color: #721c24;
        }
        .status-pending {
            background: #fff3cd;
            color: #856404;
        }
        .no-bookings {
            text-align: center;
            padding: 3rem;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .no-bookings h3 {
            color: #666;
            margin-bottom: 1rem;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="nav-container">
            <a href="/dashboard" class="logo">TravelHub</a>
            <ul class="nav-links">
                <li><a href="/dashboard">Dashboard</a></li>
                <li><a href="/bookings">My Bookings</a></li>
                <li><a href="/contact">Contact</a></li>
                <li>Welcome, ${sessionScope.loggedInUser.fullName}</li>
                <li><a href="/logout">Logout</a></li>
            </ul>
        </div>
    </nav>

    <div class="main-content">
        <div class="page-header">
            <h1>My Bookings</h1>
            <p>View and manage your travel bookings</p>
        </div>

        <div class="bookings-grid">
            <c:choose>
                <c:when test="${not empty bookings}">
                    <c:forEach var="booking" items="${bookings}">
                        <div class="booking-card">
                            <div class="booking-info">
                                <h3>${booking.tourPackage.packageName}</h3>
                                <div class="booking-details">
                                    <div class="detail-item">
                                        <div class="detail-label">Destination</div>
                                        <div class="detail-value">${booking.tourPackage.destination}</div>
                                    </div>
                                    <div class="detail-item">
                                        <div class="detail-label">Travel Date</div>
                                        <div class="detail-value">${booking.travelDate}</div>
                                    </div>
                                    <div class="detail-item">
                                        <div class="detail-label">Booking Date</div>
                                        <div class="detail-value">${booking.bookingDate}</div>
                                    </div>
                                    <div class="detail-item">
                                        <div class="detail-label">Persons</div>
                                        <div class="detail-value">${booking.numberOfPersons}</div>
                                    </div>
                                    <div class="detail-item">
                                        <div class="detail-label">Total Amount</div>
                                        <div class="detail-value">₹${booking.totalAmount}</div>
                                    </div>
                                    <div class="detail-item">
                                        <div class="detail-label">Status</div>
                                        <div class="detail-value">
                                            <span class="status-badge status-${booking.status.toLowerCase()}">${booking.status}</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="booking-actions">
                                <c:if test="${booking.status == 'CONFIRMED'}">
                                    <form action="/cancel-booking" method="post" style="display: inline;">
                                        <input type="hidden" name="bookingId" value="${booking.id}">
                                        <button type="submit" class="btn btn-danger" 
                                                onclick="return confirm('Are you sure you want to cancel this booking?')">
                                            Cancel Booking
                                        </button>
                                    </form>
                                </c:if>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="no-bookings">
                        <h3>No bookings found</h3>
                        <p>You haven't made any bookings yet. Explore our packages and book your next adventure!</p>
                        <a href="/dashboard" class="btn btn-primary" style="margin-top: 1rem; display: inline-block;">Browse Packages</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>
