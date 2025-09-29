<%@ page import="javax.servlet.http.HttpSession" %>
<%
    // Get user session
    com.in.model.User user = (com.in.model.User) session.getAttribute("Session_user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String userName = user.getName();
    String userEmail = user.getEmail();
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Profile - CarePlus+</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<!-- Bootstrap Icons -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

<style>
  body {
      font-family: Arial, sans-serif;
      margin: 0;
      display: flex;
      flex-direction: column;
      min-height: 100vh;
      background: #f4f4f4;
      color: #fff;
  }

  /* Navbar */
  .navbar { background: #00695c; }
  .navbar-brand { color: #00ffd5 !important; font-weight:bold; }
  .btn-logout { background: #00ffd5; color: #1c1c1c; border-radius: 10px; font-weight:600; }
  .user-info { display:flex; align-items:center; }

  /* Layout */
  .content-wrapper { display: flex; flex: 1; }

  /* Sidebar */
  .sidebar {
      width: 220px;
      background-color: #1c1c1c;
      padding-top: 80px;
      border-right: 1px solid #00ffd5;
      min-height: 100vh;
      position: fixed;
  }
  .sidebar ul { list-style: none; padding: 0; margin: 0; }
  .sidebar ul li { padding: 15px 20px; border-bottom: 1px solid rgba(0,255,213,0.2); }
  .sidebar ul li a { color: #fff; text-decoration: none; display: block; }
  .sidebar ul li a i { margin-right: 10px; color: #00ffd5; }
  .sidebar ul li:hover { background: rgba(0,255,213,0.1); border-radius:8px; }

  /* Main content */
  .main-content {
      flex: 1;
      margin-left: 220px;
      padding: 40px;
      color: #1c1c1c;
  }
  .main-content h2 { color: #00695c; font-weight:bold; }
  .main-content p { font-size:1.1rem; }

  .profile-card {
      background: #fff;
      color: #1c1c1c;
      border-radius: 15px;
      padding: 30px;
      max-width: 500px;
      box-shadow: 0 10px 20px rgba(0,0,0,0.2);
      margin-top: 20px;
  }
  .profile-card h3 { color: #00695c; font-weight:bold; margin-bottom:20px; }

  /* Footer */
  footer {
      background: #004d40;
      color: white;
      padding: 30px 20px;
      text-align: center;
      margin-top: auto;
      border-radius: 20px 20px 0 0;
  }
  footer a { color: #00ffd5; text-decoration: none; margin:0 5px; }
  footer a:hover { text-decoration: underline; }
  
  /* Navbar */
.navbar { 
    /* background: #00695c; */  /* old green */
    background-color: #1c1c1c;  /* same as sidebar */
}
.navbar-brand { color: #00ffd5 !important; font-weight:bold; }
.btn-logout { background: #00ffd5; color: #1c1c1c; border-radius: 10px; font-weight:600; }
.user-info { display:flex; align-items:center; }


footer {
    background-color: #1c1c1c; /* same as sidebar & navbar */
    color: white;
    padding: 30px 20px;
    text-align: center;
    margin-top: auto;
    border-radius: 20px 20px 0 0;
}
footer a { 
    color: #00ffd5; 
    text-decoration: none; 
    margin: 0 5px; 
}
footer a:hover { 
    text-decoration: underline; 
}

</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark fixed-top" style="background-color: #1c1c1c;">
  <div class="container-fluid">
    <a class="navbar-brand" href="#" style="color:#00ffd5; font-weight:bold;">CarePlus+</a>
    <div class="ms-auto user-info">
        <i class="bi bi-person-circle" style="color:#00ffd5;"></i> 
        <span class="text-white me-3"><%= userName %></span>
        <form action="./logout" method="post" style="display:inline;">
            <button type="submit" class="btn btn-logout">
                <i class="bi bi-box-arrow-right"></i> Logout
            </button>
        </form>
    </div>
  </div>
</nav>
<br>


<!-- Content Wrapper -->
<div class="content-wrapper">
<!-- Sidebar -->
<div class="sidebar">
    <h5 style="color:#00ffd5; text-align:center; padding: 15px 0; border-bottom:1px solid rgba(0,255,213,0.2);">User Pannel</h5>
    <ul>
        <li><a href="Profile.jsp"><i class="bi bi-person-circle"></i> Profile</a></li>
        <li><a href="UploadPrecription.jsp"><i class="bi bi-file-earmark-medical-fill"></i> Upload Prescription</a></li>
        <li><a href="viewPrescriptions.jsp"><i class="bi bi-journal-medical"></i> My Prescription</a></li>
        <li><a href="ViewDoctors.jsp"><i class="bi bi-journal-medical"></i> View Doctors</a></li>
        <li><a href="bookAppointment.jsp"><i class="bi bi-calendar-check-fill"></i> Book Doctor Appointment</a></li>
        <li><a href="myAppointments.jsp"><i class="bi bi-journal-check"></i> My Appointment</a></li>
        <li><a href="MedicineRequest.jsp"><i class="bi bi-bandaid-fill"></i> Emergency Request</a></li>
        <li><a href="LabRequest.jsp"><i class="bi bi-capsule-pill"></i> Order Medicine</a></li>
        <li><a href="EmergencyRequest.jsp"><i class="bi bi-activity"></i> Lab Test</a></li>
        <li><a href="Settings.jsp"><i class="bi bi-gear-fill"></i> Settings</a></li>
    </ul>
</div>



    <!-- Main Content -->
    <div class="main-content">
        <h2>Welcome, <i class="bi bi-person-circle"></i> <%= userName %></h2>
        <p>Here are your profile details:</p>

        <div class="profile-card">
            <h3>Profile Information</h3>
            <p><strong>Name:</strong> <%= userName %></p>
            <p><strong>Email:</strong> <%= userEmail %></p>
            <!-- Add more fields if needed -->
        </div>
    </div>
</div>

<!-- Footer -->
<footer style="background-color: #1c1c1c; color: #fff; padding: 30px 20px; text-align: center; border-radius: 20px 20px 0 0;">
    <p>© 2025 CarePlus+. All Rights Reserved.</p>
    <p>
      <a href="#" style="color:#00ffd5; text-decoration:none; margin:0 5px;">Facebook</a> | 
      <a href="#" style="color:#00ffd5; text-decoration:none; margin:0 5px;">Instagram</a> | 
      <a href="#" style="color:#00ffd5; text-decoration:none; margin:0 5px;">Twitter</a> | 
      <a href="#" style="color:#00ffd5; text-decoration:none; margin:0 5px;">LinkedIn</a>
    </p>
</footer>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
