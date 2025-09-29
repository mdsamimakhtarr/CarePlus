<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>

<%
    // Session check
    if(session == null || session.getAttribute("adminName") == null){
        response.sendRedirect("AdminLogin.jsp");
        return;
    }
    String adminName = (String) session.getAttribute("adminName");
    String adminEmail = (String) session.getAttribute("adminEmail");

    String DB_URL = "jdbc:mysql://localhost:3306/careplus";
    String DB_USER = "root";
    String DB_PASS = "Samim";

    Connection con = null;
    Statement stmt = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
        stmt = con.createStatement();
        rs = stmt.executeQuery("SELECT * FROM queries ORDER BY created_at DESC");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Panel - User Queries</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

<style>
body {
    font-family: Arial, sans-serif;
    margin: 0;
    background: #f4f4f4;
    color: #1c1c1c;
}

/* Navbar */
.navbar {
    background: #1c1c1c;
}
.navbar-brand {
    color: #00ffd5 !important;
    font-weight: bold;
}
.btn-logout {
    background: linear-gradient(90deg, #00ffd5, #00695c);
    color: #1c1c1c;
    border: none;
    border-radius: 25px;
    padding: 8px 20px;
    font-weight: 600;
    transition: all 0.3s ease;
}
.btn-logout:hover {
    transform: scale(1.05);
    color: #fff;
}

/* Sidebar */
.sidebar {
    width: 220px;
    background: #1c1c1c;
    position: fixed;
    top: 0;
    bottom: 0;
    padding-top: 80px;
    overflow-y: auto;
}
.sidebar h5 {
    text-align: center;
    padding: 15px;
    color: #00ffd5;
    border-bottom: 1px solid rgba(0,255,213,0.2);
}
.sidebar ul {
    list-style: none;
    padding: 0;
}
.sidebar ul li {
    padding: 15px 20px;
    border-bottom: 1px solid rgba(0,255,213,0.2);
}
.sidebar ul li a {
    color: #fff;
    text-decoration: none;
    display: block;
    font-weight: 500;
}
.sidebar ul li a i {
    margin-right: 10px;
    color: #00ffd5;
}
.sidebar ul li:hover {
    background: rgba(0,255,213,0.1);
    border-radius: 8px;
}

/* Main content */
.main-content {
    margin-left: 220px;
    padding: 40px;
    background: #fff;
    border-radius: 15px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.2);
}

/* Table */
.table-container {
    overflow-x: auto;
}
table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0 12px;
}
th {
    background-color: #00ffd5;
    color: #1c1c1c;
    font-weight: bold;
    padding: 12px;
    border-radius: 10px 10px 0 0;
    text-align: center;
}
td {
    background-color: #f8f9fa;
    color: #1c1c1c;
    padding: 12px;
    text-align: center;
    border-radius: 8px;
}
a.delete {
    color: #fff;
    background-color: #ff4d4d;
    padding: 6px 14px;
    border-radius: 8px;
    text-decoration: none;
    font-weight: bold;
    transition: all 0.3s ease;
}
a.delete:hover {
    background-color: darkred;
    transform: scale(1.05);
}

/* Header */
h2 {
    text-align: center;
    color: #00bfa5;
    margin-bottom: 20px;
    border-bottom: 2px solid rgba(0,191,165,0.3);
    padding-bottom: 5px;
}
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark fixed-top">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">CarePlus+ Admin</a>
    <div class="ms-auto d-flex align-items-center">
        <i class="bi bi-person-circle text-white me-2" style="font-size:1.5rem;"></i>
        <span class="text-white me-3"><%= adminName %></span>
        <form action="AdminLogout" method="post" style="display:inline;">
            <button type="submit" class="btn btn-logout"><i class="bi bi-box-arrow-right"></i> Logout</button>
        </form>
    </div>
  </div>
</nav>

<!-- Sidebar -->
<div class="sidebar">
    <h5>Admin Panel</h5>
    <ul>
        <li><a href="admin_dashboard.jsp"><i class="bi bi-house-fill"></i> Dashboard</a></li>
        <li><a href="AdminAppointments.jsp"><i class="bi bi-calendar-check-fill"></i> Appointments</a></li>
        <li><a href="ManageDoctors.jsp"><i class="bi bi-journal-medical"></i> Manage Doctors</a></li>
        <li><a href="viewQueries.jsp"><i class="bi bi-question-circle"></i> User Queries</a></li>
        <li><a href="Request.jsp"><i class="bi bi-clipboard-check"></i> Doctor Requests</a></li>
        <li><a href="MedicineRequest.jsp"><i class="bi bi-bag-plus"></i> Medicine Requests</a></li>
        <li><a href="LabRequest.jsp"><i class="bi bi-capsule"></i> Lab Tests</a></li>
        <li><a href="EmergencyRequest.jsp"><i class="bi bi-activity"></i> Emergency Requests</a></li>
        <li><a href="Settings.jsp"><i class="bi bi-gear-fill"></i> Settings</a></li>
    </ul>
</div><br>

<!-- Main Content -->
<div class="main-content">
    <h2>User Queries</h2>
    <div class="table-container">
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Message</th>
                <th>Created At</th>
                <th>Action</th>
            </tr>
            <%
                while(rs.next()) {
                    int id = rs.getInt("id");
                    String name = rs.getString("name");
                    String email = rs.getString("email");
                    String message = rs.getString("message");
                    Timestamp createdAt = rs.getTimestamp("created_at");
            %>
            <tr>
                <td><%= id %></td>
                <td><%= name %></td>
                <td><%= email %></td>
                <td><%= message %></td>
                <td><%= createdAt %></td>
                <td>
                    <a class="delete" href="DeleteQueryServlet?id=<%= id %>" 
                       onclick="return confirm('Are you sure you want to delete this query?')">
                       Delete
                    </a>
                </td>
            </tr>
            <% } %>
        </table>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        try { if(rs != null) rs.close(); if(stmt != null) stmt.close(); if(con != null) con.close(); } catch(Exception ex){}
    }
%>
