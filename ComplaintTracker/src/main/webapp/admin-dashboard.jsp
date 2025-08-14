<%@ page import="java.util.List" %>
<%@ page import="model.Complaint" %>
<%@ page import="model.User" %>
<%@ page session="true" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Complaint> complaints = (List<Complaint>) request.getAttribute("complaints");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Complaint Management System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #4361ee;
            --primary-light: #e0e7ff;
            --secondary: #3f37c9;
            --success: #4cc9f0;
            --danger: #f72585;
            --warning: #f8961e;
            --info: #4895ef;
            --dark: #212529;
            --light: #f8f9fa;
            --sidebar: #1a1c23;
            --sidebar-hover: #2d3139;
            --card-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f5f7fb;
            color: #333;
            overflow-x: hidden;
        }

        /* Sidebar Styles */
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            width: 260px;
            height: 100vh;
            background-color: var(--sidebar);
            color: white;
            transition: all 0.3s ease;
            z-index: 1000;
            transform: translateX(-100%);
        }

        .sidebar.active {
            transform: translateX(0);
        }

        .sidebar-brand {
            display: flex;
            align-items: center;
            justify-content: center;
            height: 80px;
            padding: 1.5rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .sidebar-brand h3 {
            color: white;
            font-size: 1.2rem;
            font-weight: 600;
        }

        .sidebar-menu {
            padding: 1.5rem;
        }

        .sidebar-menu h4 {
            color: #aaa;
            font-size: 0.8rem;
            text-transform: uppercase;
            margin-bottom: 1rem;
            letter-spacing: 1px;
        }

        .sidebar-menu a {
            display: flex;
            align-items: center;
            color: #ddd;
            text-decoration: none;
            padding: 0.8rem 1rem;
            border-radius: 5px;
            margin-bottom: 0.5rem;
            transition: all 0.3s ease;
        }

        .sidebar-menu a:hover, .sidebar-menu a.active {
            background-color: var(--sidebar-hover);
            color: white;
        }

        .sidebar-menu a i {
            margin-right: 0.8rem;
            font-size: 1.1rem;
        }

        /* Main Content Styles */
        .main-content {
            transition: all 0.3s ease;
            position: relative;
        }

        /* Mobile Menu Toggle */
        .menu-toggle {
            display: none;
            position: fixed;
            top: 1rem;
            left: 1rem;
            z-index: 1100;
            background: var(--primary);
            color: white;
            width: 40px;
            height: 40px;
            border-radius: 5px;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }

        /* Topbar Styles */
        .topbar {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            height: 70px;
            background-color: white;
            box-shadow: var(--card-shadow);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 1.5rem;
            z-index: 999;
            transition: all 0.3s ease;
        }

        .topbar-left h2 {
            color: var(--dark);
            font-size: 1.3rem;
            font-weight: 600;
        }

        .topbar-right {
            display: flex;
            align-items: center;
        }

        .user-profile {
            display: flex;
            align-items: center;
            cursor: pointer;
        }

        .user-profile img {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            margin-right: 0.5rem;
            object-fit: cover;
        }

        .user-info h5 {
            font-size: 0.9rem;
            margin-bottom: 0.1rem;
            color: var(--dark);
        }

        .user-info p {
            font-size: 0.7rem;
            color: #777;
            display: none;
        }

        /* Content Area */
        .content {
            padding: 5rem 1rem 2rem;
            transition: all 0.3s ease;
        }

        .page-header {
            display: flex;
            flex-direction: column;
            margin-bottom: 1.5rem;
        }

        .page-header h1 {
            font-size: 1.5rem;
            color: var(--dark);
            font-weight: 600;
            margin-bottom: 1rem;
        }

        /* Stats Cards */
        .stats-cards {
            display: grid;
            grid-template-columns: 1fr;
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .card {
            background-color: white;
            border-radius: 10px;
            padding: 1.2rem;
            box-shadow: var(--card-shadow);
        }

        .stat-card {
            display: flex;
            align-items: center;
        }

        .stat-icon {
            width: 50px;
            height: 50px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 1rem;
            font-size: 1.3rem;
        }

        .stat-icon.pending {
            background-color: rgba(248, 150, 30, 0.1);
            color: var(--warning);
        }

        .stat-icon.in-progress {
            background-color: rgba(72, 149, 239, 0.1);
            color: var(--info);
        }

        .stat-icon.resolved {
            background-color: rgba(76, 201, 240, 0.1);
            color: var(--success);
        }

        .stat-icon.total {
            background-color: rgba(67, 97, 238, 0.1);
            color: var(--primary);
        }

        .stat-info h3 {
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 0.2rem;
        }

        .stat-info p {
            color: #777;
            font-size: 0.8rem;
        }

        /* Complaints Table */
        .table-container {
            background-color: white;
            border-radius: 10px;
            padding: 1rem;
            box-shadow: var(--card-shadow);
            overflow-x: auto;
            -webkit-overflow-scrolling: touch;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 600px;
        }

        th, td {
            padding: 0.8rem;
            text-align: left;
            border-bottom: 1px solid #eee;
        }

        th {
            background-color: #f8f9fa;
            color: #555;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.7rem;
            letter-spacing: 0.5px;
        }

        tr:hover {
            background-color: #f8f9fa;
        }

        .status-badge {
            display: inline-block;
            padding: 0.3rem 0.6rem;
            border-radius: 20px;
            font-size: 0.7rem;
            font-weight: 500;
        }

        .status-pending {
            background-color: rgba(248, 150, 30, 0.1);
            color: var(--warning);
        }

        .status-in-progress {
            background-color: rgba(72, 149, 239, 0.1);
            color: var(--info);
        }

        .status-resolved {
            background-color: rgba(76, 201, 240, 0.1);
            color: var(--success);
        }

        .action-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 0.4rem 0.8rem;
            border-radius: 5px;
            font-size: 0.75rem;
            font-weight: 500;
            text-decoration: none;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
            margin: 0.1rem;
        }

        .action-btn i {
            margin-right: 0.3rem;
            font-size: 0.7rem;
        }

        .btn-view {
            background-color: var(--primary-light);
            color: var(--primary);
        }

        .btn-view:hover {
            background-color: var(--primary);
            color: white;
        }

        .btn-edit {
            background-color: rgba(72, 149, 239, 0.1);
            color: var(--info);
        }

        .btn-edit:hover {
            background-color: var(--info);
            color: white;
        }

        .no-data {
            text-align: center;
            padding: 1.5rem;
            color: #777;
        }

        .no-data i {
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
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

        /* Desktop Styles */
        @media screen and (min-width: 769px) {
            .sidebar {
                transform: translateX(0);
            }
            
            .main-content {
                margin-left: 260px;
            }
            
            .topbar {
                left: 260px;
                height: 80px;
                padding: 0 2rem;
            }
            
            .topbar-left h2 {
                font-size: 1.5rem;
            }
            
            .content {
                padding: 6rem 2rem 2rem;
            }
            
            .page-header {
                flex-direction: row;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 2rem;
            }
            
            .page-header h1 {
                font-size: 1.8rem;
                margin-bottom: 0;
            }
            
            .stats-cards {
                grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
                gap: 1.5rem;
                margin-bottom: 2rem;
            }
            
            .card {
                padding: 1.5rem;
            }
            
            .stat-card {
                display: flex;
                align-items: center;
            }
            
            .stat-icon {
                width: 60px;
                height: 60px;
                font-size: 1.5rem;
            }
            
            .stat-info h3 {
                font-size: 1.8rem;
            }
            
            .stat-info p {
                font-size: 0.9rem;
            }
            
            .table-container {
                padding: 1.5rem;
            }
            
            table {
                min-width: auto;
            }
            
            th, td {
                padding: 1rem;
            }
            
            .user-profile img {
                width: 40px;
                height: 40px;
            }
            
            .user-info p {
                display: block;
            }
        }

        /* Tablet Styles */
        @media screen and (min-width: 481px) and (max-width: 768px) {
            .stats-cards {
                grid-template-columns: repeat(2, 1fr);
            }
            
            .user-info p {
                display: block;
            }
        }
    </style>
</head>
<body>

<!-- Mobile Menu Toggle Button -->
<div class="menu-toggle" id="mobile-menu-toggle">
    <i class="fas fa-bars"></i>
</div>

<!-- Overlay for mobile menu -->
<div class="overlay" id="overlay"></div>

<div class="sidebar">
    <div class="sidebar-brand">
        <h3>Complaint Tracker</h3>
    </div>
    
    <div class="sidebar-menu">
        <h4>Main Menu</h4>
        <a href="admin-dashboard" class="active">
            <i class="fas fa-tachometer-alt"></i>
            <span>Dashboard</span>
        </a>
        
        <h4>Actions</h4>
        <a href="index.jsp">
            <i class="fas fa-sign-out-alt"></i>
            <span>Logout</span>
        </a>
    </div>
</div>

<div class="main-content">
    <div class="topbar">
        <div class="topbar-left">
            <h2>Admin Dashboard</h2>
        </div>
        
        <div class="topbar-right">
            <div class="user-profile">
                <img src="https://ui-avatars.com/api/?name=<%= user.getName() %>&background=random" alt="User">
                <div class="user-info">
                    <h5><%= user.getName() %></h5>
                    <p>Administrator</p>
                </div>
            </div>
        </div>
    </div>
    
    <div class="content">
        <div class="page-header">
            <h1>Complaint Management</h1>
        </div>
        
       
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>User</th>
                        <th>Title</th>
                        <th>Status</th>
                        <th>Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (complaints != null && !complaints.isEmpty()) {
                            for (Complaint c : complaints) {
                    %>
                    <tr>
                        <td data-label="ID">#<%= c.getId() %></td>
                        <td data-label="User">User <%= c.getUserId() %></td>
                        <td data-label="Title"><%= c.getTitle() %></td>
                        <td data-label="Status">
                            <span class="status-badge status-<%= c.getStatus().toLowerCase().replace(" ", "-") %>">
                                <%= c.getStatus() %>
                            </span>
                        </td>
                        <td data-label="Date"><%= c.getCreatedAt() %></td>
                        <td data-label="Actions">
                            <a href="complaint-details.jsp?id=<%= c.getId() %>" class="action-btn btn-view">
                                <i class="fas fa-eye"></i> Edit
                            </a>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="6" class="no-data">
                            <i class="fas fa-inbox"></i>
                            <p>No complaints found</p>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script>
    // Mobile menu toggle functionality
    const menuToggle = document.getElementById('mobile-menu-toggle');
    const sidebar = document.querySelector('.sidebar');
    const overlay = document.getElementById('overlay');
    
    menuToggle.addEventListener('click', function() {
        sidebar.classList.toggle('active');
        overlay.classList.toggle('active');
        document.body.classList.toggle('no-scroll');
    });
    
    overlay.addEventListener('click', function() {
        sidebar.classList.remove('active');
        overlay.classList.remove('active');
        document.body.classList.remove('no-scroll');
    });
    
    // Add data-label attributes to table cells for mobile view
    document.addEventListener('DOMContentLoaded', function() {
        const headers = document.querySelectorAll('th');
        const rows = document.querySelectorAll('tbody tr');
        
        rows.forEach(row => {
            const cells = row.querySelectorAll('td');
            cells.forEach((cell, index) => {
                if (headers[index]) {
                    cell.setAttribute('data-label', headers[index].textContent);
                }
            });
        });
    });
    
    // Close menu when clicking on a menu item (for mobile)
    const menuItems = document.querySelectorAll('.sidebar-menu a');
    menuItems.forEach(item => {
        item.addEventListener('click', function() {
            if (window.innerWidth < 769) {
                sidebar.classList.remove('active');
                overlay.classList.remove('active');
                document.body.classList.remove('no-scroll');
            }
        });
    });
</script>

</body>
</html>