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
        rs = stmt.executeQuery("SELECT * FROM appointments WHERE status='Pending'");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Panel - Pending Appointments</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<style>
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f4f4f4;
}

/* Navbar */
.navbar {
    background: #1c1c1c;
}
.navbar-brand {
    color: #00ffd5 !important;
    font-weight: bold;
}
.nav-link {
    color: #fff !important;
    font-weight: 500;
    margin-right: 15px;
}
.nav-link:hover {
    color: #00ffd5 !important;
}
.btn-logout {
    background: linear-gradient(90deg, #00ffd5, #00695c);
    color: #1c1c1c;
    border: none;
    border-radius: 25px;
    padding: 6px 18px;
    font-weight: 600;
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
    padding: 12px 18px;
    border-bottom: 1px solid rgba(0,255,213,0.2);
}
.sidebar ul li a {
    color: #fff;
    text-decoration: none;
    font-weight: 500;
}
.sidebar ul li a i {
    margin-right: 8px;
    color: #00ffd5;
}
.sidebar ul li:hover {
    background: rgba(0,255,213,0.1);
    border-radius: 6px;
}

/* Main content */
.main-content {
    margin-left: 220px;
    padding: 30px;
    background: #fff;
    border-radius: 12px;
    margin-top: 70px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.2);
}
h2 {
    text-align: center;
    color: #00bfa5;
    margin-bottom: 20px;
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
    padding: 12px;
    border-radius: 10px 10px 0 0;
    text-align: center;
}
td {
    background: #f8f9fa;
    padding: 12px;
    text-align: center;
    border-radius: 8px;
}
input[type=submit] {
    background: #00bfa5;
    color: white;
    border: none;
    padding: 6px 14px;
    border-radius: 6px;
    cursor: pointer;
    font-weight: bold;
    margin: 3px;
}
input[type=submit]:hover {
    background: #00796b;
}

/* Cancel button red */
.cancel-btn {
    background: #e53935 !important;
}
.cancel-btn:hover {
    background: #b71c1c !important;
}
/* Footer */
.footer {
    background: #1c1c1c;
    color: #fff;
    padding: 15px 0;
    position: relative;
    bottom: 0;
    width: 100%;
    border-top: 2px solid #00ffd5;
}
.footer p {
    margin: 4px 0;
    font-size: 14px;
}
.footer i {
    color: #00ffd5;
    margin-right: 6px;
}
/* Footer */
footer { background:#1c1c1c; color:white; padding:30px 20px; text-align:center; border-radius:20px 20px 0 0; }
footer a { color:#00ffd5; text-decoration:none; margin:0 5px; }
footer a:hover { text-decoration:underline; }
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark fixed-top">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">CarePlus+ Admin</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
        <ul class="navbar-nav me-auto">
            <li class="nav-item"><a class="nav-link" href="admin_dashboard.jsp"><i class="bi bi-house-fill"></i> Dashboard</a></li>
            <li class="nav-item"><a class="nav-link" href="AdminAppointments.jsp"><i class="bi bi-calendar-check-fill"></i> Appointments</a></li>
            <li class="nav-item"><a class="nav-link" href="ManageDoctors.jsp"><i class="bi bi-journal-medical"></i> Doctors</a></li>
            <li class="nav-item"><a class="nav-link" href="MedicineRequest.jsp"><i class="bi bi-bag-plus"></i> Medicine</a></li>
            <li class="nav-item"><a class="nav-link" href="LabRequest.jsp"><i class="bi bi-capsule"></i> Labs</a></li>
            <li class="nav-item"><a class="nav-link" href="EmergencyRequest.jsp"><i class="bi bi-activity"></i> Emergency</a></li>
        </ul>
        <div class="d-flex align-items-center">
            <i class="bi bi-person-circle text-white me-2" style="font-size:1.5rem;"></i>
            <span class="text-white me-3"><%= adminName %></span>
            <form action="AdminLogout" method="post" style="display:inline;">
                <button type="submit" class="btn btn-logout"><i class="bi bi-box-arrow-right"></i> Logout</button>
            </form>
        </div>
    </div>
  </div>
</nav>

<!-- Sidebar -->
<div class="sidebar">
    <h5>Admin Panel</h5>
    <ul>
        <li><a href="admin_dashboard.jsp"><i class="bi bi-house-fill"></i> Dashboard</a></li>
        <li><a href="AdminAppointments.jsp"><i class="bi bi-calendar-check-fill"></i> Appointments</a></li>
        <li><a href="viewQueries.jsp"><i class="bi bi-question-circle"></i> User Queries</a></li>
        <li><a href="MedicineRequest.jsp"><i class="bi bi-bag-plus"></i> Medicine Requests</a></li>
        <li><a href="LabRequest.jsp"><i class="bi bi-capsule"></i> Lab Tests</a></li>
        <li><a href="EmergencyRequest.jsp"><i class="bi bi-activity"></i> Emergency Requests</a></li>
        <li><a href="Settings.jsp"><i class="bi bi-gear-fill"></i> Settings</a></li>
    </ul>
</div>

<!-- Main Content -->
<div class="main-content">
  <h2><i class="bi bi-calendar-event"></i> Pending Appointments</h2>

    <div class="table-container">
        <table>
            <tr>
                <th>ID</th>
                <th>User Email</th>
                <th>Doctor ID</th>
                <th>Appointment Date</th>
                <th>Action</th>
            </tr>
            <%
                while(rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("user_email") %></td>
                <td><%= rs.getInt("doctor_id") %></td>
                <td><%= rs.getDate("appointment_date") %></td>
                <td>
                    <form action="UpdateAppointmentServlet" method="post" style="display:inline;">
                        <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                        <input type="hidden" name="action" value="Approved">
                        <input type="submit" value="Approve">
                    </form>
                    <form action="UpdateAppointmentServlet" method="post" style="display:inline;">
                        <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                        <input type="hidden" name="action" value="Cancelled">
                        <input type="submit" value="Cancel" class="cancel-btn">
                    </form>
                </td>
            </tr>
            <% } %>
        </table>
    </div>
</div><br><br><br><br><br><br><br><br><br><br><br>
        <!-- Footer -->
<footer class="footer mt-5">
  <div class="container text-center">
    <p>&copy; 2025 CarePlus+. All Rights Reserved.</p>
    <p>
      <i class="bi bi-envelope-fill"></i> support@careplus.com | 
      <i class="bi bi-telephone-fill"></i> +91 98765 43210
    </p>
  </div>
</footer>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        if(rs!=null) rs.close();
        if(stmt!=null) stmt.close();
        if(con!=null) con.close();
    }
%>
