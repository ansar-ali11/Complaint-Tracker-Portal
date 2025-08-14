<%@ page import="model.User" %>
<%@ page session="true" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"student".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
    <title>Student Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        :root {
            --primary-color: #4361ee;
            --secondary-color: #3a0ca3;
            --light-color: #f8f9fa;
            --dark-color: #212529;
            --danger-color: #dc3545;
            --card-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            --sidebar-width: 200px;
            --mobile-header-height: 60px;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f7fa;
            color: var(--dark-color);
            min-height: 100vh;
        }
        
        /* Mobile Menu Toggle */
        .mobile-menu-toggle {
            display: none;
            position: fixed;
            top: 15px;
            left: 15px;
            z-index: 1001;
            background: var(--primary-color);
            color: white;
            width: 40px;
            height: 40px;
            border-radius: 5px;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }
        
        /* Overlay for mobile menu */
        .overlay {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-color: rgba(0,0,0,0.5);
            z-index: 999;
            opacity: 0;
            visibility: hidden;
            transition: all 0.3s ease;
        }
        
        .overlay.active {
            opacity: 1;
            visibility: visible;
        }
        
        /* Sidebar Navigation - Mobile First */
        .sidebar {
            width: var(--sidebar-width);
            background: white;
            box-shadow: 2px 0 10px rgba(0, 0, 0, 0.1);
            padding: 20px 0;
            position: fixed;
            height: 100vh;
            display: flex;
            flex-direction: column;
            z-index: 1000;
            transform: translateX(-100%);
            transition: transform 0.3s ease;
        }
        
        .sidebar.active {
            transform: translateX(0);
        }
        
        .brand {
            padding: 0 20px 20px;
            border-bottom: 1px solid #eee;
            margin-bottom: 20px;
        }
        
        .brand h2 {
            color: var(--primary-color);
            font-size: 1.3rem;
        }
        
        .nav-menu {
            flex-grow: 1;
            overflow-y: auto;
        }
        
        .nav-item {
            display: flex;
            align-items: center;
            padding: 12px 20px;
            color: #555;
            text-decoration: none;
            transition: all 0.3s;
            font-size: 0.9rem;
        }
        
        .nav-item i {
            margin-right: 12px;
            width: 20px;
            text-align: center;
            font-size: 1rem;
        }
        
        .nav-item:hover {
            background-color: #f0f4f8;
            color: var(--primary-color);
        }
        
        .nav-item.active {
            background-color: #e6f0ff;
            color: var(--primary-color);
            border-left: 4px solid var(--primary-color);
        }
        
        .logout-area {
            padding: 15px 20px;
            border-top: 1px solid #eee;
        }
        
        .logout-btn {
            display: flex;
            align-items: center;
            color: #555;
            text-decoration: none;
            transition: all 0.3s;
            font-size: 0.9rem;
        }
        
        .logout-btn:hover {
            color: var(--danger-color);
        }
        
        .logout-btn i {
            margin-right: 12px;
            font-size: 1rem;
        }
        
        /* Main Content Area - Mobile First */
        .main-content {
            padding: 20px;
            width: 100%;
            min-height: 100vh;
        }
        
        .header {
            display: flex;
            flex-direction: column;
            margin-bottom: 20px;
        }
        
        .welcome-message h1 {
            font-size: 1.5rem;
            color: var(--dark-color);
            margin-bottom: 5px;
        }
        
        .welcome-message h1 span {
            color: var(--primary-color);
        }
        
        .welcome-message p {
            color: #666;
            font-size: 0.9rem;
        }
        
        .user-profile {
            display: flex;
            align-items: center;
            margin-top: 15px;
        }
        
        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: var(--primary-color);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            margin-right: 12px;
            font-size: 1rem;
        }
        
        /* Dashboard Cards - Mobile First */
        .dashboard-cards {
            display: grid;
            grid-template-columns: 1fr;
            gap: 20px;
        }
        
        .dashboard-card {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: var(--card-shadow);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border-top: 4px solid var(--primary-color);
        }
        
        .dashboard-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
        }
        
        .card-icon {
            font-size: 2rem;
            color: var(--primary-color);
            margin-bottom: 15px;
        }
        
        .card-title {
            font-size: 1.2rem;
            margin-bottom: 10px;
            color: var(--dark-color);
        }
        
        .card-description {
            color: #666;
            margin-bottom: 20px;
            line-height: 1.5;
            font-size: 0.9rem;
        }
        
        .card-link {
            display: inline-flex;
            align-items: center;
            background-color: var(--primary-color);
            color: white;
            padding: 8px 16px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: 500;
            font-size: 0.9rem;
            transition: background-color 0.3s;
        }
        
        .card-link i {
            margin-left: 6px;
            transition: transform 0.3s;
            font-size: 0.8rem;
        }
        
        .card-link:hover {
            background-color: var(--secondary-color);
        }
        
        .card-link:hover i {
            transform: translateX(3px);
        }
        
        /* Tablet Styles */
        @media (min-width: 768px) {
            .sidebar {
                transform: translateX(0);
            }
            
            .main-content {
                margin-left: var(--sidebar-width);
                padding: 30px;
            }
            
            .header {
                flex-direction: row;
                justify-content: space-between;
                align-items: center;
            }
            
            .user-profile {
                margin-top: 0;
            }
            
            .dashboard-cards {
                grid-template-columns: repeat(2, 1fr);
                gap: 25px;
            }
            
            .dashboard-card {
                padding: 25px;
            }
        }
        
        /* Desktop Styles */
        @media (min-width: 992px) {
            .brand h2 {
                font-size: 1.5rem;
            }
            
            .nav-item {
                padding: 15px 25px;
                font-size: 1rem;
            }
            
            .welcome-message h1 {
                font-size: 1.8rem;
            }
            
            .dashboard-card {
                padding: 30px;
            }
            
            .card-icon {
                font-size: 2.5rem;
            }
            
            .card-title {
                font-size: 1.3rem;
            }
        }
        
        /* Mobile Styles */
        @media (max-width: 767px) {
            .mobile-menu-toggle {
                display: flex;
            }
            
            .main-content {
                padding-top: 80px;
            }
        }
    </style>
</head>
<body>
    <!-- Mobile Menu Toggle -->
    <div class="mobile-menu-toggle" id="mobileMenuToggle">
        <i class="fas fa-bars"></i>
    </div>
    
    <!-- Overlay for mobile menu -->
    <div class="overlay" id="overlay"></div>
    
    <!-- Sidebar Navigation -->
    <div class="sidebar" id="sidebar">
        <div class="brand">
            <h2>Complaint Portal</h2>
        </div>
        
        <div class="nav-menu">
            <a href="#" class="nav-item active">
                <i class="fas fa-tachometer-alt"></i>
                Dashboard
            </a>
            <a href="new-complaint.jsp" class="nav-item">
                <i class="fas fa-plus-circle"></i>
                New Complaint
            </a>
            <a href="complaint-history" class="nav-item">
                <i class="fas fa-history"></i>
                Complaint History
            </a>
        </div>
        
        <div class="logout-area">
            <a href="index.jsp" class="logout-btn">
                <i class="fas fa-sign-out-alt"></i>
                Logout
            </a>
        </div>
    </div>
    
    <!-- Main Content Area -->
    <div class="main-content">
        <div class="header">
            <div class="welcome-message">
                <h1>Welcome, <span><%= user.getName() %></span></h1>
                <p>Student Dashboard</p>
            </div>
            
            <div class="user-profile">
                <div class="user-avatar">
                    <%= user.getName().charAt(0) %>
                </div>
                <div class="user-info">
                    <div><%= user.getName() %></div>
                    <small>Student</small>
                </div>
            </div>
        </div>
        
        <div class="dashboard-cards">
            <div class="dashboard-card">
                <div class="card-icon">
                    <i class="fas fa-plus-circle"></i>
                </div>
                <h3 class="card-title">Submit New Complaint</h3>
                <p class="card-description">Report any issues or problems you're experiencing in your dormitory or campus facilities.</p>
                <a href="new-complaint.jsp" class="card-link">
                    Create Complaint
                    <i class="fas fa-arrow-right"></i>
                </a>
            </div>
            
            <div class="dashboard-card">
                <div class="card-icon">
                    <i class="fas fa-history"></i>
                </div>
                <h3 class="card-title">Complaint History</h3>
                <p class="card-description">Track the status of all your submitted complaints and view previous resolutions.</p>
                <a href="complaint-history" class="card-link">
                    View History
                    <i class="fas fa-arrow-right"></i>
                </a>
            </div>
           
            
            
        </div>
    </div>
    
    <script>
        // Mobile menu functionality
        const mobileMenuToggle = document.getElementById('mobileMenuToggle');
        const sidebar = document.getElementById('sidebar');
        const overlay = document.getElementById('overlay');
        
        mobileMenuToggle.addEventListener('click', function() {
            sidebar.classList.toggle('active');
            overlay.classList.toggle('active');
            document.body.classList.toggle('no-scroll');
        });
        
        overlay.addEventListener('click', function() {
            sidebar.classList.remove('active');
            overlay.classList.remove('active');
            document.body.classList.remove('no-scroll');
        });
        
        // Close menu when clicking on a menu item (for mobile)
        const menuItems = document.querySelectorAll('.nav-item');
        menuItems.forEach(item => {
            item.addEventListener('click', function() {
                if (window.innerWidth < 768) {
                    sidebar.classList.remove('active');
                    overlay.classList.remove('active');
                    document.body.classList.remove('no-scroll');
                }
            });
        });
        
        // Auto-close menu when window is resized to desktop
        window.addEventListener('resize', function() {
            if (window.innerWidth >= 768) {
                sidebar.classList.remove('active');
                overlay.classList.remove('active');
                document.body.classList.remove('no-scroll');
            }
        });
    </script>
</body>
</html>