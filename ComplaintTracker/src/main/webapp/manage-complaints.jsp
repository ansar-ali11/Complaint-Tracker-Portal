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
<html>
<head>
    <title>Manage Complaints</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <div class="container">
        <h2>Manage Complaints</h2>
        <table>
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            <% for (Complaint c : complaints) { %>
                <tr>
                    <td><%= c.getId() %></td>
                    <td><%= c.getTitle() %></td>
                    <td><%= c.getStatus() %></td>
                    <td>
                        <a href="complaint-details.jsp?id=<%= c.getId() %>">View</a>
                    </td>
                </tr>
            <% } %>
        </table>
    </div>
</body>
</html>
