<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout - Online Shopping</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f6f9;
            color: #333;
        }

        .container {
            width: 100%;
        }

        header {
            background-color: #222;
            color: white;
            padding: 20px 0;
            text-align: center;
        }

        nav {
            margin-top: 10px;
        }

        nav a {
            margin: 0 15px;
            color: #fff;
            text-decoration: none;
            font-weight: 500;
        }

        nav a:hover {
            color: #ff9800;
        }

        main {
            padding: 40px 5%;
        }

        h2 {
            margin-bottom: 30px;
            font-size: 28px;
        }

        .error {
            background-color: #ffebee;
            color: #c62828;
            padding: 12px 20px;
            border-radius: 5px;
            margin-bottom: 20px;
        }

        .checkout-container {
            display: flex;
            gap: 30px;
            flex-wrap: wrap;
        }

        .shipping-info, .order-summary {
            background-color: white;
            padding: 25px 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            flex: 1;
            min-width: 300px;
        }

        .shipping-info h3, .order-summary h3 {
            margin-bottom: 20px;
            font-size: 22px;
            color: #444;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
        }

        input[type="text"],
        input[type="email"],
        textarea,
        select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
        }

        textarea {
            resize: vertical;
        }

        .btn {
            padding: 10px 20px;
            background-color: #4caf50;
            border: none;
            border-radius: 6px;
            color: white;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .btn:hover {
            background-color: #388e3c;
        }

        .summary-items {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .summary-item {
            display: flex;
            justify-content: space-between;
            font-size: 16px;
            border-bottom: 1px dashed #ddd;
            padding-bottom: 6px;
        }

        .summary-total {
            margin-top: 20px;
            font-size: 18px;
            font-weight: bold;
            text-align: right;
        }

        footer {
            background-color: #222;
            color: white;
            text-align: center;
            padding: 15px;
            margin-top: 40px;
        }

        @media (max-width: 768px) {
            .checkout-container {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>Online Shopping</h1>
            <nav>
                <a href="index.jsp">Home</a>
                <a href="ProductServlet?action=list">Products</a>
                <a href="cart.jsp">Cart</a>
                <a href="UserServlet?action=logout">Logout (${sessionScope.user.name})</a>
            </nav>
        </header>
        
        <main>
            <h2>Checkout</h2>

            <c:if test="${not empty error}">
                <div class="error">${error}</div>
            </c:if>

            <div class="checkout-container">
                <div class="shipping-info">
                    <h3>Shipping Information</h3>
                    <form action="OrderServlet" method="post">
                        <input type="hidden" name="action" value="place">
                        
                        <div class="form-group">
                            <label for="name">Full Name:</label>
                            <input type="text" id="name" name="name" value="${sessionScope.user.name}" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="email">Email:</label>
                            <input type="email" id="email" name="email" value="${sessionScope.user.email}" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="phone">Phone:</label>
                            <input type="text" id="phone" name="phone" value="${sessionScope.user.phone}" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="address">Shipping Address:</label>
                            <textarea id="address" name="address" rows="3" required>${sessionScope.user.address}</textarea>
                        </div>
                        
                        <div class="form-group">
                            <label for="paymentMethod">Payment Method:</label>
                            <select id="paymentMethod" name="paymentMethod" required>
                                <option value="">Select Payment Method</option>
                                <option value="Credit Card">Credit Card</option>
                                <option value="Debit Card">Debit Card</option>
                                <option value="Cash on Delivery">Cash on Delivery</option>
                            </select>
                        </div>
                        
                        <button type="submit" class="btn">Place Order</button>
                    </form>
                </div>
                
                <div class="order-summary">
                    <h3>Order Summary</h3>
                    <c:if test="${not empty cartItems}">
                        <div class="summary-items">
                            <c:set var="total" value="0" />
                            <c:forEach var="item" items="${cartItems}">
                                <div class="summary-item">
                                    <span>${item.product.name} x ${item.quantity}</span>
                                    <span>$${item.product.price * item.quantity}</span>
                                </div>
                                <c:set var="total" value="${total + (item.product.price * item.quantity)}" />
                            </c:forEach>
                            <div class="summary-total">
                                <strong>Total: $${total}</strong>
                            </div>
                        </div>
                    </c:if>
                </div>
            </div>
        </main>

        <footer>
            <p>&copy; 2025 Online Shopping System. All rights reserved.</p>
        </footer>
    </div>
</body>
</html>
