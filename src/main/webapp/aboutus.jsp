<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>About Us - Online Shopping System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Arial', sans-serif;
        }

        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding-top: 150px;
            transition: background-image 0.5s ease;
        }

        .welcome-bar {
            position: fixed;
            top: 0;
            width: 100%;
            background: linear-gradient(90deg, #2196F3, #21CBF3);
            text-align: center;
            padding: 15px 0;
            font-size: 24px;
            font-weight: bold;
            color: white;
            z-index: 1000;
            box-shadow: 0 2px 10px rgba(0,0,0,0.3);
        }

        .welcome-bar:hover {
            text-decoration: none;
            color: #f0f8ff;
        }

        nav {
            position: fixed;
            top: 55px;
            width: 100%;
            display: flex;
            justify-content: center;
            gap: 30px;
            padding: 15px 0;
            z-index: 999;
            background: rgba(0,0,0,0.2);
            backdrop-filter: blur(10px);
        }

        nav a {
            color: white;
            text-decoration: none;
            font-weight: bold;
            font-size: 18px;
            cursor: pointer;
            padding: 8px 16px;
            border-radius: 20px;
            transition: all 0.3s ease;
        }

        nav a:hover {
            background: rgba(255,255,255,0.2);
            transform: translateY(-2px);
        }

        .container {
            max-width: 800px;
            margin: 30px auto;
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            backdrop-filter: blur(10px);
        }

        .about-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .about-header h1 {
            color: #2c3e50;
            font-size: 2.5em;
            margin-bottom: 10px;
            background: linear-gradient(45deg, #3498db, #2980b9);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .about-header p {
            color: #7f8c8d;
            font-size: 1.2em;
            font-style: italic;
        }

        .about-content {
            line-height: 1.8;
            color: #2c3e50;
        }

        .about-content h2 {
            color: #2980b9;
            margin-top: 30px;
            margin-bottom: 15px;
            font-size: 1.5em;
            border-bottom: 2px solid #3498db;
            padding-bottom: 5px;
        }

        .about-content p {
            margin-bottom: 15px;
            text-align: justify;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin: 30px 0;
        }

        .feature-card {
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: white;
            padding: 20px;
            border-radius: 15px;
            text-align: center;
            transform: translateY(0);
            transition: transform 0.3s ease;
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.3);
        }

        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(52, 152, 219, 0.5);
        }

        .feature-card h3 {
            margin-bottom: 10px;
            font-size: 1.2em;
        }

        .stats-section {
            background: linear-gradient(135deg, #f39c12, #e67e22);
            color: white;
            padding: 30px;
            border-radius: 15px;
            margin: 30px 0;
            text-align: center;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .stat-item {
            padding: 20px;
        }

        .stat-number {
            font-size: 2.5em;
            font-weight: bold;
            display: block;
        }

        .stat-label {
            font-size: 0.9em;
            opacity: 0.9;
        }

        .team-section {
            background: #ecf0f1;
            padding: 30px;
            border-radius: 15px;
            margin: 30px 0;
        }

        .team-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .team-member {
            background: white;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }

        .team-member:hover {
            transform: translateY(-5px);
        }

        .contact-info {
            background: linear-gradient(135deg, #27ae60, #2ecc71);
            color: white;
            padding: 30px;
            border-radius: 15px;
            margin: 30px 0;
        }

        .contact-info h2 {
            color: white;
            border-bottom: 2px solid rgba(255,255,255,0.3);
        }

        @media (max-width: 768px) {
            .container {
                margin: 20px;
                padding: 20px;
            }
            
            .about-header h1 {
                font-size: 2em;
            }
            
            .features-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>
    <div class="welcome-bar">
        Welcome to Our Online Shopping System
    </div>

    <nav>
        <a href="index.jsp">Home</a>  
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Register</a>
        <a href="products.jsp">Products</a>
        <a href="contact.jsp">Contact</a>
    </nav>

    <div class="container">
        <div class="about-header">
            <h1>About Our Online Shopping System</h1>
            <p>Your trusted destination for quality products and exceptional service</p>
        </div>

        <div class="about-content">
            <p>Welcome to our comprehensive online shopping platform, where technology meets convenience to bring you an unparalleled shopping experience. Since our inception, we have been dedicated to revolutionizing the way people shop online by providing a seamless, secure, and user-friendly platform.</p>

            <h2>Our Mission</h2>
            <p>To create a world-class online shopping experience that connects customers with quality products while ensuring complete satisfaction, security, and convenience. We strive to make online shopping accessible, enjoyable, and trustworthy for everyone.</p>

            <h2>Our Vision</h2>
            <p>To become the leading online shopping destination that customers trust and love, known for our innovative technology, exceptional customer service, and commitment to quality.</p>

            <h2>What We Offer</h2>
            <div class="features-grid">
                <div class="feature-card">
                    <h3>🛍️ Wide Product Range</h3>
                    <p>Thousands of products across multiple categories to meet all your needs</p>
                </div>
                <div class="feature-card">
                    <h3>🔒 Secure Shopping</h3>
                    <p>Advanced security measures to protect your personal and payment information</p>
                </div>
                <div class="feature-card">
                    <h3>🚚 Fast Delivery</h3>
                    <p>Quick and reliable delivery options to get your products when you need them</p>
                </div>
                <div class="feature-card">
                    <h3>💳 Easy Payments</h3>
                    <p>Multiple payment options including credit cards, digital wallets, and more</p>
                </div>
                <div class="feature-card">
                    <h3>📱 User-Friendly Interface</h3>
                    <p>Intuitive design that makes shopping easy and enjoyable on any device</p>
                </div>
                <div class="feature-card">
                    <h3>🎧 24/7 Support</h3>
                    <p>Round-the-clock customer support to assist you with any queries or concerns</p>
                </div>
            </div>

            <div class="stats-section">
                <h2>Our Achievements</h2>
                <div class="stats-grid">
                    <div class="stat-item">
                        <span class="stat-number">50K+</span>
                        <span class="stat-label">Happy Customers</span>
                    </div>
                    <div class="stat-item">
                        <span class="stat-number">10K+</span>
                        <span class="stat-label">Products</span>
                    </div>
                    <div class="stat-item">
                        <span class="stat-number">100+</span>
                        <span class="stat-label">Brands</span>
                    </div>
                    <div class="stat-item">
                        <span class="stat-number">99.5%</span>
                        <span class="stat-label">Customer Satisfaction</span>
                    </div>
                </div>
            </div>

            <h2>Our Values</h2>
            <p><strong>Customer First:</strong> Every decision we make is centered around providing the best possible experience for our customers.</p>
            <p><strong>Quality Assurance:</strong> We partner only with trusted suppliers and brands to ensure product quality and authenticity.</p>
            <p><strong>Innovation:</strong> We continuously innovate our platform with the latest technology to enhance user experience.</p>
            <p><strong>Trust & Security:</strong> We maintain the highest standards of security and privacy to protect our customers' information.</p>
            <p><strong>Sustainability:</strong> We are committed to environmentally responsible practices in our operations and partnerships.</p>

            <div class="team-section">
                <h2>Meet Our Team</h2>
                <div class="team-grid">
                    <div class="team-member">
                        <h3>Development Team</h3>
                        <p>Experienced developers creating robust and scalable solutions</p>
                    </div>
                    <div class="team-member">
                        <h3>Customer Support</h3>
                        <p>Dedicated support specialists ensuring customer satisfaction</p>
                    </div>
                    <div class="team-member">
                        <h3>Quality Assurance</h3>
                        <p>Rigorous testing team ensuring platform reliability</p>
                    </div>
                    <div class="team-member">
                        <h3>Product Management</h3>
                        <p>Curating the best products for our customers</p>
                    </div>
                </div>
            </div>

            <h2>Why Choose Us?</h2>
            <p>Our online shopping system stands out because of our commitment to excellence in every aspect of the shopping experience. From our carefully curated product selection to our responsive customer service, we ensure that every interaction with our platform is positive and memorable.</p>
            
            <p>We understand that online shopping should be convenient, secure, and enjoyable. That's why we've invested heavily in creating a platform that not only meets but exceeds customer expectations. Our advanced search functionality, personalized recommendations, and streamlined checkout process make shopping with us a pleasure.</p>

            <div class="contact-info">
                <h2>Get in Touch</h2>
                <p><strong>Email:</strong> info@cousinescollection.com</p>
                <p><strong>Phone:</strong> +91 7780580248</p>
                <p><strong>Address:</strong> D No 3-1-145/247 RR NAGAR KABELA VIJAYAWADA 520011 </p>
                <p><strong>Business Hours:</strong> Monday - Saturday: 9:00 AM - 6:00 PM</p>
                <p>Follow us on social media for the latest updates and special offers!</p>
            </div>
        </div>
    </div>

    <script>
        // Add smooth scrolling effect
        document.addEventListener('DOMContentLoaded', function() {
            const container = document.querySelector('.container');
            container.style.opacity = '0';
            container.style.transform = 'translateY(20px)';
            
            setTimeout(() => {
                container.style.transition = 'opacity 0.8s ease, transform 0.8s ease';
                container.style.opacity = '1';
                container.style.transform = 'translateY(0)';
            }, 100);
        });

        // Add parallax effect to feature cards
        window.addEventListener('scroll', function() {
            const cards = document.querySelectorAll('.feature-card');
            const scrolled = window.pageYOffset;
            
            cards.forEach((card, index) => {
                const rate = scrolled * -0.5;
                card.style.transform = `translateY(${rate}px)`;
            });
        });
    </script>
</body>
</html>