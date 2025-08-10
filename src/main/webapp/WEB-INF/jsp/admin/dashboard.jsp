<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Travel Management System</title>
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
            background: linear-gradient(135deg, #dc3545 0%, #bd2130 100%);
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
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        .stat-card {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            text-align: center;
        }
        .stat-icon {
            font-size: 3rem;
            margin-bottom: 1rem;
        }
        .stat-number {
            font-size: 2.5rem;
            font-weight: bold;
            color: #333;
            margin-bottom: 0.5rem;
        }
        .stat-label {
            color: #666;
            font-size: 1.1rem;
        }
        .users-stat { color: #17a2b8; }
        .packages-stat { color: #28a745; }
        .bookings-stat { color: #ffc107; }
        .quick-actions {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 2rem;
        }
        .actions-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
        }
        .action-btn {
            display: block;
            padding: 1rem;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            text-align: center;
            transition: transform 0.3s ease;
        }
        .action-btn:hover {
            transform: translateY(-2px);
        }
        .recent-section {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .section-title {
            font-size: 1.5rem;
            margin-bottom: 1.5rem;
            color: #333;
        }
        .recent-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }
        .recent-list {
            max-height: 300px;
            overflow-y: auto;
        }
        .recent-item {
            padding: 1rem;
            border-bottom: 1px solid #eee;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .recent-item:last-child {
            border-bottom: none;
        }
        .item-info h4 {
            color: #333;
            margin-bottom: 0.25rem;
        }
        .item-info p {
            color: #666;
            font-size: 0.9rem;
        }
        .item-status {
            padding: 4px 8px;
            border-radius: 12px;
            font-size: 0.8rem;
            font-weight: bold;
        }
        .status-confirmed {
            background: #d4edda;
            color: #155724;
        }
        .status-active {
            background: #d1ecf1;
            color: #0c5460;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="nav-container">
            <a href="/admin/dashboard" class="logo">Admin Panel</a>
            <ul class="nav-links">
                <li><a href="/admin/dashboard">Dashboard</a></li>
                <li><a href="/admin/manage-users">Users</a></li>
                <li><a href="/admin/manage-packages">Packages</a></li>
                <li>Admin</li>
                <li><a href="/logout">Logout</a></li>
            </ul>
        </div>
    </nav>

    <div class="main-content">
        <div class="page-header">
            <h1>Admin Dashboard</h1>
            <p>Welcome to the Travel Management System Admin Panel</p>
        </div>

        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon users-stat">👥</div>
                <div class="stat-number">${userCount}</div>
                <div class="stat-label">Total Users</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon packages-stat">📦</div>
                <div class="stat-number">${packageCount}</div>
                <div class="stat-label">Tour Packages</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon bookings-stat">✈️</div>
                <div class="stat-number">${bookingCount}</div>
                <div class="stat-label">Total Bookings</div>
            </div>
        </div>

        <div class="quick-actions">
            <h2 class="section-title">Quick Actions</h2>
            <div class="actions-grid">
                <a href="/admin/manage-users" class="action-btn">Manage Users</a>
                <a href="/admin/manage-packages" class="action-btn">Manage Packages</a>
                <a href="/contact" class="action-btn">View Messages</a>
                <a href="/" class="action-btn">View Website</a>
            </div>
        </div>

        <div class="recent-section">
            <h2 class="section-title">Recent Activity</h2>
            <div class="recent-grid">
                <div>
                    <h3>Recent Users</h3>
                    <div class="recent-list">
                        <c:choose>
                            <c:when test="${not empty users}">
                                <c:forEach var="user" items="${users}" end="4">
                                    <div class="recent-item">
                                        <div class="item-info">
                                            <h4>${user.fullName}</h4>
                                            <p>${user.email}</p>
                                        </div>
                                        <div class="item-status status-active">${user.role}</div>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <p>No users found</p>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
                
                <div>
                    <h3>Recent Bookings</h3>
                    <div class="recent-list">
                        <c:choose>
                            <c:when test="${not empty bookings}">
                                <c:forEach var="booking" items="${bookings}" end="4">
                                    <div class="recent-item">
                                        <div class="item-info">
                                            <h4>${booking.tourPackage.packageName}</h4>
                                            <p>${booking.user.fullName} - ₹${booking.totalAmount}</p>
                                        </div>
                                        <div class="item-status status-confirmed">${booking.status}</div>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <p>No bookings found</p>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
