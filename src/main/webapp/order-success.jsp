<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Confirmed - Online Shopping</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f7fa;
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
            padding: 60px 5%;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .success-message {
            background-color: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
            max-width: 600px;
            width: 100%;
            text-align: center;
        }

        .success-message h2 {
            color: #28a745;
            font-size: 28px;
            margin-bottom: 15px;
        }

        .success-message p {
            font-size: 16px;
            margin-bottom: 25px;
            color: #555;
        }

        .order-confirmation {
            background-color: #f1f1f1;
            padding: 20px;
            border-radius: 8px;
            text-align: left;
            margin-bottom: 30px;
        }

        .order-confirmation h3 {
            margin-top: 0;
            font-size: 20px;
            margin-bottom: 10px;
            color: #444;
        }

        .order-confirmation p {
            margin: 6px 0;
            font-size: 15px;
        }

        .success-actions {
            display: flex;
            justify-content: center;
            gap: 15px;
        }

        .btn {
            text-decoration: none;
            padding: 12px 24px;
            border-radius: 6px;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }

        .btn-primary {
            background-color: #007bff;
            color: white;
        }

        .btn-primary:hover {
            background-color: #0056b3;
        }

        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }

        .btn-secondary:hover {
            background-color: #5a6268;
        }

        footer {
            background-color: #222;
            color: white;
            text-align: center;
            padding: 15px;
            margin-top: 40px;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>Online Shopping</h1>
            <nav>
                <a href="index.jsp">Home</a>
                <a href="products.jsp">Products</a>
                <a href="orders.jsp">My Orders</a>
                <a href="logout.jsp">Logout (${sessionScope.user.name})</a>
            </nav>
        </header>
        
        <main>
            <div class="success-message">
                <h2>Order Confirmed!</h2>
                <p>Thank you for your order. Your order has been successfully placed.</p>
                
                <c:if test="${not empty order}">
                    <div class="order-confirmation">
                        <h3>Order Details</h3>
                        <p><strong>Order ID:</strong> ${order.id}</p>
                        <p><strong>Total Amount:</strong> $${order.total}</p>
                        <p><strong>Payment Method:</strong> ${order.paymentMethod}</p>
                        <p><strong>Estimated Delivery:</strong> 3-5 business days</p>
                    </div>
                </c:if>
                
                <div class="success-actions">
                    <a href="orders.jsp" class="btn btn-primary">View My Orders</a>
                    <a href="products.jsp" class="btn btn-secondary">Continue Shopping</a>
                </div>
            </div>
        </main>
        
       
    </div>
</body>
</html>
