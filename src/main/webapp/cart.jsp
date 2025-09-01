<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Shopping Cart - Online Shopping</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html, body {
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
            margin-bottom: 25px;
            font-size: 28px;
        }

        .message {
            background-color: #e1f5fe;
            color: #0277bd;
            padding: 12px 20px;
            border-radius: 5px;
            margin-bottom: 20px;
        }

        .cart-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            border-radius: 10px;
            overflow: hidden;
        }

        .cart-table th,
        .cart-table td {
            padding: 16px;
            border-bottom: 1px solid #eee;
            text-align: center;
        }

        .cart-table th {
            background-color: #f2f2f2;
        }

        .cart-product {
            display: flex;
            align-items: center;
            gap: 10px;
            text-align: left;
        }

        .cart-product img {
            width: 60px;
            height: 60px;
            object-fit: contain;
            border-radius: 6px;
        }

        input[type="number"] {
            width: 60px;
            padding: 6px;
            text-align: center;
        }

        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 5px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            transition: 0.3s;
        }

        .btn-primary {
            background-color: #4caf50;
            color: white;
        }

        .btn-primary:hover {
            background-color: #388e3c;
        }

        .btn-secondary {
            background-color: #2196f3;
            color: white;
        }

        .btn-secondary:hover {
            background-color: #1565c0;
        }

        .btn-danger {
            background-color: #f44336;
            color: white;
        }

        .btn-danger:hover {
            background-color: #c62828;
        }

        .cart-actions {
            margin-top: 25px;
            display: flex;
            justify-content: space-between;
            gap: 10px;
        }

        .empty-cart {
            text-align: center;
            margin-top: 50px;
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .empty-cart p {
            font-size: 18px;
            margin-bottom: 15px;
        }

        footer {
            background-color: #222;
            color: white;
            text-align: center;
            padding: 15px;
            margin-top: 40px;
        }

        @media (max-width: 768px) {
            .cart-product {
                flex-direction: column;
                align-items: center;
            }

            .cart-actions {
                flex-direction: column;
                align-items: center;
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
                <a href="products.jsp">Products</a>
                  <a href="orders.jsp">Orders</a>
                <a href="logout.jsp">Logout (${sessionScope.user.name})</a>
            </nav>
        </header>

        <main>
            <h2>Shopping Cart</h2>

            <c:if test="${not empty message}">
                <div class="message">${message}</div>
            </c:if>

            <c:if test="${not empty cartItems}">
                <div class="cart-items">
                    <table class="cart-table">
                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Price</th>
                                <th>Quantity</th>
                                <th>Total</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:set var="grandTotal" value="0" />
                            <c:forEach var="item" items="${cartItems}">
                                <tr>
                                    <td>
                                        <div class="cart-product">
                                            <img src="images/${item.product.image}" alt="${item.product.name}" onerror="this.src='images/default.jpg'">
                                            <span>${item.product.name}</span>
                                        </div>
                                    </td>
                                    <td>$${item.product.price}</td>
                                    <td>
                                        <form action="CartServlet" method="post" style="display: inline;">
                                            <input type="hidden" name="action" value="update">
                                            <input type="hidden" name="productId" value="${item.product.id}">
                                            <input type="number" name="quantity" value="${item.quantity}" min="1" max="10" onchange="this.form.submit()">
                                        </form>
                                    </td>
                                    <td>$${item.product.price * item.quantity}</td>
                                    <td>
                                        <form action="CartServlet" method="post" style="display: inline;">
                                            <input type="hidden" name="action" value="remove">
                                            <input type="hidden" name="productId" value="${item.product.id}">
                                            <button type="submit" class="btn btn-danger">Remove</button>
                                        </form>
                                    </td>
                                </tr>
                                <c:set var="grandTotal" value="${grandTotal + (item.product.price * item.quantity)}" />
                            </c:forEach>
                        </tbody>
                        <tfoot>
                            <tr>
                                <th colspan="3">Grand Total:</th>
                                <th>$${grandTotal}</th>
                                <th></th>
                            </tr>
                        </tfoot>
                    </table>

                    <div class="cart-actions">
                        <a href="ProductServlet?action=list" class="btn btn-secondary">Continue Shopping</a>
                        <a href="checkout.jsp" class="btn btn-primary">Proceed to Checkout</a>
                    </div>
                </div>
            </c:if>

            <c:if test="${empty cartItems}">
                <div class="empty-cart">
                    <p>Your cart is empty.</p>
                    <a href="products.jsp" class="btn btn-primary">Start Shopping</a>
                </div>
            </c:if>
        </main>

        
    </div>
</body>
</html>