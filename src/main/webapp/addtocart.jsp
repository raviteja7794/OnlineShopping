<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, javax.servlet.http.*, javax.servlet.*" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
    // Get product details from request parameters
    String productId = request.getParameter("productId");
    String productName = request.getParameter("productName");
    String productPrice = request.getParameter("productPrice");
    String productImage = request.getParameter("productImage");
    String quantityStr = request.getParameter("quantity");
    
    // Default quantity to 1 if not specified
    int quantity = 1;
    if (quantityStr != null && !quantityStr.isEmpty()) {
        try {
            quantity = Integer.parseInt(quantityStr);
        } catch (NumberFormatException e) {
            quantity = 1;
        }
    }
    
    // Get or create cart from session
    HttpSession userSession = request.getSession();
    Map<String, Map<String, Object>> cart = (Map<String, Map<String, Object>>) userSession.getAttribute("cart");
    
    if (cart == null) {
        cart = new HashMap<String, Map<String, Object>>();
    }
    
    String message = "";
    String messageType = "";
    
    // Add item to cart if product details are provided
    if (productId != null && productName != null && productPrice != null) {
        Map<String, Object> item = new HashMap<String, Object>();
        
        // Check if item already exists in cart
        if (cart.containsKey(productId)) {
            Map<String, Object> existingItem = cart.get(productId);
            int existingQuantity = (Integer) existingItem.get("quantity");
            item.put("quantity", existingQuantity + quantity);
        } else {
            item.put("quantity", quantity);
        }
        
        item.put("name", productName);
        item.put("price", Double.parseDouble(productPrice));
        item.put("image", productImage != null ? productImage : "default-product.jpg");
        
        cart.put(productId, item);
        userSession.setAttribute("cart", cart);
        
        message = productName + " has been added to your cart!";
        messageType = "success";
    }
    
    // Calculate cart totals
    double cartTotal = 0.0;
    int totalItems = 0;
    
    for (Map<String, Object> item : cart.values()) {
        double price = (Double) item.get("price");
        int qty = (Integer) item.get("quantity");
        cartTotal += price * qty;
        totalItems += qty;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart - Online Store</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f5f5f5;
            color: #333;
        }
        
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 1rem 0;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .nav {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .logo {
            font-size: 1.8rem;
            font-weight: bold;
        }
        
        .cart-count {
            background: #ff4757;
            color: white;
            border-radius: 50%;
            padding: 0.3rem 0.6rem;
            font-size: 0.9rem;
            margin-left: 0.5rem;
        }
        
        .container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 2rem;
        }
        
        .message {
            padding: 1rem;
            border-radius: 8px;
            margin-bottom: 2rem;
            font-weight: bold;
        }
        
        .success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .cart-section {
            background: white;
            border-radius: 12px;
            padding: 2rem;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            margin-bottom: 2rem;
        }
        
        .section-title {
            font-size: 1.8rem;
            margin-bottom: 1.5rem;
            color: #333;
            border-bottom: 3px solid #667eea;
            padding-bottom: 0.5rem;
        }
        
        .cart-item {
            display: flex;
            align-items: center;
            padding: 1.5rem;
            border: 1px solid #eee;
            border-radius: 8px;
            margin-bottom: 1rem;
            background: #fafafa;
            transition: transform 0.2s ease;
        }
        
        .cart-item:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        
        .item-image {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 8px;
            margin-right: 1rem;
        }
        
        .item-details {
            flex-grow: 1;
        }
        
        .item-name {
            font-size: 1.2rem;
            font-weight: bold;
            margin-bottom: 0.5rem;
            color: #333;
        }
        
        .item-price {
            color: #667eea;
            font-size: 1.1rem;
            font-weight: bold;
        }
        
        .item-quantity {
            margin: 0 2rem;
            text-align: center;
        }
        
        .quantity-label {
            display: block;
            font-size: 0.9rem;
            color: #666;
            margin-bottom: 0.3rem;
        }
        
        .quantity-value {
            background: #667eea;
            color: white;
            padding: 0.5rem;
            border-radius: 20px;
            min-width: 40px;
            display: inline-block;
        }
        
        .item-total {
            text-align: right;
            font-size: 1.2rem;
            font-weight: bold;
            color: #27ae60;
        }
        
        .cart-summary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem;
            border-radius: 12px;
            text-align: center;
        }
        
        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 1rem;
            font-size: 1.1rem;
        }
        
        .total-row {
            border-top: 2px solid rgba(255,255,255,0.3);
            padding-top: 1rem;
            font-size: 1.3rem;
            font-weight: bold;
        }
        
        .btn {
            background: #ff4757;
            color: white;
            padding: 1rem 2rem;
            border: none;
            border-radius: 25px;
            font-size: 1.1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
            margin-top: 1rem;
        }
        
        .btn:hover {
            background: #ff3742;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(255,71,87,0.3);
        }
        
        .empty-cart {
            text-align: center;
            padding: 3rem;
            color: #666;
        }
        
        .empty-cart-icon {
            font-size: 4rem;
            margin-bottom: 1rem;
        }
        
        .continue-shopping {
            background: #667eea;
            margin-right: 1rem;
        }
        
        .continue-shopping:hover {
            background: #5a67d8;
        }
        
        .add-product-form {
            background: white;
            padding: 2rem;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            margin-bottom: 2rem;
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
        
        .form-group input {
            width: 100%;
            padding: 0.8rem;
            border: 2px solid #ddd;
            border-radius: 8px;
            font-size: 1rem;
            transition: border-color 0.3s ease;
        }
        
        .form-group input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,0.1);
        }
        
        .form-row {
            display: flex;
            gap: 1rem;
        }
        
        .form-row .form-group {
            flex: 1;
        }
    </style>
</head>
<body>
    <header class="header">
        <nav class="nav">
            <div class="logo">🛒 Online Store</div>
            <div>
                <span>Cart</span>
                <span class="cart-count"><%= totalItems %></span>
            </div>
        </nav>
    </header>

    <div class="container">
        <% if (!message.isEmpty()) { %>
            <div class="message <%= messageType %>">
                <%= message %>
            </div>
        <% } %>

        <!-- Add Product Form for Testing -->
        <div class="add-product-form">
            <h2 class="section-title">Add Product to Cart (Demo)</h2>
            <form method="post" action="">
                <div class="form-row">
                    <div class="form-group">
                        <label for="productId">Product ID</label>
                        <input type="text" id="productId" name="productId" placeholder="e.g., PROD001" required>
                    </div>
                    <div class="form-group">
                        <label for="productName">Product Name</label>
                        <input type="text" id="productName" name="productName" placeholder="e.g., Smartphone" required>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="productPrice">Price ($)</label>
                        <input type="number" id="productPrice" name="productPrice" step="0.01" placeholder="e.g., 299.99" required>
                    </div>
                    <div class="form-group">
                        <label for="quantity">Quantity</label>
                        <input type="number" id="quantity" name="quantity" value="1" min="1" required>
                    </div>
                </div>
                <div class="form-group">
                    <label for="productImage">Image URL (optional)</label>
                    <input type="url" id="productImage" name="productImage" placeholder="https://example.com/image.jpg">
                </div>
                <button type="submit" class="btn">Add to Cart</button>
            </form>
        </div>

        <!-- Cart Items -->
        <div class="cart-section">
            <h2 class="section-title">Shopping Cart (<%= totalItems %> items)</h2>
            
            <% if (cart.isEmpty()) { %>
                <div class="empty-cart">
                    <div class="empty-cart-icon">🛒</div>
                    <h3>Your cart is empty</h3>
                    <p>Add some products to get started!</p>
                </div>
            <% } else { %>
                <% for (Map.Entry<String, Map<String, Object>> entry : cart.entrySet()) { 
                    String id = entry.getKey();
                    Map<String, Object> item = entry.getValue();
                    String name = (String) item.get("name");
                    double price = (Double) item.get("price");
                    int qty = (Integer) item.get("quantity");
                    String image = (String) item.get("image");
                    double itemTotal = price * qty;
                %>
                    <div class="cart-item">
                        <img src="<%= image %>" alt="<%= name %>" class="item-image" 
                             onerror="this.src='data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iODAiIGhlaWdodD0iODAiIHZpZXdCb3g9IjAgMCA4MCA4MCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjRjBGMEYwIi8+CjxwYXRoIGQ9Ik00MCAyMEM0Ni42Mjc0IDIwIDUyIDI1LjM3MjYgNTIgMzJDNTIgMzguNjI3NCA0Ni42Mjc0IDQ0IDQwIDQ0QzMzLjM3MjYgNDQgMjggMzguNjI3NCAyOCAzMkMyOCAyNS4zNzI2IDMzLjM3MjYgMjAgNDAgMjBaIiBmaWxsPSIjQ0NDQ0NDIi8+CjxwYXRoIGQ9Ik0yMCA1MkgyMEM2MCA1MiA2MCA2MCA2MCA2MEgyMEMyMCA2MCAyMCA1MiAyMCA1MloiIGZpbGw9IiNDQ0NDQ0MiLz4KPC9zdmc+'">
                        <div class="item-details">
                            <div class="item-name"><%= name %></div>
                            <div class="item-price">$<%= String.format("%.2f", price) %></div>
                        </div>
                        <div class="item-quantity">
                            <span class="quantity-label">Qty</span>
                            <span class="quantity-value"><%= qty %></span>
                        </div>
                        <div class="item-total">
                            $<%= String.format("%.2f", itemTotal) %>
                        </div>
                    </div>
                <% } %>
            <% } %>
        </div>

        <!-- Cart Summary -->
        <% if (!cart.isEmpty()) { %>
            <div class="cart-summary">
                <div class="summary-row">
                    <span>Total Items:</span>
                    <span><%= totalItems %></span>
                </div>
                <div class="summary-row">
                    <span>Subtotal:</span>
                    <span>$<%= String.format("%.2f", cartTotal) %></span>
                </div>
                <div class="summary-row">
                    <span>Tax (8%):</span>
                    <span>$<%= String.format("%.2f", cartTotal * 0.08) %></span>
                </div>
                <div class="summary-row">
                    <span>Shipping:</span>
                    <span>$5.99</span>
                </div>
                <div class="summary-row total-row">
                    <span>Total:</span>
                    <span>$<%= String.format("%.2f", cartTotal + (cartTotal * 0.08) + 5.99) %></span>
                </div>
                <a href="checkout.jsp" class="btn">Proceed to Checkout</a>
                <a href="products.jsp" class="btn continue-shopping">Continue Shopping</a>
            </div>
        <% } %>
    </div>

    <script>
        // Auto-hide success messages after 3 seconds
        setTimeout(function() {
            var messages = document.querySelectorAll('.message.success');
            messages.forEach(function(msg) {
                msg.style.opacity = '0';
                msg.style.transition = 'opacity 0.5s ease';
                setTimeout(function() {
                    msg.style.display = 'none';
                }, 500);
            });
        }, 3000);
    </script>
</body>
</html>