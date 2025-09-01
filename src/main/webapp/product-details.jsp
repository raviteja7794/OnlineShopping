<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${product.name} - Online Shopping</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html, body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f7fa;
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

        .product-details {
            display: flex;
            flex-wrap: wrap;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            gap: 40px;
        }

        .product-image {
            flex: 1;
            text-align: center;
        }

        .product-image img {
            max-width: 100%;
            max-height: 400px;
            object-fit: contain;
            border-radius: 10px;
        }

        .product-info {
            flex: 1;
        }

        .product-info h2 {
            font-size: 28px;
            margin-bottom: 15px;
        }

        .product-info p {
            margin: 8px 0;
            font-size: 16px;
        }

        .price {
            font-size: 22px;
            color: #4caf50;
            font-weight: bold;
        }

        .category {
            color: #777;
        }

        .btn {
            padding: 10px 18px;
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

        .add-to-cart {
            margin-top: 20px;
        }

        .add-to-cart input[type="number"] {
            width: 60px;
            padding: 6px;
            margin-right: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .error {
            background-color: #ffe5e5;
            color: #a00;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            margin-top: 40px;
        }

        .error a {
            color: #3f51b5;
            text-decoration: underline;
        }

        footer {
            background-color: #222;
            color: white;
            text-align: center;
            padding: 15px;
            margin-top: 30px;
        }

        @media (max-width: 768px) {
            .product-details {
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
                <a href="ProductServlet?action=list">Products</a>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <a href="cart.jsp">Cart</a>
                        <a href="UserServlet?action=logout">Logout (${sessionScope.user.name})</a>
                    </c:when>
                    <c:otherwise>
                        <a href="login.jsp">Login</a>
                        <a href="register.jsp">Register</a>
                    </c:otherwise>
                </c:choose>
            </nav>
        </header>

        <main>
            <c:if test="${not empty product}">
                <div class="product-details">
                    <div class="product-image">
                        <img src="images/${product.image}" alt="${product.name}" onerror="this.src='images/default.jpg'">
                    </div>

                    <div class="product-info">
                        <h2>${product.name}</h2>
                        <p class="category">Category: ${product.category}</p>
                        <p class="price">$${product.price}</p>
                        <p class="description">${product.description}</p>
                        <p class="stock">Stock: ${product.stock} items available</p>

                        <c:if test="${not empty sessionScope.user}">
                            <div class="add-to-cart">
                                <form action="CartServlet" method="post">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="productId" value="${product.id}">
                                    <label for="quantity">Quantity:</label>
                                    <input type="number" id="quantity" name="quantity" value="1" min="1" max="${product.stock}">
                                    <button type="submit" class="btn btn-primary">Add to Cart</button>
                                </form>
                            </div>
                        </c:if>

                        <c:if test="${empty sessionScope.user}">
                            <p><a href="login.jsp">Login</a> to add items to cart</p>
                        </c:if>
                    </div>
                </div>
            </c:if>

            <c:if test="${empty product}">
                <div class="error">
                    <p>Product not found.</p>
                    <a href="ProductServlet?action=list">Back to Products</a>
                </div>
            </c:if>
        </main>

        <footer>
            <p>&copy; 2025 Online Shopping System. All rights reserved.</p>
        </footer>
    </div>
</body>
</html>
