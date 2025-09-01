<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Check if user is logged in
    if (session.getAttribute("isLoggedIn") == null || 
        !(Boolean)session.getAttribute("isLoggedIn")) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String userEmail = (String) session.getAttribute("userEmail");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Dashboard - ShopEasy</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .dashboard-container {
            max-width: 1200px;
            margin: 0 auto;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #e1e1e1;
        }

        .welcome-text {
            color: #333;
        }

        .logout-btn {
            background: #dc3545;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            text-decoration: none;
            font-weight: 600;
            transition: background 0.3s ease;
        }

        .logout-btn:hover {
            background: #c82333;
        }

        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            margin-top: 30px;
        }

        .dashboard-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            border-radius: 15px;
            text-align: center;
            cursor: pointer;
            transition: transform 0.3s ease;
        }

        .dashboard-card:hover {
            transform: translateY(-5px);
        }

        .dashboard-card h3 {
            font-size: 24px;
            margin-bottom: 15px;
        }

        .dashboard-card p {
            font-size: 16px;
            opacity: 0.9;
        }

        .stats-section {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin: 30px 0;
        }

        .stat-card {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            border-left: 4px solid #667eea;
        }

        .stat-number {
            font-size: 32px;
            font-weight: bold;
            color: #667eea;
            margin-bottom: 5px;
        }

        .stat-label {
            color: #666;
            font-size: 14px;
        }

        @media (max-width: 768px) {
            .dashboard-container {
                padding: 20px;
            }
            
            .header {
                flex-direction: column;
                gap: 15px;
            }
        }
    </style>
</head>
<body>
    <div class="dashboard-container">
        <div class="header">
            <div class="welcome-text">
                <h1>Welcome to Your Dashboard!</h1>
                <p>Logged in as: <strong><%= userEmail %></strong></p>
            </div>
            <a href="logout.jsp" class="logout-btn">Logout</a>
        </div>

        <div class="stats-section">
            <div class="stat-card">
                <div class="stat-number">0</div>
                <div class="stat-label">Orders</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">0</div>
                <div class="stat-label">Cart Items</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">0</div>
                <div class="stat-label">Wishlist</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">₹0</div>
                <div class="stat-label">Total Spent</div>
            </div>
        </div>

        <div class="dashboard-grid">
            <div class="dashboard-card" onclick="alert('Browse Products feature coming soon!')">
                <h3>🛍️ Browse Products</h3>
                <p>Explore our wide range of products across different categories</p>
            </div>

            <div class="dashboard-card" onclick="alert('My Orders feature coming soon!')">
                <h3>📦 My Orders</h3>
                <p>Track your current orders and view order history</p>
            </div>

            <div class="dashboard-card" onclick="alert('Shopping Cart feature coming soon!')">
                <h3>🛒 Shopping Cart</h3>
                <p>View and manage items in your shopping cart</p>
            </div>

            <div class="dashboard-card" onclick="alert('Wishlist feature coming soon!')">
                <h3>❤️ Wishlist</h3>
                <p>Save your favorite products for later purchase</p>
            </div>

            <div class="dashboard-card" onclick="alert('Profile Settings feature coming soon!')">
                <h3>⚙️ Profile Settings</h3>
                <p>Update your personal information and preferences</p>
            </div>

            <div class="dashboard-card" onclick="alert('Support feature coming soon!')">
                <h3>💬 Customer Support</h3>
                <p>Get help with your orders and account</p>
            </div>
        </div>
    </div>
</body>
</html>