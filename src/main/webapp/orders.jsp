<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Orders - Online Shopping</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f7fa;
            color: #333;
            margin: 0;
            padding: 0;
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
            color: #ffc107;
        }

        main {
            padding: 40px 5%;
        }

        h2 {
            font-size: 28px;
            margin-bottom: 30px;
            text-align: center;
        }

        .orders-list {
            display: flex;
            flex-direction: column;
            gap: 25px;
        }

        .order-card {
            background-color: white;
            padding: 25px 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #ddd;
            padding-bottom: 12px;
            margin-bottom: 15px;
        }

        .order-header h3 {
            margin: 0;
            font-size: 20px;
        }

        .order-date {
            color: #888;
            font-size: 14px;
        }

        .order-details p {
            margin: 5px 0;
        }

        .order-items {
            margin-top: 15px;
        }

        .order-items h4 {
            margin-bottom: 10px;
            font-size: 16px;
            color: #444;
        }

        .order-item {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px dashed #ccc;
        }

        .no-orders {
            background-color: white;
            padding: 40px;
            text-align: center;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .no-orders p {
            font-size: 18px;
            margin-bottom: 20px;
        }

        .btn {
            background-color: #007bff;
            padding: 10px 20px;
            border: none;
            color: white;
            text-decoration: none;
            font-weight: bold;
            border-radius: 6px;
            transition: background-color 0.3s ease;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        footer {
            background-color: #222;
            color: white;
            text-align: center;
            padding: 15px;
            margin-top: 40px;
        }

        @media (max-width: 768px) {
            .order-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 6px;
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
                <a href="cart.jsp">Cart</a>
                <a href="order-success.jsp">My Orders</a>
                <a href="UserServlet?action=logout">Logout (${sessionScope.user.name})</a>
            </nav>
        </header>

        <main>
            <h2>My Orders</h2>

            <c:if test="${not empty orders}">
                <div class="orders-list">
                    <c:forEach var="order" items="${orders}">
                        <div class="order-card">
                            <div class="order-header">
                                <h3>Order #${order.id}</h3>
                                <span class="order-date">
                                    <fmt:formatDate value="${order.orderDate}" pattern="MMM dd, yyyy" />
                                </span>
                            </div>

                            <div class="order-details">
                                <p><strong>Status:</strong> ${order.status}</p>
                                <p><strong>Total:</strong> $${order.total}</p>
                                <p><strong>Payment Method:</strong> ${order.paymentMethod}</p>
                                <p><strong>Shipping Address:</strong> ${order.shippingAddress}</p>
                            </div>

                            <div class="order-items">
                                <h4>Items:</h4>
                                <c:forEach var="item" items="${order.items}">
                                    <div class="order-item">
                                        <span>${item.product.name} x ${item.quantity}</span>
                                        <span>$${item.product.price * item.quantity}</span>
                                    </div>
                                </c:forEach>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:if>

            <c:if test="${empty orders}">
                <div class="no-orders">
                    <p>You haven't placed any orders yet.</p>
                    <a href="products.jsp" class="btn">Start Shopping</a>
                </div>
            </c:if>
        </main>

       
    </div>
</body>
</html>
