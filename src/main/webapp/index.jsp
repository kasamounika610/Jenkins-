<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NexusShop - Modern E-Commerce</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #0a2540;
            --accent: #00d4ff;
            --light: #f6f9fc;
            --dark: #1a1a1a;
            --gray: #7a7a7a;
            --success: #28a745;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            color: var(--dark);
            background-color: white;
            line-height: 1.6;
        }

        h1, h2, h3, h4 {
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
        }

        .container {
            width: 100%;
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* Header Styles */
        header {
            background-color: white;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .header-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 0;
        }

        .logo {
            font-size: 28px;
            font-weight: 700;
            color: var(--primary);
            text-decoration: none;
            font-family: 'Poppins', sans-serif;
        }

        .logo span {
            color: var(--accent);
        }

        nav ul {
            display: flex;
            list-style: none;
        }

        nav ul li {
            margin: 0 15px;
            position: relative;
        }

        nav ul li a {
            text-decoration: none;
            color: var(--dark);
            font-weight: 500;
            transition: color 0.3s;
            display: flex;
            align-items: center;
        }

        nav ul li a:hover {
            color: var(--accent);
        }

        nav ul li a i {
            margin-right: 5px;
        }

        .dropdown {
            position: relative;
        }

        .dropdown-content {
            display: none;
            position: absolute;
            background-color: white;
            min-width: 200px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
            z-index: 1;
            border-radius: 8px;
            padding: 10px 0;
            top: 100%;
            left: 0;
        }

        .dropdown:hover .dropdown-content {
            display: block;
        }

        .dropdown-content a {
            padding: 10px 20px;
            display: block;
            color: var(--dark);
        }

        .dropdown-content a:hover {
            background-color: var(--light);
        }

        .search-bar {
            display: flex;
            align-items: center;
            background-color: var(--light);
            border-radius: 30px;
            padding: 8px 15px;
            width: 250px;
        }

        .search-bar input {
            border: none;
            background: transparent;
            width: 100%;
            padding: 5px;
            outline: none;
        }

        .search-bar button {
            background: transparent;
            border: none;
            color: var(--gray);
            cursor: pointer;
        }

        .header-icons {
            display: flex;
            align-items: center;
        }

        .header-icons a {
            margin-left: 20px;
            color: var(--dark);
            position: relative;
            text-decoration: none;
        }

        .header-icons a:hover {
            color: var(--accent);
        }

        .cart-count {
            position: absolute;
            top: -8px;
            right: -8px;
            background-color: var(--accent);
            color: white;
            border-radius: 50%;
            width: 18px;
            height: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 10px;
            font-weight: bold;
        }

        .mobile-menu-btn {
            display: none;
            background: none;
            border: none;
            font-size: 24px;
            cursor: pointer;
        }

        /* Hero Section */
        .hero {
            height: 500px;
            background: linear-gradient(rgba(10, 37, 64, 0.7), rgba(10, 37, 64, 0.7)), 
                        url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1600&q=80');
            background-size: cover;
            background-position: center;
            display: flex;
            align-items: center;
            color: white;
            text-align: center;
        }

        .hero-content {
            max-width: 800px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .hero h1 {
            font-size: 48px;
            margin-bottom: 20px;
        }

        .hero p {
            font-size: 18px;
            margin-bottom: 30px;
        }

        .btn {
            display: inline-block;
            padding: 12px 30px;
            border-radius: 30px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            margin: 0 10px;
        }

        .btn-primary {
            background-color: var(--accent);
            color: white;
        }

        .btn-primary:hover {
            background-color: #00b8e0;
            transform: translateY(-2px);
        }

        .btn-secondary {
            background-color: transparent;
            color: white;
            border: 2px solid white;
        }

        .btn-secondary:hover {
            background-color: rgba(255, 255, 255, 0.1);
            transform: translateY(-2px);
        }

        /* Categories Section */
        .section-title {
            text-align: center;
            margin: 60px 0 30px;
        }

        .section-title h2 {
            font-size: 36px;
            color: var(--primary);
            margin-bottom: 15px;
        }

        .section-title p {
            color: var(--gray);
            max-width: 700px;
            margin: 0 auto;
        }

        .categories {
            display: grid;
            grid-template-columns: repeat(6, 1fr);
            gap: 20px;
            margin-bottom: 60px;
        }

        .category-card {
            background-color: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            transition: all 0.3s;
            text-align: center;
            padding: 20px 10px;
        }

        .category-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
        }

        .category-icon {
            font-size: 40px;
            margin-bottom: 15px;
            color: var(--accent);
        }

        .category-card h3 {
            margin-bottom: 10px;
            font-size: 18px;
        }

        .category-card p {
            color: var(--gray);
            font-size: 14px;
        }

        /* Products Section */
        .products {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 25px;
            margin-bottom: 60px;
        }

        .product-card {
            background-color: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            transition: all 0.3s;
            position: relative;
        }

        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }

        .product-badge {
            position: absolute;
            top: 10px;
            left: 10px;
            background-color: var(--success);
            color: white;
            padding: 5px 10px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
        }

        .product-img {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }

        .product-info {
            padding: 15px;
        }

        .product-info h3 {
            font-size: 16px;
            margin-bottom: 5px;
        }

        .product-info .price {
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 10px;
        }

        .product-info .old-price {
            text-decoration: line-through;
            color: var(--gray);
            font-size: 14px;
            margin-left: 5px;
        }

        .product-info .rating {
            color: #ffc107;
            margin-bottom: 15px;
            font-size: 14px;
        }

        .add-to-cart {
            width: 100%;
            padding: 8px 0;
            background-color: var(--primary);
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
            font-weight: 600;
        }

        .add-to-cart:hover {
            background-color: var(--accent);
        }

        /* Deals Section */
        .deals {
            background-color: var(--light);
            padding: 60px 0;
            margin-bottom: 60px;
        }

        .deal-container {
            display: flex;
            align-items: center;
            background-color: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }

        .deal-img {
            width: 50%;
            height: 400px;
            object-fit: cover;
        }

        .deal-content {
            width: 50%;
            padding: 40px;
        }

        .deal-timer {
            display: flex;
            margin: 20px 0 30px;
        }

        .timer-box {
            text-align: center;
            margin-right: 15px;
            background-color: var(--primary);
            color: white;
            padding: 10px;
            border-radius: 5px;
            min-width: 60px;
        }

        .timer-box span:first-child {
            font-size: 24px;
            font-weight: 700;
            display: block;
        }

        .timer-box span:last-child {
            font-size: 12px;
            opacity: 0.8;
        }

        .deal-price {
            font-size: 28px;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 20px;
        }

        .deal-old-price {
            text-decoration: line-through;
            color: var(--gray);
            font-size: 18px;
            margin-left: 10px;
        }

        .deal-discount {
            background-color: #ff4757;
            color: white;
            padding: 5px 10px;
            border-radius: 4px;
            font-size: 14px;
            font-weight: 600;
            margin-left: 10px;
        }

        /* Testimonials Section */
        .testimonials {
            margin-bottom: 60px;
        }

        .testimonial-slider {
            display: flex;
            overflow-x: auto;
            scroll-snap-type: x mandatory;
            gap: 30px;
            padding: 20px 0;
            scrollbar-width: none; /* Firefox */
        }

        .testimonial-slider::-webkit-scrollbar {
            display: none; /* Chrome, Safari, Opera */
        }

        .testimonial-card {
            min-width: 350px;
            background-color: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            scroll-snap-align: start;
        }

        .testimonial-card .rating {
            color: #ffc107;
            margin-bottom: 15px;
        }

        .testimonial-card p {
            font-style: italic;
            margin-bottom: 20px;
        }

        .user-info {
            display: flex;
            align-items: center;
        }

        .user-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            object-fit: cover;
            margin-right: 15px;
        }

        .user-name {
            font-weight: 600;
        }

        .user-title {
            color: var(--gray);
            font-size: 14px;
        }

        /* Newsletter Section */
        .newsletter {
            background-color: var(--primary);
            color: white;
            padding: 60px 0;
            text-align: center;
            margin-bottom: 60px;
        }

        .newsletter h2 {
            margin-bottom: 20px;
        }

        .newsletter p {
            max-width: 600px;
            margin: 0 auto 30px;
            opacity: 0.8;
        }

        .newsletter-form {
            display: flex;
            max-width: 500px;
            margin: 0 auto;
        }

        .newsletter-form input {
            flex: 1;
            padding: 15px;
            border: none;
            border-radius: 30px 0 0 30px;
            outline: none;
        }

        .newsletter-form button {
            padding: 0 30px;
            background-color: var(--accent);
            color: white;
            border: none;
            border-radius: 0 30px 30px 0;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .newsletter-form button:hover {
            background-color: #00b8e0;
        }

        /* Footer */
        footer {
            background-color: var(--dark);
            color: white;
            padding: 60px 0 20px;
        }

        .footer-container {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 40px;
            margin-bottom: 40px;
        }

        .footer-col h3 {
            font-size: 18px;
            margin-bottom: 20px;
            position: relative;
            padding-bottom: 10px;
        }

        .footer-col h3::after {
            content: '';
            position: absolute;
            left: 0;
            bottom: 0;
            width: 50px;
            height: 2px;
            background-color: var(--accent);
        }

        .footer-col ul {
            list-style: none;
        }

        .footer-col ul li {
            margin-bottom: 10px;
        }

        .footer-col ul li a {
            color: #b3b3b3;
            text-decoration: none;
            transition: color 0.3s;
        }

        .footer-col ul li a:hover {
            color: var(--accent);
        }

        .social-links {
            display: flex;
            gap: 15px;
            margin-top: 20px;
        }

        .social-links a {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            background-color: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            color: white;
            transition: all 0.3s;
        }

        .social-links a:hover {
            background-color: var(--accent);
            transform: translateY(-3px);
        }

        .payment-methods {
            display: flex;
            gap: 10px;
            margin-top: 20px;
        }

        .payment-methods img {
            height: 25px;
            filter: brightness(0) invert(1);
            opacity: 0.7;
        }

        .footer-bottom {
            text-align: center;
            padding-top: 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            color: #b3b3b3;
            font-size: 14px;
        }

        /* Responsive Styles */
        @media (max-width: 1200px) {
            .categories {
                grid-template-columns: repeat(3, 1fr);
            }
            
            .products {
                grid-template-columns: repeat(3, 1fr);
            }
            
            .deal-container {
                flex-direction: column;
            }
            
            .deal-img, .deal-content {
                width: 100%;
            }
            
            .deal-img {
                height: 300px;
            }
        }

        @media (max-width: 992px) {
            .footer-container {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            .header-container {
                flex-wrap: wrap;
            }
            
            .search-bar {
                order: 3;
                width: 100%;
                margin-top: 15px;
            }
            
            .categories {
                grid-template-columns: repeat(2, 1fr);
            }
            
            .products {
                grid-template-columns: repeat(2, 1fr);
            }
            
            .hero h1 {
                font-size: 36px;
            }
            
            .mobile-menu-btn {
                display: block;
            }
            
            nav {
                display: none;
                width: 100%;
                order: 4;
                margin-top: 15px;
            }
            
            nav.active {
                display: block;
            }
            
            nav ul {
                flex-direction: column;
            }
            
            nav ul li {
                margin: 10px 0;
            }
            
            .dropdown-content {
                position: static;
                box-shadow: none;
                display: none;
                padding-left: 20px;
            }
            
            .dropdown:hover .dropdown-content {
                display: none;
            }
            
            .dropdown.active .dropdown-content {
                display: block;
            }
        }

        @media (max-width: 576px) {
            .categories, .products {
                grid-template-columns: 1fr;
            }
            
            .newsletter-form {
                flex-direction: column;
            }
            
            .newsletter-form input, .newsletter-form button {
                border-radius: 30px;
            }
            
            .newsletter-form button {
                margin-top: 10px;
                padding: 15px;
            }
            
            .footer-container {
                grid-template-columns: 1fr;
            }
        }
    
        /* Customer-first storefront refresh */
        :root {
            --primary: #172554;
            --accent: #0f766e;
            --accent-hover: #115e59;
            --light: #f4f7fb;
            --dark: #172033;
            --gray: #64748b;
            --success: #15803d;
            --surface: #ffffff;
            --border: #e2e8f0;
            --shadow-soft: 0 12px 32px rgba(15, 23, 42, .08);
        }
        html { scroll-behavior: smooth; scroll-padding-top: 88px; }
        body { color: var(--dark); background: #fbfcfe; }
        a:focus-visible, button:focus-visible, input:focus-visible {
            outline: 3px solid rgba(15, 118, 110, .35);
            outline-offset: 3px;
        }
        header { background: rgba(255,255,255,.96); backdrop-filter: blur(14px); border-bottom: 1px solid var(--border); box-shadow: 0 4px 18px rgba(15,23,42,.04); }
        .header-container { min-height: 76px; gap: 22px; }
        .logo { letter-spacing: -.8px; color: var(--primary); }
        .logo span { color: var(--accent); }
        nav ul li a { font-size: 14px; padding: 10px 0; }
        nav ul li a:hover, .header-icons a:hover { color: var(--accent); }
        .search-bar { border: 1px solid var(--border); background: #f8fafc; width: min(270px, 24vw); }
        .search-bar:focus-within { border-color: var(--accent); box-shadow: 0 0 0 3px rgba(15,118,110,.10); }
        .search-bar input { color: var(--dark); min-width: 0; }
        .search-bar input::placeholder { color: #94a3b8; }
        .header-icons a { font-size: 18px; }
        .cart-count { background: var(--accent); }
        .mobile-menu-btn { color: var(--primary); }
        .hero { min-height: 540px; height: min(68vh, 680px); background-image: linear-gradient(110deg, rgba(15,23,42,.82), rgba(15,23,42,.35)), url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1800&q=85'); background-position: center 55%; }
        .hero-content { max-width: 820px; }
        .hero h1 { font-size: clamp(2.35rem, 5vw, 4.25rem); line-height: 1.08; letter-spacing: -1.8px; }
        .hero p { max-width: 660px; margin: 0 auto 30px; color: rgba(255,255,255,.9); line-height: 1.75; }
        .btn { border-radius: 999px; padding: 14px 28px; margin: 5px; }
        .btn-primary { background: var(--accent); box-shadow: 0 8px 20px rgba(15,118,110,.24); }
        .btn-primary:hover { background: var(--accent-hover); }
        .btn-secondary { border-width: 1px; }
        .section-title { margin: 72px 0 32px; }
        .section-title h2 { color: var(--primary); font-size: clamp(1.8rem, 3vw, 2.45rem); letter-spacing: -.7px; }
        .section-title p { line-height: 1.7; }
        .categories { gap: 16px; }
        .category-card { border: 1px solid var(--border); border-radius: 16px; padding: 26px 14px; box-shadow: 0 5px 18px rgba(15,23,42,.035); }
        .category-card:hover { transform: translateY(-5px); border-color: rgba(15,118,110,.35); box-shadow: var(--shadow-soft); }
        .category-icon { color: var(--accent); }
        .category-card h3 { color: var(--primary); }
        .products { gap: 22px; }
        .product-card { border: 1px solid var(--border); border-radius: 16px; box-shadow: 0 5px 18px rgba(15,23,42,.04); }
        .product-card:hover { transform: translateY(-6px); box-shadow: var(--shadow-soft); }
        .product-img { height: 230px; background: #f1f5f9; }
        .product-info { padding: 18px; }
        .product-info h3 { color: var(--primary); font-size: 15px; min-height: 44px; }
        .product-info .price { color: var(--accent); font-size: 18px; }
        .product-badge { background: var(--accent); border-radius: 999px; padding: 6px 11px; }
        .add-to-cart { background: var(--primary); border-radius: 9px; padding: 11px 14px; }
        .add-to-cart:hover { background: var(--accent); }
        .deals { background: linear-gradient(180deg, #f1f5f9, #f8fafc); }
        .deal-container { border: 1px solid var(--border); border-radius: 20px; box-shadow: var(--shadow-soft); }
        .deal-content h3 { color: var(--primary); font-size: 30px; }
        .timer-box { background: var(--primary); border-radius: 10px; }
        .deal-price { color: var(--accent); }
        .testimonial-card { border: 1px solid var(--border); border-radius: 16px; box-shadow: 0 5px 18px rgba(15,23,42,.04); }
        .newsletter { background: linear-gradient(120deg, #172554, #0f766e); }
        .newsletter-form input { min-width: 0; }
        .newsletter-form button { background: #14b8a6; }
        .newsletter-form button:hover { background: #0d9488; }
        footer { background: #111827; }
        .footer-col ul li a:hover, .social-links a:hover { color: #5eead4; }
        .footer-col h3::after { background: #14b8a6; }
        .footer-bottom { margin-top: 12px; }
        .no-results { grid-column: 1 / -1; padding: 34px; text-align: center; color: var(--gray); background: white; border: 1px dashed var(--border); border-radius: 14px; }
        @media (max-width: 992px) {
            .header-container { gap: 14px; }
            nav ul li { margin: 0 8px; }
            .search-bar { width: 210px; }
        }
        @media (max-width: 768px) {
            .header-container { padding: 12px 0; }
            .search-bar { order: 5; width: 100%; margin-top: 10px; }
            .header-icons { margin-left: auto; }
            nav { background: white; border-top: 1px solid var(--border); padding-top: 8px; }
            nav ul li { margin: 4px 0; }
            nav ul li a { padding: 10px 4px; }
            .hero { min-height: 500px; height: auto; padding: 72px 0; }
            .hero h1 { letter-spacing: -.8px; }
            .deal-content { padding: 28px; }
            .testimonial-card { min-width: min(320px, 85vw); }
        }
        @media (max-width: 576px) {
            .container { padding-left: 18px; padding-right: 18px; }
            .hero { min-height: 460px; }
            .hero-buttons { display: flex; flex-direction: column; align-items: center; }
            .hero-buttons .btn { width: min(100%, 250px); }
            .section-title { margin-top: 54px; }
            .categories, .products { grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 12px; }
            .category-card { padding: 20px 8px; }
            .category-card h3 { font-size: 15px; }
            .category-card p { font-size: 12px; }
            .product-img { height: 155px; }
            .product-info { padding: 12px; }
            .product-info h3 { font-size: 13px; min-height: 38px; }
            .product-info .price { font-size: 16px; }
            .product-info .old-price { font-size: 11px; }
            .deal-img { height: 220px; }
            .deal-content { padding: 22px; }
            .deal-content h3 { font-size: 24px; }
            .deal-timer { gap: 8px; }
            .timer-box { min-width: 0; flex: 1; margin-right: 0; padding: 8px 4px; }
            .timer-box span:first-child { font-size: 20px; }
            .newsletter-form { gap: 10px; }
            .newsletter-form input, .newsletter-form button { border-radius: 999px; min-height: 48px; }
            .newsletter-form button { margin-top: 0; }
        }
        @media (max-width: 360px) {
            .categories, .products { grid-template-columns: 1fr; }
        }
        @media (prefers-reduced-motion: reduce) {
            html { scroll-behavior: auto; }
            *, *::before, *::after { transition-duration: .01ms !important; animation-duration: .01ms !important; }
        }

    
        /* Dark mode storefront theme */
        :root {
            color-scheme: dark;
            --primary: #e2e8f0;
            --accent: #2dd4bf;
            --accent-hover: #5eead4;
            --light: #172033;
            --dark: #e5edf7;
            --gray: #a5b4c7;
            --success: #22c55e;
            --surface: #111827;
            --border: #293548;
            --shadow-soft: 0 14px 36px rgba(0, 0, 0, .28);
        }
        body { background: #0b1220; color: #e5edf7; }
        header {
            background: rgba(11, 18, 32, .94);
            border-bottom-color: #263449;
            box-shadow: 0 5px 22px rgba(0,0,0,.22);
        }
        .logo, nav ul li a, .header-icons a, .mobile-menu-btn { color: #e5edf7; }
        .logo span, nav ul li a:hover, .header-icons a:hover { color: var(--accent); }
        .dropdown-content {
            background: #111c2e;
            border: 1px solid var(--border);
            box-shadow: 0 14px 30px rgba(0,0,0,.35);
        }
        .dropdown-content a { color: #dbe5f2; }
        .dropdown-content a:hover { background: #1c2a40; }
        .search-bar { background: #111c2e; border-color: #334155; }
        .search-bar input { color: #f8fafc; }
        .search-bar input::placeholder { color: #94a3b8; }
        .search-bar button { color: #a5b4c7; }
        .hero {
            background-image: linear-gradient(110deg, rgba(3, 10, 22, .88), rgba(8, 25, 40, .48)), url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1800&q=85');
        }
        .hero p { color: #d4deeb; }
        .btn-primary { background: #0f9f8f; color: #f8fafc; }
        .btn-primary:hover { background: #0d9488; }
        .btn-secondary { color: #f8fafc; border-color: #dbeafe; }
        .section-title h2 { color: #f1f5f9; }
        .section-title p { color: #a5b4c7; }
        .category-card, .product-card, .testimonial-card {
            background: #111c2e;
            border-color: #29384d;
            box-shadow: 0 8px 24px rgba(0,0,0,.2);
        }
        .category-card:hover, .product-card:hover {
            border-color: rgba(45,212,191,.48);
            box-shadow: 0 16px 34px rgba(0,0,0,.32);
        }
        .category-icon { color: #2dd4bf; }
        .category-card h3, .product-info h3 { color: #f1f5f9; }
        .category-card p, .product-info .old-price, .user-title { color: #9aabc0; }
        .product-img { background: #1a273a; }
        .product-info .price, .deal-price { color: #5eead4; }
        .product-badge { background: #0f766e; color: #ecfeff; }
        .add-to-cart { background: #0f766e; color: #f8fafc; }
        .add-to-cart:hover { background: #0d9488; }
        .deals { background: linear-gradient(180deg, #0e192a, #0b1220); }
        .deal-container { background: #111c2e; border-color: #29384d; }
        .deal-content h3 { color: #f1f5f9; }
        .deal-content p { color: #c2cede; }
        .timer-box { background: #203149; color: #f8fafc; }
        .deal-old-price { color: #9aabc0; }
        .deal-discount { background: #be3455; }
        .testimonial-card { color: #d7e0ec; }
        .testimonial-card p { color: #c4d0df; }
        .newsletter { background: linear-gradient(120deg, #101d36, #075e59); }
        .newsletter p { color: #d0e4e5; }
        .newsletter-form input {
            background: #f8fafc;
            color: #172033;
        }
        .newsletter-form input::placeholder { color: #64748b; }
        .newsletter-form button { background: #2dd4bf; color: #062a2a; }
        .newsletter-form button:hover { background: #5eead4; }
        footer { background: #070d18; border-top: 1px solid #263449; }
        .footer-col p, .footer-col ul li a, .footer-bottom { color: #a5b4c7; }
        .footer-col ul li a:hover { color: #5eead4; }
        .social-links a { background: #172438; color: #e2e8f0; }
        .social-links a:hover { background: #0f766e; color: white; }
        .footer-bottom { border-top-color: #263449; }
        .no-results { background: #111c2e; color: #cbd5e1; border-color: #3b4b62; }
        @media (max-width: 768px) {
            nav { background: #0b1220; border-top-color: #263449; }
            .dropdown-content { background: transparent; border: 0; box-shadow: none; }
            .dropdown-content a { color: #cbd5e1; }
        }
        @media (prefers-contrast: more) {
            :root { --border: #64748b; }
        }

    
/* Summer sale and shopping enhancements */
.sale-ribbon{background:linear-gradient(110deg,#be123c,#7c3aed);color:#fff;text-align:center;padding:12px 16px;font-weight:700}.sale-ribbon strong{color:#fde68a}.product-toolbar{display:flex;justify-content:space-between;align-items:center;gap:16px;margin:0 0 18px;flex-wrap:wrap}.product-toolbar label{color:var(--gray);font-size:14px;font-weight:600}.product-toolbar select{margin-left:8px;padding:10px 14px;border:1px solid var(--border);border-radius:10px;background:var(--surface);color:var(--dark)}.product-card{position:relative}.wishlist-btn{position:absolute;top:12px;right:12px;z-index:2;width:38px;height:38px;border:0;border-radius:50%;background:rgba(255,255,255,.95);color:#64748b;cursor:pointer;box-shadow:0 4px 12px rgba(15,23,42,.14);font-size:17px}.wishlist-btn.active{color:#e11d48}.wishlist-count{display:inline-flex;min-width:18px;height:18px;align-items:center;justify-content:center;margin-left:4px;border-radius:20px;background:#e11d48;color:#fff;font-size:11px}.sale-callout{margin:0 0 24px;padding:18px 22px;border:1px solid rgba(225,29,72,.22);border-radius:14px;background:linear-gradient(120deg,rgba(225,29,72,.10),rgba(124,58,237,.10));display:flex;justify-content:space-between;align-items:center;gap:14px;flex-wrap:wrap}.sale-callout strong{color:#e11d48;font-size:20px}.sale-code{border:1px dashed #e11d48;padding:7px 12px;border-radius:8px;font-weight:800;letter-spacing:1px;color:var(--dark)}@media(max-width:576px){.product-toolbar{align-items:flex-start;flex-direction:column}.sale-callout{align-items:flex-start;flex-direction:column}}

        /* Cart drawer, quick view and newsletter feedback */
        .cart-backdrop{position:fixed;inset:0;background:rgba(2,6,23,.55);z-index:200;opacity:0;pointer-events:none;transition:opacity .2s}
        .cart-backdrop.open{opacity:1;pointer-events:auto}
        .cart-drawer{position:fixed;z-index:201;top:0;right:0;width:min(430px,100%);height:100dvh;background:var(--surface,#fff);color:var(--dark);box-shadow:-16px 0 40px rgba(0,0,0,.18);transform:translateX(105%);transition:transform .25s;display:flex;flex-direction:column;padding:22px}
        .cart-drawer.open{transform:translateX(0)}.cart-head,.cart-line,.cart-total{display:flex;justify-content:space-between;align-items:center;gap:12px}
        .cart-head h2{font-size:22px}.cart-close,.cart-qty button,.cart-remove{border:1px solid var(--border);background:transparent;color:var(--dark);border-radius:8px;padding:7px 10px;cursor:pointer}
        .cart-items{overflow:auto;flex:1;margin:18px 0}.cart-line{padding:13px 0;border-bottom:1px solid var(--border);align-items:flex-start}
        .cart-line strong{display:block}.cart-line small{color:var(--gray)}.cart-qty{display:flex;align-items:center;gap:8px;margin-top:8px}.cart-remove{color:#e11d48}
        .cart-total{padding:16px 0;border-top:1px solid var(--border);font-size:18px;font-weight:700}.cart-empty{color:var(--gray);text-align:center;padding:35px 8px}
        .cart-checkout{width:100%;border:0;border-radius:10px;background:var(--accent);color:#fff;font-weight:700;padding:14px;cursor:pointer}
        .quick-view-btn{display:block;width:100%;margin-top:8px;padding:9px;border:1px solid var(--border);border-radius:9px;background:transparent;color:var(--dark);font-weight:600;cursor:pointer}
        .quick-view{position:fixed;z-index:220;inset:0;display:none;place-items:center;padding:20px;background:rgba(2,6,23,.65)}.quick-view.open{display:grid}
        .quick-view-card{position:relative;width:min(520px,100%);background:var(--surface,#fff);color:var(--dark);border-radius:16px;padding:24px;box-shadow:0 20px 60px rgba(0,0,0,.25)}
        .quick-view-card img{width:100%;height:220px;object-fit:cover;border-radius:12px}.quick-view-card h2{margin:14px 0 5px}.quick-view-card .quick-close{position:absolute;right:30px;top:30px;border:0;border-radius:50%;padding:8px 11px;cursor:pointer}
        .newsletter-message{margin-top:12px;font-weight:600;color:var(--success)}
        body.drawer-open{overflow:hidden}

    </style>
</head>
<body>
    <!-- Header -->
    <header>
        <div class="container header-container">
            <a href="#" class="logo">Nexus<span>Shop</span></a>
            
            <nav id="mainNav" aria-label="Main navigation">
                <ul>
                    <li><a href="#"><em class="fas fa-home"></em> Home</a></li>
                    <li class="dropdown">
                        <a href="#categories"><i class="fas fa-th-large"></i> Categories <i class="fas fa-chevron-down"></i></a>
                        <div class="dropdown-content">
                            <a href="#"><i class="fas fa-mobile-alt"></i> Smartphones</a>
                            <a href="#"><i class="fas fa-laptop"></i> Laptops</a>
                            <a href="#"><i class="fas fa-tshirt"></i> Clothing</a>
                            <a href="#"><i class="fas fa-headphones"></i> Gadgets</a>
                            <a href="#"><i class="fas fa-shoe-prints"></i> Footwear</a>
                            <a href="#"><i class="fas fa-watch"></i> Accessories</a>
                        </div>
                    </li>
                    <li><a href="#products"><i class="fas fa-fire"></i> Trending</a></li>
                    <li><a href="#deals"><i class="fas fa-percent"></i> Deals</a></li>
                    <li><a href="#about"><i class="fas fa-info-circle"></i> About</a></li>
                    <li><a href="#"><i class="fas fa-envelope"></i> Contact</a></li>
                </ul>
            </nav>
            
            <form class="search-bar" id="productSearch" role="search">
                <input id="searchInput" type="search" placeholder="Search products..." aria-label="Search products" autocomplete="off">
                <button type="submit" aria-label="Search"><i class="fas fa-search" aria-hidden="true"></i></button>
            </form>
            
            <div class="header-icons">
                <a href="#"><i class="far fa-user"></i></a>
                <a href="#products" aria-label="View wishlist"><i class="far fa-heart"></i><span class="wishlist-count" id="wishlistCount">0</span></a>
                <a href="#"><i class="fas fa-shopping-cart"></i><span class="cart-count" id="cartCount" aria-label="0 items in cart">0</span></a>
                <button class="mobile-menu-btn" id="mobileMenuBtn" type="button" aria-label="Open navigation menu" aria-expanded="false" aria-controls="mainNav"><i class="fas fa-bars" aria-hidden="true"></i></button>
            </div>
        </div>
    </header>

    <div class="sale-ribbon" role="status">LIMITED-TIME SUMMER SALE · <strong>UP TO 80% OFF</strong> · Use code NEXUS80 on eligible items</div>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">
            <h1>Summer Collections 2027</h1>
            <p>Discover the latest trends in fashion, technology and accessories with up to 50% off selected items</p>
            <div class="hero-buttons">
                <a href="#" class="btn btn-primary">Shop Now</a>
                <a href="#" class="btn btn-secondary">Explore Deals</a>
            </div>
        </div>
    </section>

    <!-- Categories Section -->
    <section class="container" id="categories">
        <div class="section-title">
            <h2>Shop by Category</h2>
            <p>Browse through our wide range of products in different categories</p>
        </div>
        
        <div class="categories">
            <div class="category-card">
                <div class="category-icon"><i class="fas fa-mobile-alt"></i></div>
                <h3>Smartphones</h3>
                <p>Latest models from top brands</p>
            </div>
            <div class="category-card">
                <div class="category-icon"><i class="fas fa-laptop"></i></div>
                <h3>Laptops</h3>
                <p>Powerful machines for work & play</p>
            </div>
            <div class="category-card">
                <div class="category-icon"><i class="fas fa-tshirt"></i></div>
                <h3>Clothing</h3>
                <p>Trendy outfits for every occasion</p>
            </div>
            <div class="category-card">
                <div class="category-icon"><i class="fas fa-headphones"></i></div>
                <h3>Gadgets</h3>
                <p>Smart devices for modern life</p>
            </div>
            <div class="category-card">
                <div class="category-icon"><i class="fas fa-shoe-prints"></i></div>
                <h3>Footwear</h3>
                <p>Comfortable & stylish shoes</p>
            </div>
            <div class="category-card">
                <div class="category-icon"><i class="fas fa-watch"></i></div>
                <h3>Accessories</h3>
                <p>Complete your look</p>
            </div>
        </div>
    </section>

    <!-- Trending Products -->
    <section class="container" id="products">
        <div class="section-title">
            <h2>Trending Products</h2>
            <p>Discover what's popular right now</p>
        </div>
        
        <div class="sale-callout"><div><strong>80% OFF SALE</strong><div>Unlock seasonal savings on selected collection items.</div></div><span class="sale-code">NEXUS80</span></div>
        <div class="product-toolbar"><label for="productSort">Sort products <select id="productSort"><option value="featured">Featured</option><option value="name-asc">Name: A to Z</option><option value="price-asc">Price: Low to High</option><option value="price-desc">Price: High to Low</option></select></label><span id="wishlistSummary" aria-live="polite">0 items in your wishlist</span></div>
        <div class="products">
            <div class="product-card">
                <span class="product-badge">New</span>
                <img src="https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Smartphone" class="product-img">
                <div class="product-info">
                    <h3>iPhone 14 Pro Max</h3>
                    <div class="price">$1299 <span class="old-price">$1,199</span></div>
                    <div class="rating">★★★★★ <span>(128)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1593642632823-8f785ba67e45?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Laptop" class="product-img">
                <div class="product-info">
                    <h3>MacBook Pro 14"</h3>
                    <div class="price">$1,999</div>
                    <div class="rating">★★★★☆ <span>(86)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
            <div class="product-card">
                <span class="product-badge">-25%</span>
                <img src="https://images.unsplash.com/photo-1529374255404-311a2a4f1fd9?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Smartwatch" class="product-img">
                <div class="product-info">
                    <h3>Apple Watch Series 8</h3>
                    <div class="price">$349 <span class="old-price">$399</span></div>
                    <div class="rating">★★★★★ <span>(214)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1542272604-787c3835535d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Sneakers" class="product-img">
                <div class="product-info">
                    <h3>Nike Air Max 270</h3>
                    <div class="price">$250</div>
                    <div class="rating">★★★★☆ <span>(53)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Camera" class="product-img">
                <div class="product-info">
                    <h3>Sony A7 IV Camera</h3>
                    <div class="price">$2,499</div>
                    <div class="rating">★★★★★ <span>(42)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
            <div class="product-card">
                <span class="product-badge">Bestseller</span>
                <img src="https://images.unsplash.com/photo-1585386959984-a4155224a1ad?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Perfume" class="product-img">
                <div class="product-info">
                    <h3>Chanel No. 5</h3>
                    <div class="price">$120</div>
                    <div class="rating">★★★★★ <span>(189)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1551232864-3f0890e580d9?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Backpack" class="product-img">
                <div class="product-info">
                    <h3>Travel Backpack</h3>
                    <div class="price">$79 <span class="old-price">$99</span></div>
                    <div class="rating">★★★★☆ <span>(67)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=600&q=80" alt="Headphones" class="product-img">
                <div class="product-info">
                    <h3>Sony WH-1000XM5</h3>
                    <div class="price">$399</div>
                    <div class="rating">★★★★★ <span>(156)</span></div>
                    <button class="add-to-cart">Add to Cart</button>
                </div>
            </div>
        </div>
    </section>

    <!-- Deals Section -->
    <section class="deals" id="deals">
        <div class="container">
            <div class="section-title">
                <h2>Mega Sale</h2>
                <p>Limited time offers - don't miss out!</p>
            </div>
            
            <div class="deal-container">
                <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1200&q=80" alt="MacBook Deal" class="deal-img">
                <div class="deal-content">
                    <h3>MacBook Air M2</h3>
                    <p>The incredibly thin and light MacBook Air with the powerful M2 chip.</p>
                    
                    <div class="deal-timer">
                        <div class="timer-box">
                            <span id="hours">24</span>
                            <span>Hours</span>
                        </div>
                        <div class="timer-box">
                            <span id="minutes">59</span>
                            <span>Minutes</span>
                        </div>
                        <div class="timer-box">
                            <span id="seconds">59</span>
                            <span>Seconds</span>
                        </div>
                    </div>
                    
                    <div class="deal-price">$999 <span class="deal-old-price">$1,199</span> <span class="deal-discount">-17%</span></div>
                    
                    <p>Only <strong>12</strong> items left at this price!</p>
                    
                    <button class="btn btn-primary" style="padding: 12px 30px; margin-top: 20px;">Buy Now</button>
                </div>
            </div>
        </div>
    </section>

    <!-- Testimonials Section -->
    <section class="container testimonials">
        <div class="section-title">
            <h2>What Our Customers Say</h2>
            <p>Trusted by thousands of happy customers worldwide</p>
        </div>
        
        <div class="testimonial-slider">
            <div class="testimonial-card">
                <div class="rating">★★★★★</div>
                <p>"I've never had such a smooth shopping experience. The products are top quality and exactly as described. Delivery was super fast too!"</p>
                <div class="user-info">
                    <img src="https://randomuser.me/api/portraits/women/43.jpg" alt="Sarah J." class="user-avatar">
                    <div>
                        <div class="user-name">Sarah J.</div>
                        <div class="user-title">Verified Buyer</div>
                    </div>
                </div>
            </div>
            <div class="testimonial-card">
                <div class="rating">★★★★☆</div>
                <p>"Great selection of products at competitive prices. Customer service was helpful when I had a question about my order."</p>
                <div class="user-info">
                    <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="Michael T." class="user-avatar">
                    <div>
                        <div class="user-name">Michael T.</div>
                        <div class="user-title">Verified Buyer</div>
                    </div>
                </div>
            </div>
            <div class="testimonial-card">
                <div class="rating">★★★★★</div>
                <p>"The flash deals are amazing! I got a brand new laptop for 25% off. Will definitely be shopping here again."</p>
                <div class="user-info">
                    <img src="https://randomuser.me/api/portraits/women/65.jpg" alt="Emma L." class="user-avatar">
                    <div>
                        <div class="user-name">Emma L.</div>
                        <div class="user-title">Verified Buyer</div>
                    </div>
                </div>
            </div>
            <div class="testimonial-card">
                <div class="rating">★★★★★</div>
                <p>"Fast shipping and excellent packaging. The product exceeded my expectations. Highly recommend this store!"</p>
                <div class="user-info">
                    <img src="https://randomuser.me/api/portraits/men/75.jpg" alt="David K." class="user-avatar">
                    <div>
                        <div class="user-name">David K.</div>
                        <div class="user-title">Verified Buyer</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Newsletter Section -->
    <section class="newsletter">
        <div class="container">
            <h2>Stay Updated</h2>
            <p>Subscribe to our newsletter and get 10% off your first order plus exclusive access to sales and new arrivals.</p>
            <form class="newsletter-form">
                <input type="email" placeholder="Enter your email address" required>
                <button type="submit">Subscribe</button>
            </form>
        </div>
    </section>


    <div class="cart-backdrop" id="cartBackdrop"></div>
    <aside class="cart-drawer" id="cartDrawer" aria-label="Shopping cart" aria-hidden="true">
        <div class="cart-head"><h2>Your shopping cart</h2><button class="cart-close" id="closeCart" type="button" aria-label="Close cart">✕</button></div>
        <div class="cart-items" id="cartItems" aria-live="polite"><p class="cart-empty">Your cart is empty.</p></div>
        <div class="cart-total"><span>Subtotal</span><span id="cartSubtotal">$0.00</span></div>
        <button class="cart-checkout" id="cartCheckout" type="button">Continue to checkout</button>
        <p id="checkoutMessage" class="newsletter-message" aria-live="polite"></p>
    </aside>
    <div class="quick-view" id="quickView" role="dialog" aria-modal="true" aria-labelledby="quickViewTitle">
        <div class="quick-view-card"><button class="quick-close" id="quickViewClose" type="button" aria-label="Close product details">✕</button><img id="quickViewImage" alt=""><h2 id="quickViewTitle"></h2><p id="quickViewPrice"></p><p id="quickViewRating"></p><button class="add-to-cart" id="quickViewAdd" type="button">Add to Cart</button></div>
    </div>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="footer-container">
                <div class="footer-col" id="about">
                    <h3>NexusShop</h3>
                    <p>Your one-stop destination for all the latest products in technology, fashion, and lifestyle.</p>
                    <div class="social-links">
                        <a href="#"><i class="fab fa-facebook-f"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                        <a href="#"><i class="fab fa-youtube"></i></a>
                    </div>
                </div>
                <div class="footer-col">
                    <h3>Shop</h3>
                    <ul>
                        <li><a href="#">All Products</a></li>
                        <li><a href="#">Featured Items</a></li>
                        <li><a href="#">New Arrivals</a></li>
                        <li><a href="#">On Sale</a></li>
                        <li><a href="#">Gift Cards</a></li>
                    </ul>
                </div>
                <div class="footer-col">
                    <h3>Customer Service</h3>
                    <ul>
                        <li><a href="#">Contact Us</a></li>
                        <li><a href="#">FAQs</a></li>
                        <li><a href="#">Shipping Policy</a></li>
                        <li><a href="#">Returns & Exchanges</a></li>
                        <li><a href="#">Track Order</a></li>
                    </ul>
                </div>
                <div class="footer-col">
                    <h3>About</h3>
                    <ul>
                        <li><a href="#">Our Story</a></li>
                        <li><a href="#">Careers</a></li>
                        <li><a href="#">Privacy Policy</a></li>
                        <li><a href="#">Terms of Service</a></li>
                        <li><a href="#">Blog</a></li>
                    </ul>
                    <div class="payment-methods">
                        <img src="https://cdn-icons-png.flaticon.com/512/196/196578.png" alt="Visa">
                        <img src="https://cdn-icons-png.flaticon.com/512/196/196561.png" alt="Mastercard">
                        <img src="https://cdn-icons-png.flaticon.com/512/196/196566.png" alt="American Express">
                        <img src="https://cdn-icons-png.flaticon.com/512/825/825454.png" alt="PayPal">
                    </div>
                </div>
            </div>
            
            <div class="footer-bottom">
                <p>&copy; 2026 NexusShop. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script>
        // Mobile Menu Toggle
        const mobileMenuBtn = document.getElementById('mobileMenuBtn');
        const mainNav = document.getElementById('mainNav');
        
        mobileMenuBtn.addEventListener('click', () => {
            const isOpen = mainNav.classList.toggle('active');
            mobileMenuBtn.setAttribute('aria-expanded', String(isOpen));
            mobileMenuBtn.setAttribute('aria-label', isOpen ? 'Close navigation menu' : 'Open navigation menu');
        });
        
        // Dropdown Toggle for Mobile
        const dropdowns = document.querySelectorAll('.dropdown');
        
        dropdowns.forEach(dropdown => {
            dropdown.addEventListener('click', () => {
                if (window.innerWidth <= 768) {
                    dropdown.classList.toggle('active');
                }
            });
        });
        
        // Countdown Timer
        function updateCountdown() {
            const now = new Date();
            const endOfDay = new Date();
            endOfDay.setHours(23, 59, 59, 999);
            
            const diff = endOfDay - now;
            
            const hours = Math.floor((diff % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
            const minutes = Math.floor((diff % (1000 * 60 * 60)) / (1000 * 60));
            const seconds = Math.floor((diff % (1000 * 60)) / 1000);
            
            document.getElementById('hours').textContent = String(Math.floor(hours)).padStart(2, '0');
            document.getElementById('minutes').textContent = String(minutes).padStart(2, '0');
            document.getElementById('seconds').textContent = String(seconds).padStart(2, '0');
        }
        
        setInterval(updateCountdown, 1000);
        updateCountdown();
        
        // Cart interactions are initialized after the product cards are collected.
        

        // Live product search.
        const searchForm = document.getElementById('productSearch');
        const searchInput = document.getElementById('searchInput');
        const productGrid = document.querySelector('.products');
        const productCards = Array.from(document.querySelectorAll('.product-card'));

        // Persistent cart with quantity controls, removal and live subtotal.
        const cart = new Map();
        const cartDrawer = document.getElementById('cartDrawer');
        const cartBackdrop = document.getElementById('cartBackdrop');
        const cartItems = document.getElementById('cartItems');
        const cartSubtotal = document.getElementById('cartSubtotal');
        const cartCheckout = document.getElementById('cartCheckout');
        const checkoutMessage = document.getElementById('checkoutMessage');
        const money = amount => '
        searchForm.addEventListener('submit', (event) => {
            event.preventDefault();
            const query = searchInput.value.trim().toLowerCase();
            let visibleCount = 0;
            productCards.forEach((card) => {
                const matches = card.textContent.toLowerCase().includes(query);
                card.hidden = !matches;
                if (matches) visibleCount += 1;
            });
            let emptyState = productGrid.querySelector('.no-results');
            if (!visibleCount) {
                if (!emptyState) {
                    emptyState = document.createElement('p');
                    emptyState.className = 'no-results';
                    emptyState.setAttribute('role', 'status');
                    productGrid.appendChild(emptyState);
                }
                emptyState.textContent = query ? 'No products found. Try another search.' : 'No products are available right now.';
            } else if (emptyState) {
                emptyState.remove();
            }
            document.getElementById('products').scrollIntoView({ behavior: 'smooth' });
        });
        searchInput.addEventListener('input', () => {
            if (!searchInput.value.trim()) {
                productCards.forEach((card) => { card.hidden = false; });
                const emptyState = productGrid.querySelector('.no-results');
                if (emptyState) emptyState.remove();
            }
        });


        // Wishlist controls for every product card.
        const wishlistCount = document.getElementById('wishlistCount');
        const wishlistSummary = document.getElementById('wishlistSummary');
        const wishlist = new Set();
        productCards.forEach((card, index) => {
            const button = document.createElement('button'); button.type = 'button'; button.className = 'wishlist-btn';
            button.innerHTML = '<i class="far fa-heart" aria-hidden="true"></i>';
            button.setAttribute('aria-label', 'Add ' + card.querySelector('h3').textContent + ' to wishlist');
            button.addEventListener('click', () => {
                if (wishlist.has(index)) { wishlist.delete(index); button.classList.remove('active'); button.innerHTML = '<i class="far fa-heart" aria-hidden="true"></i>'; }
                else { wishlist.add(index); button.classList.add('active'); button.innerHTML = '<i class="fas fa-heart" aria-hidden="true"></i>'; }
                button.setAttribute('aria-label', (wishlist.has(index) ? 'Remove ' : 'Add ') + card.querySelector('h3').textContent + ' to wishlist');
                wishlistCount.textContent = wishlist.size; wishlistSummary.textContent = wishlist.size + (wishlist.size === 1 ? ' item' : ' items') + ' in your wishlist';
            }); card.appendChild(button);
        });
        // Sort products by name or displayed price.
        const productSort = document.getElementById('productSort');
        const originalOrder = new Map(productCards.map((card, index) => [card, index]));
        productSort.addEventListener('change', () => {
            const sorted = [...productCards];
            const priceOf = card => { const m = card.querySelector('.price').textContent.match(/[0-9,]+(?:\\.[0-9]{1,2})?/); return m ? Number(m[0].replace(/,/g, '')) : 0; };
            if (productSort.value === 'name-asc') sorted.sort((a,b) => a.querySelector('h3').textContent.localeCompare(b.querySelector('h3').textContent));
            else if (productSort.value === 'price-asc') sorted.sort((a,b) => priceOf(a)-priceOf(b));
            else if (productSort.value === 'price-desc') sorted.sort((a,b) => priceOf(b)-priceOf(a));
            else sorted.sort((a,b) => originalOrder.get(a)-originalOrder.get(b));
            sorted.forEach(card => productGrid.appendChild(card));
        });

        const newsletterForm = document.querySelector('.newsletter-form');
        newsletterForm.addEventListener('submit', event => {
            event.preventDefault();
            let message = newsletterForm.querySelector('.newsletter-message');
            if (!message) { message = document.createElement('p'); message.className = 'newsletter-message'; message.setAttribute('role','status'); newsletterForm.appendChild(message); }
            message.textContent = 'Thanks for subscribing! Newsletter signup is in demo mode.';
            newsletterForm.reset();
        });

        // Testimonial Slider
        const testimonialSlider = document.querySelector('.testimonial-slider');
        let isDown = false;
        let startX;
        let scrollLeft;
        
        testimonialSlider.addEventListener('mousedown', (e) => {
            isDown = true;
            startX = e.pageX - testimonialSlider.offsetLeft;
            scrollLeft = testimonialSlider.scrollLeft;
        });
        
        testimonialSlider.addEventListener('mouseleave', () => {
            isDown = false;
        });
        
        testimonialSlider.addEventListener('mouseup', () => {
            isDown = false;
        });
        
        testimonialSlider.addEventListener('mousemove', (e) => {
            if(!isDown) return;
            e.preventDefault();
            const x = e.pageX - testimonialSlider.offsetLeft;
            const walk = (x - startX) * 2;
            testimonialSlider.scrollLeft = scrollLeft - walk;
        });
    </script>
</body>
</html>
 + amount.toFixed(2);
        const readPrice = card => {
            const match = card.querySelector('.price').textContent.match(/[0-9,]+(?:\\.[0-9]{1,2})?/);
            return match ? Number(match[0].replace(/,/g,'')) : 0;
        };
        const openCart = () => { cartDrawer.classList.add('open'); cartBackdrop.classList.add('open'); cartDrawer.setAttribute('aria-hidden','false'); document.body.classList.add('drawer-open'); document.getElementById('closeCart').focus(); };
        const closeCart = () => { cartDrawer.classList.remove('open'); cartBackdrop.classList.remove('open'); cartDrawer.setAttribute('aria-hidden','true'); document.body.classList.remove('drawer-open'); };
        const renderCart = () => {
            const entries = [...cart.entries()];
            const count = entries.reduce((sum, entry) => sum + entry[1].quantity, 0);
            cartCount.textContent = count;
            cartCount.setAttribute('aria-label', count + ' items in cart');
            cartItems.innerHTML = '';
            if (!entries.length) cartItems.innerHTML = '<p class="cart-empty">Your cart is empty. Add something you love!</p>';
            let subtotal = 0;
            entries.forEach(([name,item]) => {
                subtotal += item.price * item.quantity;
                const line = document.createElement('div'); line.className = 'cart-line';
                const details = document.createElement('div');
                const title = document.createElement('strong'); title.textContent = name;
                const price = document.createElement('small'); price.textContent = money(item.price) + ' each';
                const qty = document.createElement('div'); qty.className = 'cart-qty';
                const minus = document.createElement('button'); minus.type='button'; minus.textContent='−'; minus.setAttribute('aria-label','Decrease quantity of '+name);
                const amount = document.createElement('span'); amount.textContent=item.quantity;
                const plus = document.createElement('button'); plus.type='button'; plus.textContent='+'; plus.setAttribute('aria-label','Increase quantity of '+name);
                const remove = document.createElement('button'); remove.type='button'; remove.className='cart-remove'; remove.textContent='Remove';
                minus.addEventListener('click',()=>{item.quantity--;if(item.quantity<=0)cart.delete(name);renderCart();});
                plus.addEventListener('click',()=>{item.quantity++;renderCart();});
                remove.addEventListener('click',()=>{cart.delete(name);renderCart();});
                qty.append(minus,amount,plus); details.append(title,price,qty); line.append(details,remove); cartItems.appendChild(line);
            });
            cartSubtotal.textContent=money(subtotal);
            try { localStorage.setItem('nexusshop-cart-v1',JSON.stringify([...cart.entries()])); } catch(error) { /* Storage may be unavailable in private browsing. */ }
        };
        try { const saved=JSON.parse(localStorage.getItem('nexusshop-cart-v1')||'[]'); saved.forEach(([name,item])=>{if(item&&Number.isFinite(item.price)&&Number.isInteger(item.quantity)&&item.quantity>0)cart.set(name,item);}); } catch(error) { /* Ignore invalid or unavailable saved cart data. */ }
        renderCart();
        document.getElementById('openCart').addEventListener('click',event=>{event.preventDefault();openCart();});
        document.getElementById('closeCart').addEventListener('click',closeCart);
        cartBackdrop.addEventListener('click',closeCart);
        document.addEventListener('keydown',event=>{if(event.key==='Escape'){closeCart();document.getElementById('quickView').classList.remove('open');}});
        const addProductToCart = card => {
            const name=card.querySelector('h3').textContent;
            const item=cart.get(name)||{price:readPrice(card),quantity:0};
            item.quantity++;cart.set(name,item);renderCart();
        };
        document.querySelectorAll('.add-to-cart').forEach(button=>{
            if(button.id==='quickViewAdd')return;
            button.addEventListener('click',()=>{addProductToCart(button.closest('.product-card'));button.textContent='Added!';setTimeout(()=>button.textContent='Add to Cart',850);});
        });
        cartCheckout.addEventListener('click',()=>{checkoutMessage.textContent=cart.size?'Checkout is a demo in this storefront; no payment has been processed.':'Add a product before continuing.';});
        // Quick-view modal lets shoppers inspect a product before adding it.
        const quickView=document.getElementById('quickView');
        let quickViewCard=null;
        productCards.forEach(card=>{
            const button=document.createElement('button');button.type='button';button.className='quick-view-btn';button.textContent='Quick View';
            button.addEventListener('click',()=>{
                quickViewCard=card;document.getElementById('quickViewImage').src=card.querySelector('.product-img').src;
                document.getElementById('quickViewImage').alt=card.querySelector('.product-img').alt;
                document.getElementById('quickViewTitle').textContent=card.querySelector('h3').textContent;
                document.getElementById('quickViewPrice').textContent=card.querySelector('.price').textContent;
                document.getElementById('quickViewRating').textContent=card.querySelector('.rating').textContent;
                quickView.classList.add('open');document.getElementById('quickViewClose').focus();
            });card.querySelector('.product-info').appendChild(button);
        });
        document.getElementById('quickViewClose').addEventListener('click',()=>quickView.classList.remove('open'));
        quickView.addEventListener('click',event=>{if(event.target===quickView)quickView.classList.remove('open');});
        document.getElementById('quickViewAdd').addEventListener('click',()=>{if(quickViewCard)addProductToCart(quickViewCard);quickView.classList.remove('open');openCart();});

        searchForm.addEventListener('submit', (event) => {
            event.preventDefault();
            const query = searchInput.value.trim().toLowerCase();
            let visibleCount = 0;
            productCards.forEach((card) => {
                const matches = card.textContent.toLowerCase().includes(query);
                card.hidden = !matches;
                if (matches) visibleCount += 1;
            });
            let emptyState = productGrid.querySelector('.no-results');
            if (!visibleCount) {
                if (!emptyState) {
                    emptyState = document.createElement('p');
                    emptyState.className = 'no-results';
                    emptyState.setAttribute('role', 'status');
                    productGrid.appendChild(emptyState);
                }
                emptyState.textContent = query ? 'No products found. Try another search.' : 'No products are available right now.';
            } else if (emptyState) {
                emptyState.remove();
            }
            document.getElementById('products').scrollIntoView({ behavior: 'smooth' });
        });
        searchInput.addEventListener('input', () => {
            if (!searchInput.value.trim()) {
                productCards.forEach((card) => { card.hidden = false; });
                const emptyState = productGrid.querySelector('.no-results');
                if (emptyState) emptyState.remove();
            }
        });


        // Wishlist controls for every product card.
        const wishlistCount = document.getElementById('wishlistCount');
        const wishlistSummary = document.getElementById('wishlistSummary');
        const wishlist = new Set();
        productCards.forEach((card, index) => {
            const button = document.createElement('button'); button.type = 'button'; button.className = 'wishlist-btn';
            button.innerHTML = '<i class="far fa-heart" aria-hidden="true"></i>';
            button.setAttribute('aria-label', 'Add ' + card.querySelector('h3').textContent + ' to wishlist');
            button.addEventListener('click', () => {
                if (wishlist.has(index)) { wishlist.delete(index); button.classList.remove('active'); button.innerHTML = '<i class="far fa-heart" aria-hidden="true"></i>'; }
                else { wishlist.add(index); button.classList.add('active'); button.innerHTML = '<i class="fas fa-heart" aria-hidden="true"></i>'; }
                button.setAttribute('aria-label', (wishlist.has(index) ? 'Remove ' : 'Add ') + card.querySelector('h3').textContent + ' to wishlist');
                wishlistCount.textContent = wishlist.size; wishlistSummary.textContent = wishlist.size + (wishlist.size === 1 ? ' item' : ' items') + ' in your wishlist';
            }); card.appendChild(button);
        });
        // Sort products by name or displayed price.
        const productSort = document.getElementById('productSort');
        const originalOrder = new Map(productCards.map((card, index) => [card, index]));
        productSort.addEventListener('change', () => {
            const sorted = [...productCards];
            const priceOf = card => { const m = card.querySelector('.price').textContent.match(/[0-9,]+(?:\\.[0-9]{1,2})?/); return m ? Number(m[0].replace(/,/g, '')) : 0; };
            if (productSort.value === 'name-asc') sorted.sort((a,b) => a.querySelector('h3').textContent.localeCompare(b.querySelector('h3').textContent));
            else if (productSort.value === 'price-asc') sorted.sort((a,b) => priceOf(a)-priceOf(b));
            else if (productSort.value === 'price-desc') sorted.sort((a,b) => priceOf(b)-priceOf(a));
            else sorted.sort((a,b) => originalOrder.get(a)-originalOrder.get(b));
            sorted.forEach(card => productGrid.appendChild(card));
        });

        // Testimonial Slider
        const testimonialSlider = document.querySelector('.testimonial-slider');
        let isDown = false;
        let startX;
        let scrollLeft;
        
        testimonialSlider.addEventListener('mousedown', (e) => {
            isDown = true;
            startX = e.pageX - testimonialSlider.offsetLeft;
            scrollLeft = testimonialSlider.scrollLeft;
        });
        
        testimonialSlider.addEventListener('mouseleave', () => {
            isDown = false;
        });
        
        testimonialSlider.addEventListener('mouseup', () => {
            isDown = false;
        });
        
        testimonialSlider.addEventListener('mousemove', (e) => {
            if(!isDown) return;
            e.preventDefault();
            const x = e.pageX - testimonialSlider.offsetLeft;
            const walk = (x - startX) * 2;
            testimonialSlider.scrollLeft = scrollLeft - walk;
        });
    </script>
</body>
</html>
