<%@ page import="model.Complaint" %>
<%@ page import="DAO.ComplaintDAO" %>
<%@ page session="true" %>
<%
    Complaint complaint = null;
    try {
        int complaintId = Integer.parseInt(request.getParameter("id"));
        complaint = ComplaintDAO.getComplaintById(complaintId);
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("error.jsp");
        return;
    }

    if (complaint == null) {
        response.sendRedirect("error.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaint Details - Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #4f46e5;
            --primary-light: #eef2ff;
            --primary-dark: #4338ca;
            --success: #10b981;
            --warning: #f59e0b;
            --danger: #ef4444;
            --info: #3b82f6;
            --dark: #1f2937;
            --light: #f9fafb;
            --gray: #6b7280;
            --gray-light: #e5e7eb;
            --sidebar-width: 280px;
            --topbar-height: 70px;
            --card-radius: 12px;
            --transition: all 0.3s ease;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--light);
            color: var(--dark);
            line-height: 1.6;
        }

        /* Layout */
        .app-container {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar */
        .sidebar {
            width: var(--sidebar-width);
            background: white;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.05);
            position: fixed;
            height: 100vh;
            z-index: 100;
            transition: var(--transition);
        }

        .sidebar-brand {
            display: flex;
            align-items: center;
            padding: 1.5rem;
            height: var(--topbar-height);
            border-bottom: 1px solid var(--gray-light);
        }

        .sidebar-brand h3 {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--primary);
            margin-left: 0.75rem;
        }

        /* Main Content */
        .main-content {
            flex: 1;
            margin-left: var(--sidebar-width);
            transition: var(--transition);
        }

        /* Topbar */
        .topbar {
            height: var(--topbar-height);
            background: white;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 2rem;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            position: sticky;
            top: 0;
            z-index: 90;
        }

        .topbar-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--dark);
        }

        /* Content Area */
        .content {
            padding: 2rem;
        }

        /* Complaint Details Card */
        .complaint-card {
            background: white;
            border-radius: var(--card-radius);
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
            overflow: hidden;
            margin-bottom: 2rem;
        }

        .card-header {
            padding: 1.5rem;
            border-bottom: 1px solid var(--gray-light);
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: var(--primary-light);
        }

        .card-header h2 {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--primary-dark);
        }

        .complaint-id {
            background: var(--primary);
            color: white;
            padding: 0.35rem 0.8rem;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
        }

        .card-body {
            padding: 1.5rem;
        }

        .detail-grid {
            display: grid;
            grid-template-columns: 180px 1fr;
            gap: 1.5rem;
        }

        .detail-label {
            font-weight: 500;
            color: var(--gray);
            align-self: start;
        }

        .detail-value {
            font-weight: 400;
        }

        .description-box {
            background: var(--light);
            border-radius: 8px;
            padding: 1rem;
            border-left: 4px solid var(--primary);
            margin-top: 0.5rem;
        }

        /* Status Badges */
        .status-badge {
            display: inline-flex;
            align-items: center;
            padding: 0.4rem 0.8rem;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
        }

        .status-badge i {
            margin-right: 0.4rem;
            font-size: 0.7rem;
        }

        .status-pending {
            background: rgba(245, 158, 11, 0.1);
            color: var(--warning);
        }

        .status-in-progress {
            background: rgba(59, 130, 246, 0.1);
            color: var(--info);
        }

        .status-resolved {
            background: rgba(16, 185, 129, 0.1);
            color: var(--success);
        }

        /* Update Status Form */
        .status-form {
            background: white;
            border-radius: var(--card-radius);
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
            padding: 1.5rem;
        }

        .form-title {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 1.5rem;
            color: var(--dark);
            display: flex;
            align-items: center;
        }

        .form-title i {
            margin-right: 0.5rem;
            color: var(--primary);
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: var(--gray);
        }

        .form-control {
            width: 100%;
            padding: 0.8rem 1rem;
            border: 1px solid var(--gray-light);
            border-radius: 8px;
            font-family: 'Inter', sans-serif;
            font-size: 0.95rem;
            transition: var(--transition);
            background: var(--light);
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
        }

        select.form-control {
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='%236b7280' viewBox='0 0 16 16'%3E%3Cpath d='M7.247 11.14 2.451 5.658C1.885 5.013 2.345 4 3.204 4h9.592a1 1 0 0 1 .753 1.659l-4.796 5.48a1 1 0 0 1-1.506 0z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 1rem center;
            background-size: 12px;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 0.8rem 1.5rem;
            border-radius: 8px;
            font-size: 0.95rem;
            font-weight: 500;
            cursor: pointer;
            transition: var(--transition);
            border: none;
        }

        .btn i {
            margin-right: 0.5rem;
        }

        .btn-primary {
            background: var(--primary);
            color: white;
        }

        .btn-primary:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            color: var(--primary);
            text-decoration: none;
            margin-top: 1.5rem;
            font-weight: 500;
            transition: var(--transition);
        }

        .back-link:hover {
            color: var(--primary-dark);
            text-decoration: underline;
        }

        .back-link i {
            margin-right: 0.5rem;
        }

        /* Timeline */
        .timeline {
            margin-top: 2rem;
        }

        .timeline-item {
            position: relative;
            padding-left: 2rem;
            margin-bottom: 1.5rem;
        }

        .timeline-item:last-child {
            margin-bottom: 0;
        }

        .timeline-marker {
            position: absolute;
            left: 0;
            top: 0;
            width: 16px;
            height: 16px;
            border-radius: 50%;
            background: var(--primary);
            border: 3px solid white;
            box-shadow: 0 0 0 2px var(--primary);
        }

        .timeline-content {
            background: white;
            border-radius: 8px;
            padding: 1rem;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        .timeline-date {
            font-size: 0.8rem;
            color: var(--gray);
            margin-bottom: 0.25rem;
        }

        .timeline-text {
            font-size: 0.9rem;
        }

        /* Responsive Styles */
        @media (max-width: 1200px) {
            .sidebar {
                transform: translateX(-100%);
            }
            
            .main-content {
                margin-left: 0;
            }
            
            .sidebar.active {
                transform: translateX(0);
            }
        }

        @media (max-width: 768px) {
            .content {
                padding: 1rem;
            }
            
            .detail-grid {
                grid-template-columns: 1fr;
                gap: 1rem;
            }
            
            .topbar {
                padding: 0 1rem;
            }
            
            .card-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 0.5rem;
            }
            
            .complaint-id {
                align-self: flex-start;
            }
        }

        @media (max-width: 480px) {
            :root {
                --topbar-height: 60px;
            }
            
            .card-body, .status-form {
                padding: 1rem;
            }
            
            .btn {
                width: 100%;
                padding: 0.8rem;
            }
        }

        /* Print Styles */
        @media print {
            .sidebar, .topbar {
                display: none;
            }
            
            .main-content {
                margin-left: 0;
            }
            
            .content {
                padding: 0;
            }
            
            .complaint-card, .status-form {
                box-shadow: none;
                border: 1px solid #ddd;
            }
            
            .btn {
                display: none;
            }
        }
    </style>
</head>
<body>
<div class="app-container">
    <!-- Sidebar -->
    <aside class="sidebar">
        <div class="sidebar-brand">
            <i class="fas fa-bug"></i>
            <h3>Complaint Tracker</h3>
        </div>
        <!-- Sidebar menu items would go here -->
    </aside>

    <!-- Main Content -->
    <main class="main-content">
        <!-- Topbar -->
        <header class="topbar">
            <div class="topbar-title">Complaint Details</div>
            <!-- Topbar actions would go here -->
        </header>

        <!-- Content -->
        <div class="content">
            <!-- Complaint Details Card -->
            <div class="complaint-card">
                <div class="card-header">
                    <h2><i class="fas fa-file-alt"></i> Complaint Information</h2>
                    <span class="complaint-id">ID: #<%= complaint.getId() %></span>
                </div>
                
                <div class="card-body">
                    <div class="detail-grid">
                        <div class="detail-label">Title</div>
                        <div class="detail-value"><%= complaint.getTitle() %></div>
                        
                        <div class="detail-label">Description</div>
                        <div class="detail-value">
                            <div class="description-box">
                                <%= complaint.getDescription() %>
                            </div>
                        </div>
                        
                        <div class="detail-label">Status</div>
                        <div class="detail-value">
                            <span class="status-badge status-<%= complaint.getStatus().toLowerCase().replace(" ", "-") %>">
                                <%
                                    String statusIcon = "";
                                    if (complaint.getStatus().equalsIgnoreCase("Pending")) {
                                        statusIcon = "fas fa-clock";
                                    } else if (complaint.getStatus().equalsIgnoreCase("In Progress")) {
                                        statusIcon = "fas fa-spinner";
                                    } else {
                                        statusIcon = "fas fa-check-circle";
                                    }
                                %>
                                <i class="<%= statusIcon %>"></i>
                                <%= complaint.getStatus() %>
                            </span>
                        </div>
                        
                        <div class="detail-label">Date Submitted</div>
                        <div class="detail-value"><%= complaint.getCreatedAt() %></div>
                        
                    </div>
                </div>
            </div>
            
            <!-- Status Update Form -->
            <div class="status-form">
                <h3 class="form-title"><i class="fas fa-sync-alt"></i> Update Status</h3>
                <form action="updateComplaintStatus" method="post">
                    <input type="hidden" name="id" value="<%= complaint.getId() %>">
                    
                    <div class="form-group">
                        <label for="status" class="form-label">New Status</label>
                        <select name="status" id="status" class="form-control" required>
                            <option value="Pending" <%= "Pending".equals(complaint.getStatus()) ? "selected" : "" %>>Pending</option>
                            <option value="In Progress" <%= "In Progress".equals(complaint.getStatus()) ? "selected" : "" %>>In Progress</option>
                            <option value="Resolved" <%= "Resolved".equals(complaint.getStatus()) ? "selected" : "" %>>Resolved</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="remarks" class="form-label">Remarks (Optional)</label>
                        <textarea name="remarks" id="remarks" class="form-control" rows="3" placeholder="Add any additional comments..."></textarea>
                    </div>
                    
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-save"></i> Update Status
                    </button>
                </form>
            </div>
            
            <!-- Activity Timeline -->
            <div class="timeline">
                <h3 class="form-title"><i class="fas fa-history"></i> Activity Log</h3>
                
                <div class="timeline-item">
                    <div class="timeline-marker"></div>
                    <div class="timeline-content">
                        <div class="timeline-date"><%= complaint.getCreatedAt() %></div>
                        <div class="timeline-text">Complaint was created and set to <strong><%= complaint.getStatus() %></strong> status</div>
                    </div>
                </div>
                
                <!-- Additional timeline items would be dynamically added here -->
            </div>
            
            
        </div>
    </main>
</div>

<script>
    // Mobile sidebar toggle functionality
    document.addEventListener('DOMContentLoaded', function() {
        // This would be connected to a hamburger menu button in a real implementation
        const sidebar = document.querySelector('.sidebar');
        
        // Example: Toggle sidebar on button click (button not included in this HTML)
        // document.querySelector('.menu-toggle').addEventListener('click', function() {
        //     sidebar.classList.toggle('active');
        // });
        
        // Responsive form handling could be added here
    });
</script>
</body>
</html>