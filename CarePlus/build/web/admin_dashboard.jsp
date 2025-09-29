<%@ page import="javax.servlet.http.*, java.sql.*" %>
<%
    // Ensure session exists
//    HttpSession session = request.getSession(false);
    if(session == null || session.getAttribute("adminName") == null){
        response.sendRedirect("AdminLogin.jsp");
        return;
    }

    String adminName = (String) session.getAttribute("adminName");
    String adminEmail = (String) session.getAttribute("adminEmail");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard - CarePlus+</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

<style>
body {
    font-family: Arial, sans-serif;
    margin: 0;
    background: #f4f4f4;
}

/* Navbar */
.navbar { background: #1c1c1c; color: #fff; }
.navbar-brand { color: #00ffd5 !important; font-weight: bold; }
.btn-logout {
    background: linear-gradient(90deg, #00ffd5, #00695c);
    color: #1c1c1c; border: none; border-radius: 25px; padding: 8px 20px;
    font-weight: 600; transition: all 0.3s ease;
}
.btn-logout:hover { transform: scale(1.05); color: #fff; }

/* Sidebar */
.sidebar {
    width: 220px; background: #1c1c1c; position: fixed; top: 0; bottom: 0;
    padding-top: 80px; overflow-y: auto;
}
.sidebar h5 { text-align:center; padding:15px; color:#00ffd5; border-bottom:1px solid rgba(0,255,213,0.2); }
.sidebar ul { list-style:none; padding:0; }
.sidebar ul li { padding:15px 20px; border-bottom:1px solid rgba(0,255,213,0.2); }
.sidebar ul li a { color:#fff; text-decoration:none; display:block; font-weight:500; }
.sidebar ul li a i { margin-right:10px; color:#00ffd5; }
.sidebar ul li:hover { background: rgba(0,255,213,0.1); border-radius:8px; }

/* Main Content */
.main-content { margin-left:220px; padding:40px; }
.main-content h2 { color:#00ffd5; font-weight:bold; margin-bottom:20px; }
.main-content p { font-size:1.1rem; margin-bottom:30px; }

/* Dashboard cards */
.dashboard-cards { display:grid; grid-template-columns:repeat(auto-fill,minmax(220px,1fr)); gap:20px; margin-top:30px; }
.card { border-radius:15px; padding:25px; text-align:center; background:#fff; color:#1c1c1c; box-shadow:0 10px 20px rgba(0,0,0,0.1); transition:all 0.3s ease; }
.card i { font-size:2.5rem; margin-bottom:15px; color:#00ffd5; }
.card:hover { transform:translateY(-5px); box-shadow:0 15px 25px rgba(0,0,0,0.2); }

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
        <li><a href="admin_appointments.jsp"><i class="bi bi-calendar-check-fill"></i> Appointments</a></li>
        <li><a href="ManageDoctors.jsp"><i class="bi bi-journal-medical"></i> Manage Doctors</a></li>
        <li><a href="viewQueries.jsp"><i class="bi bi-question-circle"></i> User Queries</a></li>
      
        <li><a href="MedicineRequest.jsp"><i class="bi bi-bag-plus"></i> Medicine Requests</a></li>
        <li><a href="LabRequest.jsp"><i class="bi bi-capsule"></i> Lab Tests</a></li>
        <li><a href="EmergencyRequest.jsp"><i class="bi bi-activity"></i> Emergency Requests</a></li>
        <li><a href="Settings.jsp"><i class="bi bi-gear-fill"></i> Settings</a></li>
    </ul>
</div><br>

<!-- Main Content -->
<div class="main-content">
    <h2>Welcome, <%= adminName %>!</h2>
    <p>This is your admin dashboard. Use the sidebar to navigate through the panel.</p>

    <!-- Dashboard Cards -->
    <div class="dashboard-cards">
        <div class="card">
            <i class="bi bi-people-fill"></i>
            <h5>Manage Users</h5>
            <p>View and manage all registered users.</p>
        </div>
        <div class="card">
            <i class="bi bi-calendar-check-fill"></i>
            <h5>Appointments</h5>
            <p>Check and manage doctor appointments.</p>
        </div>
        <div class="card">
            <i class="bi bi-journal-medical"></i>
            <h5>Doctors</h5>
            <p>Manage doctor profiles and schedules.</p>
        </div>
        <div class="card">
            <i class="bi bi-bar-chart-line-fill"></i>
            <h5>Analytics</h5>
            <p>View platform statistics and reports.</p>
        </div>
    </div>
</div><br><br><br><br>

<!-- Footer -->
<footer>
    <p>© 2025 CarePlus+. All Rights Reserved.</p>
    <p>
        <a href="#">Facebook</a> | 
        <a href="#">Instagram</a> | 
        <a href="#">Twitter</a> | 
        <a href="#">LinkedIn</a>
    </p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
