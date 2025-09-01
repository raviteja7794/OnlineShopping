<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Contact Us - Online Shopping System</title>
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
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }

        .page-header {
            text-align: center;
            margin-bottom: 50px;
            color: white;
        }

        .page-header h1 {
            font-size: 3em;
            margin-bottom: 10px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }

        .page-header p {
            font-size: 1.2em;
            opacity: 0.9;
        }

        .contact-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            margin-bottom: 50px;
        }

        .contact-form-section {
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            backdrop-filter: blur(10px);
        }

        .contact-info-section {
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            backdrop-filter: blur(10px);
        }

        .section-title {
            color: #2c3e50;
            font-size: 2em;
            margin-bottom: 25px;
            text-align: center;
            background: linear-gradient(45deg, #3498db, #2980b9);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .contact-form {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        label {
            font-weight: bold;
            color: #2c3e50;
            margin-bottom: 8px;
            font-size: 1.1em;
        }

        input, select, textarea {
            padding: 15px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: white;
        }

        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 10px rgba(52, 152, 219, 0.2);
            transform: translateY(-2px);
        }

        textarea {
            resize: vertical;
            min-height: 120px;
        }

        .submit-btn {
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: white;
            padding: 15px 30px;
            border: none;
            border-radius: 25px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 20px;
        }

        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(52, 152, 219, 0.4);
            background: linear-gradient(135deg, #2980b9, #3498db);
        }

        .contact-info {
            display: flex;
            flex-direction: column;
            gap: 25px;
        }

        .info-item {
            display: flex;
            align-items: center;
            gap: 20px;
            padding: 20px;
            background: linear-gradient(135deg, #f8f9fa, #e9ecef);
            border-radius: 15px;
            transition: all 0.3s ease;
            border-left: 5px solid #3498db;
        }

        .info-item:hover {
            transform: translateX(10px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .info-icon {
            font-size: 2em;
            color: #3498db;
            min-width: 60px;
            text-align: center;
        }

        .info-content h3 {
            color: #2c3e50;
            margin-bottom: 5px;
            font-size: 1.2em;
        }

        .info-content p {
            color: #7f8c8d;
            line-height: 1.6;
        }

        .quick-contact {
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            margin-bottom: 50px;
        }

        .quick-contact-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
            margin-top: 30px;
        }

        .quick-contact-item {
            text-align: center;
            padding: 30px 20px;
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: white;
            border-radius: 15px;
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .quick-contact-item:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(52, 152, 219, 0.4);
        }

        .quick-contact-item i {
            font-size: 3em;
            margin-bottom: 15px;
            display: block;
        }

        .quick-contact-item h3 {
            margin-bottom: 10px;
            font-size: 1.3em;
        }

        .faq-section {
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            margin-bottom: 50px;
        }

        .faq-item {
            margin-bottom: 20px;
            border: 1px solid #e0e0e0;
            border-radius: 10px;
            overflow: hidden;
        }

        .faq-question {
            background: #f8f9fa;
            padding: 20px;
            cursor: pointer;
            font-weight: bold;
            color: #2c3e50;
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: background 0.3s ease;
        }

        .faq-question:hover {
            background: #e9ecef;
        }

        .faq-answer {
            padding: 20px;
            display: none;
            background: white;
            color: #555;
            line-height: 1.6;
        }

        .faq-answer.active {
            display: block;
        }

        .social-media {
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            text-align: center;
        }

        .social-icons {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-top: 30px;
        }

        .social-icon {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5em;
            color: white;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .facebook { background: #3b5998; }
        .twitter { background: #1da1f2; }
        .instagram { background: #e4405f; }
        .linkedin { background: #0077b5; }
        .youtube { background: #ff0000; }

        .social-icon:hover {
            transform: translateY(-5px) scale(1.1);
            box-shadow: 0 10px 20px rgba(0,0,0,0.3);
        }

        @media (max-width: 768px) {
            .contact-grid {
                grid-template-columns: 1fr;
                gap: 30px;
            }
            
            .form-row {
                grid-template-columns: 1fr;
            }
            
            .page-header h1 {
                font-size: 2em;
            }
            
            .container {
                padding: 0 15px;
            }
        }

        .success-message {
            background: #d4edda;
            color: #155724;
            padding: 15px;
            border-radius: 5px;
            margin-top: 20px;
            display: none;
        }
    </style>
</head>

<body>
    <div class="welcome-bar">
        Contact Us - We're Here to Help!
    </div>

    <nav>
        <a href="index.jsp">Home</a>  
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Register</a>
        <a href="products.jsp">Products</a>
        <a href="aboutus.jsp">About Us</a>
    </nav>

    <div class="container">
        <div class="page-header">
            <h1>Get in Touch</h1>
            <p>We'd love to hear from you. Send us a message and we'll respond as soon as possible.</p>
        </div>

        <div class="quick-contact">
            <h2 class="section-title">Quick Contact Options</h2>
            <div class="quick-contact-grid">
                <div class="quick-contact-item" onclick="window.location.href='tel:+1-800-SHOP-NOW'">
                    <span>📞</span>
                    <h3>Call Us</h3>
                    <p>7780580248<br>Available 24/7</p>
                </div>
                <div class="quick-contact-item" onclick="window.location.href='mailto:support@onlineshop.com'">
                    <span>✉️</span>
                    <h3>Email Us</h3>
                    <p>info@cousinescollection.com<br>Response within 24 hours</p>
                </div>
                <div class="quick-contact-item" onclick="openChat()">
                    <span>💬</span>
                    <h3>Live Chat</h3>
                    <p>Chat with our support team<br>Online now</p>
                </div>
                <div class="quick-contact-item">
                    <span>🏪</span>
                    <h3>Visit Store</h3>
                    <p> D No 3-1-145/247 RR NAGAR KABELA VIJAYAWADA 520011</p>
                </div>
            </div>
        </div>

        <div class="contact-grid">
            <div class="contact-form-section">
                <h2 class="section-title">Send us a Message</h2>
                <form class="contact-form" id="contactForm" action="contactSubmit.jsp" method="post">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="firstName">First Name *</label>
                            <input type="text" id="firstName" name="firstName" required>
                        </div>
                        <div class="form-group">
                            <label for="lastName">Last Name *</label>
                            <input type="text" id="lastName" name="lastName" required>
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="email">Email Address *</label>
                            <input type="email" id="email" name="email" required>
                        </div>
                        <div class="form-group">
                            <label for="phone">Phone Number</label>
                            <input type="tel" id="phone" name="phone">
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="subject">Subject *</label>
                        <select id="subject" name="subject" required>
                            <option value="">Select a subject</option>
                            <option value="order-inquiry">Order Inquiry</option>
                            <option value="product-question">Product Question</option>
                            <option value="technical-support">Technical Support</option>
                            <option value="billing-issue">Billing Issue</option>
                            <option value="return-refund">Return/Refund</option>
                            <option value="complaint">Complaint</option>
                            <option value="suggestion">Suggestion</option>
                            <option value="other">Other</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="orderNumber">Order Number (if applicable)</label>
                        <input type="text" id="orderNumber" name="orderNumber" placeholder="Enter your order number">
                    </div>

                    <div class="form-group">
                        <label for="message">Message *</label>
                        <textarea id="message" name="message" placeholder="Please describe your inquiry in detail..." required></textarea>
                    </div>

                    <button type="submit" class="submit-btn">Send Message</button>
                    <div class="success-message" id="successMessage">
                        Thank you for your message! We'll get back to you within 24 hours.
                    </div>
                </form>
            </div>

            <div class="contact-info-section">
                <h2 class="section-title">Contact Information</h2>
                <div class="contact-info">
                    <div class="info-item">
                        <div class="info-icon">📍</div>
                        <div class="info-content">
                            <h3>Visit Our Store</h3>
                            <p>D No 3-1-145/247 RR NAGAR <br>KABELA<br>VIJAYAWADA 520011</p>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-icon">📞</div>
                        <div class="info-content">
                            <h3>Call Us</h3>
                            <p>Customer Service: +91 7780580248 SHOP-NOW Available 24/7</p>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-icon">✉️</div>
                        <div class="info-content">
                            <h3>Email Us</h3>
                            <p>General Inquiries: info@cousinescollection.com </p>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-icon">🕒</div>
                        <div class="info-content">
                            <h3>Business Hours</h3>
                            <p>Monday - Friday: 9:00 AM - 6:00 PM<br>Saturday: 10:00 AM - 4:00 PM<br>Sunday: Closed</p>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-icon">🌐</div>
                        <div class="info-content">
                            <h3>Online Support</h3>
                            <p>Live Chat: Available 24/7<br>Help Center: help.onlineshop.com<br>FAQ: Available online</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="faq-section">
            <h2 class="section-title">Frequently Asked Questions</h2>
            
            <div class="faq-item">
                <div class="faq-question" onclick="toggleFAQ(this)">
                    How can I track my order? <span>+</span>
                </div>
                <div class="faq-answer">
                    You can track your order by logging into your account and visiting the "My Orders" section. You'll receive a tracking number via email once your order ships.
                </div>
            </div>

            <div class="faq-item">
                <div class="faq-question" onclick="toggleFAQ(this)">
                    What is your return policy? <span>+</span>
                </div>
                <div class="faq-answer">
                    We offer a 30-day return policy for most items. Products must be in original condition with tags attached. Please contact our support team to initiate a return.
                </div>
            </div>

            <div class="faq-item">
                <div class="faq-question" onclick="toggleFAQ(this)">
                    How long does shipping take? <span>+</span>
                </div>
                <div class="faq-answer">
                    Standard shipping takes 3-5 business days, while express shipping takes 1-2 business days. International shipping may take 7-14 business days.
                </div>
            </div>

            <div class="faq-item">
                <div class="faq-question" onclick="toggleFAQ(this)">
                    Do you offer customer support? <span>+</span>
                </div>
                <div class="faq-answer">
                    Yes! We offer 24/7 customer support through live chat, email, and phone. Our support team is always ready to help you with any questions or concerns.
                </div>
            </div>
        </div>

        <div class="social-media">
            <h2 class="section-title">Follow Us</h2>
            <p>Stay connected with us on social media for updates, promotions, and more!</p>
            <div class="social-icons">
                <a href="#" class="social-icon facebook">f</a>
                <a href="#" class="social-icon twitter">🐦</a>
                <a href="#" class="social-icon instagram">📷</a>
                <a href="#" class="social-icon linkedin">💼</a>
                <a href="#" class="social-icon youtube">📺</a>
            </div>
        </div>
    </div>

    <script>
        // Form submission handling
        document.getElementById('contactForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            // Simulate form submission
            setTimeout(() => {
                document.getElementById('successMessage').style.display = 'block';
                this.reset();
                
                // Hide success message after 5 seconds
                setTimeout(() => {
                    document.getElementById('successMessage').style.display = 'none';
                }, 5000);
            }, 1000);
        });

        // FAQ toggle functionality
        function toggleFAQ(element) {
            const answer = element.nextElementSibling;
            const icon = element.querySelector('span');
            
            if (answer.classList.contains('active')) {
                answer.classList.remove('active');
                icon.textContent = '+';
            } else {
                // Close all other FAQs
                document.querySelectorAll('.faq-answer').forEach(item => {
                    item.classList.remove('active');
                });
                document.querySelectorAll('.faq-question span').forEach(span => {
                    span.textContent = '+';
                });
                
                // Open clicked FAQ
                answer.classList.add('active');
                icon.textContent = '−';
            }
        }

        // Live chat function
        function openChat() {
            alert('Live chat would open here. This would typically integrate with a chat service like Intercom, Zendesk, or similar.');
        }

        // Add animation on page load
        document.addEventListener('DOMContentLoaded', function() {
            const elements = document.querySelectorAll('.contact-form-section, .contact-info-section, .quick-contact, .faq-section, .social-media');
            
            elements.forEach((element, index) => {
                element.style.opacity = '0';
                element.style.transform = 'translateY(20px)';
                
                setTimeout(() => {
                    element.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
                    element.style.opacity = '1';
                    element.style.transform = 'translateY(0)';
                }, index * 200);
            });
        });

        // Form validation
        function validateForm() {
            const form = document.getElementById('contactForm');
            const inputs = form.querySelectorAll('input[required], select[required], textarea[required]');
            let isValid = true;

            inputs.forEach(input => {
                if (!input.value.trim()) {
                    input.style.borderColor = '#e74c3c';
                    isValid = false;
                } else {
                    input.style.borderColor = '#e0e0e0';
                }
            });

            return isValid;
        }
    </script>
</body>
</html>