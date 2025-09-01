<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products - Online Shopping</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html, body {
            width: 100%;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f7f8fa;
            color: #333;
        }

        .container {
            width: 100%;
        }

        header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 0;
            text-align: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        header h1 {
            font-size: 2.5rem;
            margin-bottom: 10px;
        }

        nav {
            margin-top: 15px;
        }

        nav a {
            margin: 0 20px;
            color: #fff;
            text-decoration: none;
            font-weight: 500;
            padding: 8px 16px;
            border-radius: 20px;
            transition: all 0.3s ease;
        }

        nav a:hover {
            background: rgba(255,255,255,0.2);
            transform: translateY(-2px);
        }

        main {
            padding: 40px 5%;
            max-width: 1400px;
            margin: 0 auto;
        }

        .products-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .products-header h2 {
            font-size: 2.2rem;
            color: #333;
            margin-bottom: 10px;
        }

        .search-filter {
            margin: 30px 0;
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 15px;
            padding: 20px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        .search-filter input[type="text"],
        .search-filter select {
            padding: 12px 16px;
            font-size: 1rem;
            border-radius: 8px;
            border: 2px solid #e0e0e0;
            transition: all 0.3s ease;
            min-width: 200px;
        }

        .search-filter input[type="text"]:focus,
        .search-filter select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,0.1);
        }

        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
            font-size: 1rem;
            display: inline-block;
        }

        .btn-secondary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-secondary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102,126,234,0.4);
        }

        .btn-primary {
            background: linear-gradient(135deg, #4CAF50 0%, #45a049 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(76,175,80,0.4);
        }

        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            margin-top: 30px;
        }

        .product-card {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            text-align: center;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .product-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }

        .product-card:hover::before {
            left: 100%;
        }

        .product-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.15);
        }

        .product-image-container {
            position: relative;
            margin-bottom: 20px;
            overflow: hidden;
            border-radius: 10px;
        }

        .product-card img {
            width: 100%;
            height: 250px;
            object-fit: cover;
            transition: transform 0.3s ease;
        }

        .product-card:hover img {
            transform: scale(1.05);
        }

        .product-badge {
            position: absolute;
            top: 10px;
            right: 10px;
            background: #ff6b6b;
            color: white;
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 0.8rem;
            font-weight: bold;
        }

        .product-card h3 {
            margin: 15px 0 8px;
            font-size: 1.3rem;
            color: #333;
        }

        .category {
            font-size: 0.9rem;
            color: #888;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 10px;
        }

        .price {
            font-size: 1.4rem;
            font-weight: bold;
            color: #4CAF50;
            margin: 10px 0;
        }

        .original-price {
            font-size: 1rem;
            color: #999;
            text-decoration: line-through;
            margin-right: 10px;
        }

        .description {
            font-size: 0.95rem;
            color: #666;
            margin: 15px 0;
            line-height: 1.5;
        }

        .product-actions {
            margin-top: 20px;
            display: flex;
            gap: 10px;
            justify-content: center;
            align-items: center;
            flex-wrap: wrap;
        }

        .product-actions form {
            margin: 0;
            display: inline-flex;
            gap: 5px;
            align-items: center;
        }

        input[type="number"] {
            width: 60px;
            padding: 8px;
            text-align: center;
            border-radius: 5px;
            border: 2px solid #e0e0e0;
            font-size: 1rem;
        }

        .rating {
            margin: 10px 0;
        }

        .stars {
            color: #ffc107;
            font-size: 1.1rem;
        }

        .no-products {
            text-align: center;
            font-size: 1.5rem;
            color: #999;
            margin-top: 60px;
            padding: 40px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        footer {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-align: center;
            padding: 30px;
            margin-top: 50px;
        }

        @media (max-width: 768px) {
            .search-filter {
                flex-direction: column;
                align-items: center;
            }

            .search-filter input[type="text"],
            .search-filter select {
                min-width: 250px;
            }

            .product-grid {
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 20px;
            }

            .product-actions {
                flex-direction: column;
                gap: 8px;
            }

            header h1 {
                font-size: 2rem;
            }

            nav a {
                margin: 5px 10px;
                display: inline-block;
            }
        }

        /* Additional styles for stock status */
        .stock-status {
            font-size: 0.85rem;
            font-weight: bold;
            margin: 5px 0;
        }

        .in-stock {
            color: #4CAF50;
        }

        .low-stock {
            color: #ff9800;
        }

        .out-of-stock {
            color: #f44336;
        }

        .disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>🛍️ Fashion Store</h1>
            <nav>
                <a href="index.jsp">🏠 Home</a>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <a href="cart.jsp">🛒 Cart</a>
                        <a href="logout.jsp">Logout (${sessionScope.user.name})</a>
                    </c:when>
                    <c:otherwise>
                        <a href="login.jsp">👤 Login</a>
                        <a href="register.jsp">📝 Register</a>
                        <a href="aboutus.jsp">📝 AboutUs</a>
                        <a href="contact.jsp">📝 contact</a>
                    </c:otherwise>
                </c:choose>
            </nav>
        </header>

        <main>
            <div class="products-header">
                <h2>Our Products</h2>
                <p>Discover the latest fashion trends and styles</p>
            </div>

            <div class="search-filter">
                <form action="ProductServlet" method="get">
                    <input type="hidden" name="action" value="search">
                    <input type="text" name="keyword" placeholder="🔍 Search products..." value="${param.keyword}">
                    <select name="category">
                        <option value="">All Categories</option>
                        <option value="Electronics" ${param.category == 'Electronics' ? 'selected' : ''}>📱 Electronics</option>
                        <option value="Clothing" ${param.category == 'Clothing' ? 'selected' : ''}>👕 Clothing</option>
                        <option value="Shoes" ${param.category == 'Shoes' ? 'selected' : ''}>👟 Shoes</option>
                        <option value="Accessories" ${param.category == 'Accessories' ? 'selected' : ''}>👜 Accessories</option>
                        <option value="Books" ${param.category == 'Books' ? 'selected' : ''}>📚 Books</option>
                        <option value="Home" ${param.category == 'Home' ? 'selected' : ''}>🏠 Home</option>
                    </select>
                    <select name="priceRange">
                        <option value="">All Prices</option>
                        <option value="0-50" ${param.priceRange == '0-50' ? 'selected' : ''}>$0 - $50</option>
                        <option value="51-100" ${param.priceRange == '51-100' ? 'selected' : ''}>$51 - $100</option>
                        <option value="101-200" ${param.priceRange == '101-200' ? 'selected' : ''}>$101 - $200</option>
                        <option value="200+" ${param.priceRange == '200+' ? 'selected' : ''}>$200+</option>
                    </select>
                    <button type="submit" class="btn btn-secondary">🔍 Search</button>
                </form>
            </div>

            <c:if test="${not empty products}">
                <div class="product-grid">
                    <c:forEach var="product" items="${products}">
                        <div class="product-card">
                            <div class="product-image-container">
                                <img src="images/${product.image}" alt="${product.name}" 
                                     onerror="this.src='https://via.placeholder.com/400x400/f0f0f0/999999?text=${product.name}'">
                                <c:if test="${product.discount > 0}">
                                    <div class="product-badge">-${product.discount}%</div>
                                </c:if>
                                <c:if test="${product.isNew}">
                                    <div class="product-badge" style="background: #2196f3;">New</div>
                                </c:if>
                                <c:if test="${product.isBestSeller}">
                                    <div class="product-badge" style="background: #ff9800;">Best Seller</div>
                                </c:if>
                            </div>
                            
                            <h3>${product.name}</h3>
                            <p class="category">${product.category}</p>
                            
                            <!-- Rating Display -->
                            <c:if test="${not empty product.rating}">
                                <div class="rating">
                                    <span class="stars">
                                        <c:forEach begin="1" end="5" var="i">
                                            <c:choose>
                                                <c:when test="${i <= product.rating}">★</c:when>
                                                <c:otherwise>☆</c:otherwise>
                                            </c:choose>
                                        </c:forEach>
                                    </span>
                                    <span>(${product.rating}/5)</span>
                                </div>
                            </c:if>
                            
                            <!-- Price Display -->
                            <div class="price">
                                <c:if test="${not empty product.originalPrice and product.originalPrice > product.price}">
                                    <span class="original-price">$${product.originalPrice}</span>
                                </c:if>
                                $${product.price}
                            </div>
                            
                            <!-- Stock Status -->
                            <c:choose>
                                <c:when test="${product.stock > 10}">
                                    <p class="stock-status in-stock">✅ In Stock</p>
                                </c:when>
                                <c:when test="${product.stock > 0 and product.stock <= 10}">
                                    <p class="stock-status low-stock">⚠️ Only ${product.stock} left</p>
                                </c:when>
                                <c:otherwise>
                                    <p class="stock-status out-of-stock">❌ Out of Stock</p>
                                </c:otherwise>
                            </c:choose>
                            
                            <p class="description">${product.description}</p>
                            
                            <div class="product-actions">
                                <a href="ProductServlet?action=view&id=${product.id}" class="btn btn-secondary">👁️ View Details</a>
                                
                                <c:if test="${not empty sessionScope.user and product.stock > 0}">
                                    <form action="CartServlet" method="post" style="display: inline-flex; gap: 5px; align-items: center;">
                                        <input type="hidden" name="action" value="add">
                                        <input type="hidden" name="productId" value="${product.id}">
                                        <input type="number" name="quantity" value="1" min="1" max="${product.stock > 10 ? 10 : product.stock}">
                                        <button type="submit" class="btn btn-primary">🛒 Add to Cart</button>
                                    </form>
                                </c:if>
                                
                                <c:if test="${empty sessionScope.user}">
                                    <a href="login.jsp" class="btn btn-primary">🔐 Login to Buy</a>
                                </c:if>
                                
                                <c:if test="${product.stock <= 0}">
                                    <button class="btn btn-primary disabled" disabled>Out of Stock</button>
                                </c:if>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:if>
            
            <!-- Sample Products Data for Testing (Remove in production) -->
            <c:if test="${empty products and empty param.keyword}">
                <div class="product-grid">
                    <!-- Sample Product 1 - Denim Jeans -->
                    <div class="product-card">
                        <div class="product-image-container">
                            <img src="https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=400&h=400&fit=crop" alt="Classic Denim Jeans">
                            <div class="product-badge">Best Seller</div>
                        </div>
                        <h3>Classic Denim Jeans</h3>
                        <p class="category">Clothing</p>
                        <div class="rating">
                            <span class="stars">★★★★☆</span>
                            <span>(4.5/5)</span>
                        </div>
                        <div class="price">
                            <span class="original-price">$120.00</span>
                            $89.99
                        </div>
                        <p class="stock-status in-stock">✅ In Stock</p>
                        <p class="description">Premium quality denim jeans with perfect fit. Comfortable and stylish for everyday wear.</p>
                        <div class="product-actions">
                            <a href="#" class="btn btn-secondary">👁️ View Details</a>
                            <c:if test="${not empty sessionScope.user}">
                                <form action="CartServlet" method="post" style="display: inline-flex; gap: 5px; align-items: center;">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="productId" value="1">
                                    <input type="number" name="quantity" value="1" min="1" max="10">
                                    <button type="submit" class="btn btn-primary">🛒 Add to Cart</button>
                                </form>
                            </c:if>
                            <c:if test="${empty sessionScope.user}">
                                <a href="login.jsp" class="btn btn-primary">🔐 Login to Buy</a>
                            </c:if>
                        </div>
                    </div>

                    <!-- Sample Product 2 - Cotton Shirt -->
                    <div class="product-card">
                        <div class="product-image-container">
                            <img src="https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400&h=400&fit=crop" alt="Cotton Casual Shirt">
                            <div class="product-badge" style="background: #2196f3;">New</div>
                        </div>
                        <h3>Cotton Casual Shirt</h3>
                        <p class="category">Clothing</p>
                        <div class="rating">
                            <span class="stars">★★★★☆</span>
                            <span>(4.2/5)</span>
                        </div>
                        <div class="price">
                            <span class="original-price">$75.00</span>
                            $49.99
                        </div>
                        <p class="stock-status in-stock">✅ In Stock</p>
                        <p class="description">Soft cotton shirt perfect for casual occasions. Available in multiple colors.</p>
                        <div class="product-actions">
                            <a href="#" class="btn btn-secondary">👁️ View Details</a>
                            <c:if test="${not empty sessionScope.user}">
                                <form action="CartServlet" method="post" style="display: inline-flex; gap: 5px; align-items: center;">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="productId" value="2">
                                    <input type="number" name="quantity" value="1" min="1" max="10">
                                    <button type="submit" class="btn btn-primary">🛒 Add to Cart</button>
                                </form>
                            </c:if>
                            <c:if test="${empty sessionScope.user}">
                                <a href="login.jsp" class="btn btn-primary">🔐 Login to Buy</a>
                            </c:if>
                        </div>
                    </div>

                    <!-- Sample Product 3 - Running Sneakers -->
                    <div class="product-card">
                        <div class="product-image-container">
                            <img src="https://images.unsplash.com/photo-1549298916-b41d501d3772?w=400&h=400&fit=crop" alt="Running Sneakers">
                            <div class="product-badge" style="background: #ff9800;">Popular</div>
                        </div>
                        <h3>Running Sneakers</h3>
                        <p class="category">Shoes</p>
                        <div class="rating">
                            <span class="stars">★★★★★</span>
                            <span>(4.8/5)</span>
                        </div>
                        <div class="price">
                            <span class="original-price">$160.00</span>
                            $129.99
                        </div>
                        <p class="stock-status low-stock">⚠️ Only 3 left</p>
                        <p class="description">Lightweight running shoes with excellent cushioning and support for all-day comfort.</p>
                        <div class="product-actions">
                            <a href="#" class="btn btn-secondary">👁️ View Details</a>
                            <c:if test="${not empty sessionScope.user}">
                                <form action="CartServlet" method="post" style="display: inline-flex; gap: 5px; align-items: center;">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="productId" value="3">
                                    <input type="number" name="quantity" value="1" min="1" max="3">
                                    <button type="submit" class="btn btn-primary">🛒 Add to Cart</button>
                                </form>
                            </c:if>
                            <c:if test="${empty sessionScope.user}">
                                <a href="login.jsp" class="btn btn-primary">🔐 Login to Buy</a>
                            </c:if>
                        </div>
                    </div>

                    <!-- Sample Product 4 - Leather Boots -->
                    <div class="product-card">
                        <div class="product-image-container">
                            <img src="https://images.unsplash.com/photo-1608256246200-53e635b5b65f?w=400&h=400&fit=crop" alt="Leather Boots">
                            <div class="product-badge" style="background: #9c27b0;">Premium</div>
                        </div>
                        <h3>Leather Boots</h3>
                        <p class="category">Shoes</p>
                        <div class="rating">
                            <span class="stars">★★★★★</span>
                            <span>(4.7/5)</span>
                        </div>
                        <div class="price">
                            <span class="original-price">$250.00</span>
                            $199.99
                        </div>
                        <p class="stock-status in-stock">✅ In Stock</p>
                        <p class="description">Genuine leather boots with superior craftsmanship. Durable and stylish.</p>
                        <div class="product-actions">
                            <a href="#" class="btn btn-secondary">👁️ View Details</a>
                            <c:if test="${not empty sessionScope.user}">
                                <form action="CartServlet" method="post" style="display: inline-flex; gap: 5px; align-items: center;">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="productId" value="4">
                                    <input type="number" name="quantity" value="1" min="1" max="10">
                                    <button type="submit" class="btn btn-primary">🛒 Add to Cart</button>
                                </form>
                            </c:if>
                            <c:if test="${empty sessionScope.user}">
                                <a href="login.jsp" class="btn btn-primary">🔐 Login to Buy</a>
                            </c:if>
                        </div>
                    </div>

                    <!-- Sample Product 5 - Summer T-Shirt -->
                    <div class="product-card">
                        <div class="product-image-container">
                            <img src="https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=400&fit=crop" alt="Summer T-Shirt">
                            <div class="product-badge" style="background: #e91e63;">Sale</div>
                        </div>
                        <h3>Summer T-Shirt</h3>
                        <p class="category">Clothing</p>
                        <div class="rating">
                            <span class="stars">★★★★☆</span>
                            <span>(4.3/5)</span>
                        </div>
                        <div class="price">
                            <span class="original-price">$45.00</span>
                            $29.99
                        </div>
                        <p class="stock-status in-stock">✅ In Stock</p>
                        <p class="description">Breathable cotton t-shirt perfect for summer days. Comfortable and trendy.</p>
                        <div class="product-actions">
                            <a href="#" class="btn btn-secondary">👁️ View Details</a>
                            <c:if test="${not empty sessionScope.user}">
                                <form action="CartServlet" method="post" style="display: inline-flex; gap: 5px; align-items: center;">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="productId" value="5">
                                    <input type="number" name="quantity" value="1" min="1" max="10">
                                    <button type="submit" class="btn btn-primary">🛒 Add to Cart</button>
                                </form>
                            </c:if>
                            <c:if test="${empty sessionScope.user}">
                                <a href="login.jsp" class="btn btn-primary">🔐 Login to Buy</a>
                            </c:if>
                        </div>
                    </div>
                    
                     <div class="product-card">
                        <div class="product-image-container">
                            <img src="https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400&h=400&fit=crop" alt="Cotton Casual Shirt">
                            <div class="product-badge" style="background: #2196f3;">New</div>
                        </div>
                        <h3>Cotton Casual Shirt</h3>
                        <p class="category">Clothing</p>
                        <div class="rating">
                            <span class="stars">★★★★☆</span>
                            <span>(4.2/5)</span>
                        </div>
                        <div class="price">
                            <span class="original-price">$75.00</span>
                            $49.99
                        </div>
                        <p class="stock-status in-stock">✅ In Stock</p>
                        <p class="description">Soft cotton shirt perfect for casual occasions. Available in multiple colors.</p>
                        <div class="product-actions">
                            <a href="#" class="btn btn-secondary">👁️ View Details</a>
                            <c:if test="${not empty sessionScope.user}">
                                <form action="CartServlet" method="post" style="display: inline-flex; gap: 5px; align-items: center;" 
                                      onsubmit="return addToCart(this, 'Cotton Casual Shirt')">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="productId" value="2">
                                    <input type="number" name="quantity" value="1" min="1" max="10">
                                    <button type="submit" class="btn btn-primary">🛒 Add to Cart</button>
                                </form>
                            </c:if>
                            <c:if test="${empty sessionScope.user}">
                                <a href="login.jsp" class="btn btn-primary">🔐 Login to Buy</a>
                            </c:if>
                        </div>
                    </div>

                    <!-- Sample Product 6 - Leather Handbag -->
                    <div class="product-card">
                        <div class="product-image-container">
                            <img src="https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&h=400&fit=crop" alt="Leather Handbag">
                            <div class="product-badge" style="background: #795548;">Trendy</div>
                        </div>
                        <h3>Leather Handbag</h3>
                        <p class="category">Accessories</p>
                        <div class="rating">
                            <span class="stars">★★★★★</span>
                            <span>(4.6/5)</span>
                        </div>
                        <div class="price">
                            <span class="original-price">$120.00</span>
                            $89.99
                        </div>
                        <p class="stock-status in-stock">✅ In Stock</p>
                        <p class="description">Stylish leather handbag with multiple compartments. Perfect for daily use.</p>
                        <div class="product-actions">
                            <a href="#" class="btn btn-secondary">👁️ View Details</a>
                            <c:if test="${not empty sessionScope.user}">
                                <form action="CartServlet" method="post" style="display: inline-flex; gap: 5px; align-items: center;">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="productId" value="6">
                                    <input type="number" name="quantity" value="1" min="1" max="10">
                                    <button type="submit" class="btn btn-primary">🛒 Add to Cart</button>
                                </form>
                            </c:if>
                            <c:if test="${empty sessionScope.user}">
                                <a href="login.jsp" class="btn btn-primary">🔐 Login to Buy</a>
                            </c:if>
                        </div>
                    </div>
                </div>
            </c:if>
        </main>

    </div>
</body>
</html>