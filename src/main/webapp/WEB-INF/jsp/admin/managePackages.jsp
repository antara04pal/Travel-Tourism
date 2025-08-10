<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Packages - Admin Panel</title>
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
        .add-package-form {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 2rem;
        }
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1rem;
        }
        .form-group {
            margin-bottom: 1rem;
        }
        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: bold;
            color: #333;
        }
        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 1rem;
        }
        .form-group textarea {
            min-height: 80px;
            resize: vertical;
        }
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-size: 1rem;
            transition: background 0.3s ease;
        }
        .btn-primary {
            background: #007bff;
            color: white;
        }
        .btn-primary:hover {
            background: #0056b3;
        }
        .btn-danger {
            background: #dc3545;
            color: white;
        }
        .btn-danger:hover {
            background: #c82333;
        }
        .packages-container {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .packages-header {
            background: #f8f9fa;
            padding: 1.5rem 2rem;
            border-bottom: 1px solid #dee2e6;
        }
        .packages-grid {
            display: grid;
            gap: 1rem;
            padding: 2rem;
        }
        .package-card {
            display: grid;
            grid-template-columns: 150px 1fr auto;
            gap: 1rem;
            align-items: center;
            padding: 1rem;
            border: 1px solid #dee2e6;
            border-radius: 8px;
            transition: box-shadow 0.3s ease;
        }
        .package-card:hover {
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        .package-image {
            width: 150px;
            height: 100px;
            object-fit: cover;
            border-radius: 5px;
        }
        .package-info h3 {
            color: #333;
            margin-bottom: 0.5rem;
        }
        .package-info p {
            color: #666;
            margin-bottom: 0.25rem;
            font-size: 0.9rem;
        }
        .package-price {
            font-size: 1.2rem;
            font-weight: bold;
            color: #28a745;
        }
        .package-actions {
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
        }
        .no-packages {
            text-align: center;
            padding: 3rem;
            color: #666;
        }
        .back-link {
            margin-bottom: 1rem;
        }
        .back-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: bold;
        }
        .back-link a:hover {
            text-decoration: underline;
        }
        .toggle-form {
            background: #007bff;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            margin-bottom: 1rem;
        }
        .toggle-form:hover {
            background: #0056b3;
        }
    </style>
    <script>
        function toggleAddForm() {
            var form = document.getElementById('add-package-form');
            var btn = document.getElementById('toggle-btn');
            if (form.style.display === 'none' || form.style.display === '') {
                form.style.display = 'block';
                btn.textContent = 'Hide Add Package Form';
            } else {
                form.style.display = 'none';
                btn.textContent = 'Add New Package';
            }
        }
    </script>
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
        <div class="back-link">
            <a href="/admin/dashboard">← Back to Dashboard</a>
        </div>

        <div class="page-header">
            <h1>Manage Tour Packages</h1>
            <p>Add, edit, and manage tour packages</p>
        </div>

        <button id="toggle-btn" class="toggle-form" onclick="toggleAddForm()">Add New Package</button>

        <div id="add-package-form" class="add-package-form" style="display: none;">
            <h2>Add New Tour Package</h2>
            <form action="/admin/add-package" method="post">
                <div class="form-grid">
                    <div class="form-group">
                        <label for="packageName">Package Name</label>
                        <input type="text" id="packageName" name="packageName" required>
                    </div>
                    <div class="form-group">
                        <label for="destination">Destination</label>
                        <input type="text" id="destination" name="destination" required>
                    </div>
                    <div class="form-group">
                        <label for="price">Price (₹)</label>
                        <input type="number" id="price" name="price" step="0.01" required>
                    </div>
                    <div class="form-group">
                        <label for="duration">Duration (days)</label>
                        <input type="number" id="duration" name="duration" required>
                    </div>
                </div>
                <div class="form-group">
                    <label for="description">Description</label>
                    <textarea id="description" name="description" required></textarea>
                </div>
                <div class="form-group">
                    <label for="imageUrl">Image URL</label>
                    <input type="url" id="imageUrl" name="imageUrl" placeholder="https://example.com/image.jpg">
                </div>
                <button type="submit" class="btn btn-primary">Add Package</button>
            </form>
        </div>

        <div class="packages-container">
            <div class="packages-header">
                <h2>All Tour Packages (${packages.size()})</h2>
            </div>
              <c:choose>
                <c:when test="${not empty packages}">
                    <div class="packages-grid">
                        <c:forEach var="pkg" items="${packages}">
                            <div class="package-card">
                                <img src="${pkg.imageUrl != null ? pkg.imageUrl : 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?ixlib=rb-4.0.3&auto=format&fit=crop&w=150&q=80'}" 
                                     alt="${pkg.packageName}" class="package-image">
                                <div class="package-info">
                                    <h3>${pkg.packageName}</h3>
                                    <p><strong>Destination:</strong> ${pkg.destination}</p>
                                    <p><strong>Duration:</strong> ${pkg.duration} days</p>
                                    <p>${pkg.description}</p>
                                    <div class="package-price">₹${pkg.price}</div>
                                </div>
                                <div class="package-actions">
                                    <form action="/admin/delete-package" method="post" style="display: inline;">
                                        <input type="hidden" name="packageId" value="${pkg.id}">
                                        <button type="submit" class="btn btn-danger" 
                                                onclick="return confirm('Are you sure you want to delete this package?')">
                                            Delete
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="no-packages">
                        <h3>No packages found</h3>
                        <p>No tour packages have been added yet.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>
