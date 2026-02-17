<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Library Management System - Welcome</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            overflow-x: hidden;
        }
        .hero {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 100px 0;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        .hero::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -10%;
            width: 500px;
            height: 500px;
            background: rgba(255,255,255,0.1);
            border-radius: 50%;
        }
        .hero h1 {
            font-size: 48px;
            font-weight: 700;
            margin-bottom: 20px;
            position: relative;
            z-index: 1;
        }
        .hero p {
            font-size: 20px;
            margin-bottom: 40px;
            position: relative;
            z-index: 1;
            opacity: 0.95;
        }
        .cta-buttons {
            position: relative;
            z-index: 1;
        }
        .cta-buttons a {
            padding: 12px 40px;
            font-size: 16px;
            font-weight: 600;
            margin: 10px;
            border-radius: 50px;
            transition: all 0.3s ease;
        }
        .btn-cta-primary {
            background: white;
            color: #667eea;
        }
        .btn-cta-primary:hover {
            background: #f0f0f0;
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }
        .btn-cta-secondary {
            background: transparent;
            color: white;
            border: 2px solid white;
        }
        .btn-cta-secondary:hover {
            background: white;
            color: #667eea;
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }
        .features {
            padding: 80px 0;
        }
        .feature-card {
            text-align: center;
            padding: 40px 20px;
            border-radius: 12px;
            transition: all 0.3s ease;
            background: white;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            height: 100%;
        }
        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 12px 24px rgba(102, 126, 234, 0.2);
        }
        .feature-icon {
            font-size: 48px;
            color: #667eea;
            margin-bottom: 20px;
        }
        .feature-card h4 {
            color: #333;
            font-weight: 600;
            margin-bottom: 15px;
        }
        .feature-card p {
            color: #666;
            font-size: 14px;
            line-height: 1.6;
        }
        .stats {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 80px 0;
        }
        .stat-item {
            text-align: center;
            padding: 30px;
        }
        .stat-number {
            font-size: 48px;
            font-weight: 700;
            margin-bottom: 10px;
        }
        .stat-label {
            font-size: 16px;
            opacity: 0.95;
        }
        .footer {
            background: #333;
            color: white;
            padding: 40px 0;
            text-align: center;
        }
        .navbar-brand {
            font-weight: 700;
            font-size: 20px;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">
                <i class="bi bi-book"></i> Library Management
            </a>
            <div class="ms-auto">
                <a href="login.jsp" class="btn btn-outline-light btn-sm me-2">Login</a>
                <a href="signup.jsp" class="btn btn-light btn-sm">Sign Up</a>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero">
        <div class="container">
            <h1><i class="bi bi-library"></i> Library Management System</h1>
            <p>Discover, Borrow, and Manage Your Reading Journey</p>
            <div class="cta-buttons">
                <a href="login.jsp" class="btn btn-cta-primary">Login</a>
                <a href="signup.jsp" class="btn btn-cta-secondary">Create Account</a>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features bg-light">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="display-5 fw-bold mb-3">Why Choose Us?</h2>
                <p class="lead text-muted">Explore a world of books with modern management tools</p>
            </div>
            <div class="row g-4">
                <div class="col-md-6 col-lg-3">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-search"></i>
                        </div>
                        <h4>Easy Search</h4>
                        <p>Find books by title, author, or genre with our powerful search functionality</p>
                    </div>
                </div>
                <div class="col-md-6 col-lg-3">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-bookmark-check"></i>
                        </div>
                        <h4>Quick Borrow</h4>
                        <p>Borrow books instantly with just one click and manage your collection</p>
                    </div>
                </div>
                <div class="col-md-6 col-lg-3">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-clock-history"></i>
                        </div>
                        <h4>Track History</h4>
                        <p>Keep track of all your borrowing history and due dates</p>
                    </div>
                </div>
                <div class="col-md-6 col-lg-3">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-shield-check"></i>
                        </div>
                        <h4>Secure Access</h4>
                        <p>Your account and data are protected with secure authentication</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="stats">
        <div class="container">
            <div class="row">
                <div class="col-md-3">
                    <div class="stat-item">
                        <div class="stat-number">5000+</div>
                        <div class="stat-label">Books Available</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-item">
                        <div class="stat-number">10K+</div>
                        <div class="stat-label">Active Readers</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-item">
                        <div class="stat-number">50K+</div>
                        <div class="stat-label">Books Borrowed</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-item">
                        <div class="stat-number">98%</div>
                        <div class="stat-label">Satisfaction Rate</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Call to Action -->
    <section class="py-5 bg-light">
        <div class="container text-center">
            <h2 class="display-5 fw-bold mb-4">Ready to Start?</h2>
            <p class="lead mb-4 text-muted">Join thousands of readers enjoying our library today</p>
            <div>
                <a href="signup.jsp" class="btn btn-primary btn-lg me-3">Get Started</a>
                <a href="login.jsp" class="btn btn-outline-primary btn-lg">Sign In</a>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="row mb-4">
                <div class="col-md-4 mb-3">
                    <h5><i class="bi bi-book"></i> Library System</h5>
                    <p class="small text-white">Your gateway to a world of knowledge and entertainment</p>
                </div>
                <div class="col-md-4 mb-3">
                    <h5>Quick Links</h5>
                    <ul class="list-unstyled small">
                        <li><a href="login.jsp" class="text-white text-decoration-none">Login</a></li>
                        <li><a href="signup.jsp" class="text-white text-decoration-none">Sign Up</a></li>
                    </ul>
                </div>
                <div class="col-md-4 mb-3">
                    <h5>Contact</h5>
                    <p class="small text-white">
                        Email: info@library.com<br>
                        Phone: +1 (555) 123-4567
                    </p>
                </div>
            </div>
            <hr class="bg-secondary">
            <p class="mb-0">&copy; 2025 Library Management System. All rights reserved.</p>
            <p class="small mt-2 mb-0" style="color: white; font-weight: 600;">⭐ Made by <strong>Arnav Singh</strong></p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>