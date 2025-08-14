<%@ page import="java.util.List" %>
<%@ page import="model.Complaint" %>
<%@ page session="true" %>
<%
    List<Complaint> complaints = (List<Complaint>) request.getAttribute("complaints");
%>
<html>
<head>
    <title>Complaint History</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body {
            font-family: 'Arial', sans-serif;
            line-height: 1.6;
            color: #333;
            background-color: #f8f9fa;
            margin: 0;
            padding: 20px;
        }
        
        .container {
            max-width: 1000px;
            margin: 0 auto;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            padding: 20px;
            overflow-x: auto;
        }
        
        h2 {
            color: #2c3e50;
            margin-top: 0;
            margin-bottom: 20px;
            font-weight: 600;
            font-size: 1.5rem;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
            min-width: 600px; /* Ensures table doesn't get too narrow on mobile */
        }
        
        th {
            background-color: #f1f5f9;
            color: #4a5568;
            text-align: left;
            padding: 12px 15px;
            font-weight: 500;
            border-bottom: 2px solid #e2e8f0;
            font-size: 0.9rem;
        }
        
        td {
            padding: 12px 15px;
            border-bottom: 1px solid #edf2f7;
            font-size: 0.9rem;
        }
        
        tr:hover {
            background-color: #f8fafc;
        }
        
        .status {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 0.85em;
            font-weight: 500;
            white-space: nowrap;
        }
        
        .status-pending {
            background-color: #fff4e6;
            color: #e67e22;
        }
        
        .status-in-progress {
            background-color: #e6f3ff;
            color: #2980b9;
        }
        
        .status-resolved {
            background-color: #e6f7ee;
            color: #27ae60;
        }
        
        .no-complaints {
            text-align: center;
            padding: 40px 20px;
            color: #7f8c8d;
            font-size: 1.1em;
        }
        
        .description {
            max-width: 300px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        
        /* Responsive styles */
        @media (max-width: 768px) {
            .container {
                padding: 15px;
                border-radius: 0;
            }
            
            h2 {
                font-size: 1.3rem;
                margin-bottom: 15px;
            }
            
            th, td {
                padding: 8px 10px;
                font-size: 0.85rem;
            }
            
            .description {
                max-width: 200px;
            }
        }
        
        @media (max-width: 480px) {
            body {
                padding: 10px;
            }
            
            .container {
                padding: 10px;
            }
            
            h2 {
                font-size: 1.2rem;
            }
            
            .description {
                max-width: 150px;
            }
            
            .status {
                padding: 3px 8px;
                font-size: 0.8em;
            }
        }
        
        /* Print styles */
        @media print {
            body {
                background-color: white;
                padding: 0;
                font-size: 12pt;
            }
            
            .container {
                box-shadow: none;
                padding: 0;
                max-width: 100%;
            }
            
            table {
                page-break-inside: auto;
            }
            
            tr {
                page-break-inside: avoid;
                page-break-after: auto;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Your Complaints</h2>
        
        <% if (complaints != null && !complaints.isEmpty()) { %>
            <div class="table-responsive">
                <table>
                    <thead>
                        <tr>
                            <th>Title</th>
                            <th>Description</th>
                            <th>Status</th>
                            <th>Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Complaint c : complaints) { %>
                            <tr>
                                <td><%= c.getTitle() %></td>
                                <td class="description" title="<%= c.getDescription() %>">
                                    <%= c.getDescription().length() > 50 ? 
                                        c.getDescription().substring(0, 50) + "..." : 
                                        c.getDescription() %>
                                </td>
                                <td>
                                    <span class="status status-<%= c.getStatus().toLowerCase().replace(" ", "-") %>">
                                        <%= c.getStatus() %>
                                    </span>
                                </td>
                                <td><%= c.getCreatedAt() %></td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } else { %>
            <div class="no-complaints">
                No complaints submitted yet
            </div>
        <% } %>
    </div>
</body>
</html>