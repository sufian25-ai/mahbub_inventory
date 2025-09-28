<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <meta name="description" content="TMI Inventory Management System - Streamline your business operations with our comprehensive inventory management solution">

        <title>TMI Inventory Management System</title>

        <!-- Fonts -->
        <link rel="preconnect" href="https://fonts.bunny.net">
        <link href="https://fonts.bunny.net/css?family=figtree:400,500,600,700&display=swap" rel="stylesheet" />

        <!-- Styles -->
        <style>
            /* Custom professional styling */
            :root {
                --primary: #2563eb;
                --primary-dark: #1d4ed8;
                --secondary: #64748b;
                --light: #f8fafc;
                --dark: #1e293b;
                --accent: #0ea5e9;
                --success: #10b981;
                --warning: #f59e0b;
                --danger: #ef4444;
                --gray-100: #f1f5f9;
                --gray-200: #e2e8f0;
            }
            
            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
            }
            
            body {
                font-family: 'Figtree', sans-serif;
                color: #334155;
                line-height: 1.6;
                background-color: #f8fafc;
            }
            
            .container {
                width: 100%;
                max-width: 1200px;
                margin: 0 auto;
                padding: 0 1.5rem;
            }
            
            /* Navigation */
            .navbar {
                position: fixed;
                top: 0;
                left: 0;
                right: 0;
                z-index: 50;
                background-color: rgba(255, 255, 255, 0.95);
                backdrop-filter: blur(8px);
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
                padding: 1rem 0;
            }
            
            .nav-container {
                display: flex;
                justify-content: space-between;
                align-items: center;
            }
            
            .logo {
                font-weight: 700;
                font-size: 1.5rem;
                color: var(--dark);
                display: flex;
                align-items: center;
            }
            
            .logo-accent {
                color: var(--primary);
            }
            
            .nav-links {
                display: flex;
                gap: 2rem;
                align-items: center;
            }
            
            .nav-link {
                font-weight: 500;
                color: var(--secondary);
                transition: color 0.2s ease;
            }
            
            .nav-link:hover {
                color: var(--primary);
            }
            
            .btn {
                display: inline-flex;
                align-items: center;
                justify-content: center;
                padding: 0.625rem 1.5rem;
                font-weight: 600;
                border-radius: 0.5rem;
                transition: all 0.2s ease;
                text-decoration: none;
            }
            
            .btn-primary {
                background-color: var(--primary);
                color: white;
            }
            
            .btn-primary:hover {
                background-color: var(--primary-dark);
                transform: translateY(-1px);
            }
            
            .btn-outline {
                border: 1px solid var(--gray-200);
                color: var(--secondary);
                background: transparent;
            }
            
            .btn-outline:hover {
                border-color: var(--primary);
                color: var(--primary);
            }
            
            /* Hero Section */
            .hero {
                padding-top: 8rem;
                padding-bottom: 6rem;
                position: relative;
                overflow: hidden;
            }
            
            .hero-content {
                max-width: 1200px;
                margin: 0 auto;
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 4rem;
                align-items: center;
            }
            
            .hero-text {
                padding: 0 1.5rem;
            }
            
            .hero-title {
                font-size: 3.5rem;
                font-weight: 800;
                line-height: 1.1;
                color: var(--dark);
                margin-bottom: 1.5rem;
            }
            
            .title-accent {
                color: var(--primary);
                position: relative;
                display: inline-block;
            }
            
            .title-accent::after {
                content: '';
                position: absolute;
                bottom: 0;
                left: 0;
                width: 100%;
                height: 30%;
                background-color: rgba(37, 99, 235, 0.1);
                z-index: -1;
            }
            
            .hero-description {
                font-size: 1.25rem;
                color: var(--secondary);
                margin-bottom: 2.5rem;
            }
            
            .hero-actions {
                display: flex;
                gap: 1rem;
            }
            
            .hero-visual {
                position: relative;
            }
            
            .dashboard-mockup {
                width: 100%;
                border-radius: 1rem;
                box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.1);
                transform: perspective(1000px) rotateY(-10deg);
                transition: transform 0.5s ease;
            }
            
            .dashboard-mockup:hover {
                transform: perspective(1000px) rotateY(0);
            }
            
            /* Features Section */
            .features {
                padding: 6rem 0;
                background: linear-gradient(to bottom, #ffffff, #f8fafc);
            }
            
            .section-header {
                text-align: center;
                max-width: 700px;
                margin: 0 auto 4rem;
            }
            
            .section-subtitle {
                color: var(--primary);
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 0.05em;
                margin-bottom: 1rem;
            }
            
            .section-title {
                font-size: 2.5rem;
                font-weight: 700;
                color: var(--dark);
                margin-bottom: 1.5rem;
            }
            
            .section-description {
                font-size: 1.125rem;
                color: var(--secondary);
            }
            
            .features-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                gap: 2rem;
            }
            
            .feature-card {
                background: white;
                border-radius: 1rem;
                padding: 2rem;
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
                transition: all 0.3s ease;
                height: 100%;
                display: flex;
                flex-direction: column;
                border: 1px solid var(--gray-200);
            }
            
            .feature-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.1);
            }
            
            .feature-icon {
                width: 3.5rem;
                height: 3.5rem;
                border-radius: 0.75rem;
                display: flex;
                align-items: center;
                justify-content: center;
                margin-bottom: 1.5rem;
            }
            
            .icon-blue {
                background-color: rgba(37, 99, 235, 0.1);
                color: var(--primary);
            }
            
            .icon-green {
                background-color: rgba(16, 185, 129, 0.1);
                color: var(--success);
            }
            
            .icon-purple {
                background-color: rgba(139, 92, 246, 0.1);
                color: #8b5cf6;
            }
            
            .icon-red {
                background-color: rgba(239, 68, 68, 0.1);
                color: var(--danger);
            }
            
            .icon-orange {
                background-color: rgba(245, 158, 11, 0.1);
                color: var(--warning);
            }
            
            .icon-teal {
                background-color: rgba(6, 182, 212, 0.1);
                color: #06b6d4;
            }
            
            .feature-title {
                font-size: 1.25rem;
                font-weight: 600;
                color: var(--dark);
                margin-bottom: 1rem;
            }
            
            .feature-description {
                color: var(--secondary);
                margin-bottom: 1.5rem;
                flex-grow: 1;
            }
            
            /* Footer */
            .footer {
                background-color: var(--dark);
                color: white;
                padding: 4rem 0 2rem;
            }
            
            .footer-content {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 3rem;
                margin-bottom: 3rem;
            }
            
            .footer-brand {
                display: flex;
                flex-direction: column;
                gap: 1rem;
            }
            
            .footer-logo {
                font-size: 1.5rem;
                font-weight: 700;
                color: white;
            }
            
            .footer-description {
                color: #94a3b8;
                max-width: 300px;
            }
            
            .footer-heading {
                font-size: 1.125rem;
                font-weight: 600;
                margin-bottom: 1.25rem;
                color: white;
            }
            
            .footer-links {
                list-style: none;
                display: flex;
                flex-direction: column;
                gap: 0.75rem;
            }
            
            .footer-link {
                color: #94a3b8;
                text-decoration: none;
                transition: color 0.2s ease;
            }
            
            .footer-link:hover {
                color: white;
            }
            
            .footer-bottom {
                padding-top: 2rem;
                border-top: 1px solid #334155;
                display: flex;
                justify-content: space-between;
                align-items: center;
                flex-wrap: wrap;
                gap: 1rem;
            }
            
            .copyright {
                color: #94a3b8;
            }
            
            /* Responsive adjustments */
            @media (max-width: 968px) {
                .hero-content {
                    grid-template-columns: 1fr;
                    text-align: center;
                    gap: 3rem;
                }
                
                .hero-title {
                    font-size: 2.5rem;
                }
                
                .hero-actions {
                    justify-content: center;
                }
                
                .dashboard-mockup {
                    max-width: 80%;
                    margin: 0 auto;
                }
            }
            
            @media (max-width: 640px) {
                .hero-title {
                    font-size: 2rem;
                }
                
                .hero-description {
                    font-size: 1.125rem;
                }
                
                .hero-actions {
                    flex-direction: column;
                }
                
                .nav-links {
                    display: none;
                }
                
                .mobile-menu-btn {
                    display: block;
                }
                
                .section-title {
                    font-size: 2rem;
                }
            }
        </style>
    </head>
    <body>
        <!-- Navigation -->
        <nav class="navbar">
            <div class="container nav-container">
                <a href="#" class="logo">
                    Mahbub  <span class="logo-accent">Inventory System</span>
                </a>
                
                <div class="nav-links">
                    <a href="#features" class="nav-link">Features</a>
                    @if (Route::has('login'))
                        @auth
                            <a href="{{ url('/dashboard') }}" class="nav-link">Dashboard</a>
                        @else
                            <a href="{{ route('login') }}" class="nav-link">Login</a>
                            @if (Route::has('register'))
                                <a href="{{ route('register') }}" class="btn btn-primary">Register</a>
                            @endif
                        @endauth
                    @endif
                </div>
            </div>
        </nav>

        <!-- Hero Section -->
        <section class="hero">
            <div class="container hero-content">
                <div class="hero-text">
                    <h1 class="hero-title">
                        Streamline Your <span class="title-accent">Inventory Management</span> System
                    </h1>
                    <p class="hero-description">
                        Efficiently track products, manage orders, handle suppliers, and optimize your supply chain with our comprehensive inventory management solution.
                    </p>
                    <div class="hero-actions">
                        @auth
                            <a href="{{ url('/dashboard') }}" class="btn btn-primary">Go to Dashboard</a>
                        @else
                            <a href="{{ route('register') }}" class="btn btn-primary">Get Started</a>
                            <a href="{{ route('login') }}" class="btn btn-outline">Sign In</a>
                        @endauth
                    </div>
                </div>
                <div class="hero-visual">
                    <img src="{{ asset('static/Capture.PNG') }}" alt="Dashboard Preview" class="dashboard-mockup">
                </div>
            </div>
        </section>

        <!-- Features Section -->
        <section class="features" id="features">
            <div class="container">
                <div class="section-header">
                    <p class="section-subtitle">Features</p>
                    <h2 class="section-title">Everything You Need to Manage Your Inventory</h2>
                    <p class="section-description">
                        Our comprehensive system provides all the tools you need to efficiently manage your products, orders, suppliers, and more.
                    </p>
                </div>
                
                <div class="features-grid">
                    <!-- Product Management -->
                    <div class="feature-card">
                        <div class="feature-icon icon-blue">
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4"/>
                            </svg>
                        </div>
                        <h3 class="feature-title">Product Management</h3>
                        <p class="feature-description">
                            Organize and track your products with detailed information including categories, units, and pricing. Easily manage your inventory levels and product details.
                        </p>
                    </div>
                    
                    <!-- Order Processing -->
                    <div class="feature-card">
                        <div class="feature-icon icon-green">
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                            </svg>
                        </div>
                        <h3 class="feature-title">Order Processing</h3>
                        <p class="feature-description">
                            Streamline your order management process with customer details, order tracking, and status updates. Handle sales orders efficiently from creation to fulfillment.
                        </p>
                    </div>
                    
                    <!-- Supplier Management -->
                    <div class="feature-card">
                        <div class="feature-icon icon-purple">
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"/>
                            </svg>
                        </div>
                        <h3 class="feature-title">Supplier Management</h3>
                        <p class="feature-description">
                            Maintain comprehensive supplier information and manage your supply chain relationships. Track supplier types and streamline procurement processes.
                        </p>
                    </div>
                    
                    <!-- Purchase Management -->
                    <div class="feature-card">
                        <div class="feature-icon icon-red">
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M3 3h2l.4 2M7 13h10l4-8H5.4m0 0L7 13m0 0l-1.1 5H19M7 13l-1.1-5m1.1 5l1.1 5M9 21h6m-3-3v3"/>
                            </svg>
                        </div>
                        <h3 class="feature-title">Purchase Management</h3>
                        <p class="feature-description">
                            Handle purchase orders and track procurement activities. Manage supplier relationships and ensure timely delivery of goods and services.
                        </p>
                    </div>
                    
                    <!-- Quotation System -->
                    <div class="feature-card">
                        <div class="feature-icon icon-orange">
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M9 7h6m0 10v-3m-3 3h.01M9 17h.01M9 14h.01M12 14h.01M15 11h.01M12 11h.01M9 11h.01M7 21h10a2 2 0 002-2V5a2 2 0 00-2-2H7a2 2 0 00-2 2v14a2 2 0 002 2z"/>
                            </svg>
                        </div>
                        <h3 class="feature-title">Quotation System</h3>
                        <p class="feature-description">
                            Create and manage quotations for potential sales. Track quotation statuses and convert them into orders when accepted by customers.
                        </p>
                    </div>
                    
                    <!-- Reports & Analytics -->
                    <div class="feature-card">
                        <div class="feature-icon icon-teal">
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"/>
                            </svg>
                        </div>
                        <h3 class="feature-title">Reports & Analytics</h3>
                        <p class="feature-description">
                            Generate comprehensive reports on inventory levels, sales performance, and supplier metrics. Make data-driven decisions with powerful analytics.
                        </p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Footer -->
        <footer class="footer">
            <div class="container">
                <div class="footer-content">
                    <div class="footer-brand">
                        <div class="footer-logo">Mahbub Inventory System</div>
                        <p class="footer-description">
                            Streamline your business operations with our comprehensive inventory management solution.
                        </p>
                    </div>
                    
                    <div>
                        <h4 class="footer-heading">Product</h4>
                        <ul class="footer-links">
                            <li><a href="#" class="footer-link">Features</a></li>
                            <li><a href="#" class="footer-link">Pricing</a></li>
                            <li><a href="#" class="footer-link">Case Studies</a></li>
                        </ul>
                    </div>
                    
                    <div>
                        <h4 class="footer-heading">Resources</h4>
                        <ul class="footer-links">
                            <li><a href="#" class="footer-link">Blog</a></li>
                            <li><a href="#" class="footer-link">Documentation</a></li>
                            <li><a href="#" class="footer-link">Support</a></li>
                        </ul>
                    </div>
                    
                    <div>
                        <h4 class="footer-heading">Company</h4>
                        <ul class="footer-links">
                            <li><a href="#" class="footer-link">About Us</a></li>
                            <li><a href="#" class="footer-link">Contact</a></li>
                            <li><a href="#" class="footer-link">Privacy Policy</a></li>
                        </ul>
                    </div>
                </div>
                
                <div class="footer-bottom">
                    <p class="copyright">&copy; {{ date('Y') }} Mahbub Inventory Management System. All rights reserved.</p>
                    <p class="copyright">Built with Mahbub</p>
                </div>
            </div>
        </footer>
    </body>
</html>