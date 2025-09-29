<%@ page import="java.sql.*" %>
<%@ page import="com.in.model.User" %>
<%
    User user = (User) session.getAttribute("Session_user");
    if(user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String userEmail = user.getEmail();
    String userName = user.getName();
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Appointments - CarePlus+</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<style>
body { font-family: Arial, sans-serif; background:#f5f5f5; }
.navbar, footer { background:#1c1c1c; color:#fff; }
.navbar-brand { color:#00ffd5 !important; font-weight:bold; }
.btn-logout { background:#00ffd5; color:#1c1c1c; border:none; border-radius:10px; font-weight:600; }

.sidebar { width:220px; background:#1c1c1c; position:fixed; top:0; bottom:0; padding-top:80px; }
.sidebar ul { list-style:none; padding:0; }
.sidebar ul li { padding:15px 20px; border-bottom:1px solid rgba(0,255,213,0.2); }
.sidebar ul li a { color:#fff; text-decoration:none; display:block; }
.sidebar ul li:hover { background:rgba(0,255,213,0.1); border-radius:8px; }

.main-content { margin-left:220px; padding:40px; }

.section-header { color:#00bfa5; font-weight:bold; border-left:5px solid #00ffd5; padding-left:10px; margin:40px 0 20px 0; }

/* Appointment Table */
.table th, .table td { vertical-align: middle; }
.btn-status { width: 140px; }

/* Bottom Navbar */
.bottom-nav { 
    position: fixed; bottom: 0; left: 220px; right: 0; 
    background:#1c1c1c; color:#fff; 
    display:flex; justify-content:center; padding:10px 0; 
}
.bottom-nav a { color:#00ffd5; margin:0 20px; text-decoration:none; font-weight:bold; }
.bottom-nav a:hover { color:#00bfa5; }
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark fixed-top">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">CarePlus+</a>
    <div class="ms-auto user-info">
      <i class="bi bi-person-circle"></i>&nbsp;<span><%= userName %></span>
      <form action="./logout" method="post" style="display:inline;">
        <button type="submit" class="btn btn-logout"><i class="bi bi-box-arrow-right"></i> Logout</button>
      </form>
    </div>
  </div>
</nav>

<!-- Sidebar -->
<div class="sidebar">
  <h5 style="text-align:center; padding:15px; color:#00ffd5;">Our Services</h5>
  <ul>
    <li><a href="Profile.jsp"><i class="bi bi-person-circle"></i> Profile</a></li>
    <li><a href="ViewDoctors.jsp"><i class="bi bi-journal-medical"></i> View Doctors</a></li>
    <li><a href="BookAppointment.jsp"><i class="bi bi-calendar-check-fill"></i> Book Appointment</a></li>
    <li><a href="myAppointments.jsp"><i class="bi bi-journal-check"></i> My Appointments</a></li>
  </ul>
</div><br>

<!-- Main Content -->
<div class="main-content">
    <h2>My Appointments</h2>
    <table class="table table-bordered mt-3">
        <tr>
            <th>Doctor Name</th>
            <th>Specialization</th>
            <th>Date</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus","root","Samim");
                PreparedStatement ps = con.prepareStatement(
                    "SELECT a.id, d.name as doctor_name, d.specialization, a.appointment_date, a.status " +
                    "FROM appointments a JOIN doctors d ON a.doctor_id=d.id " +
                    "WHERE a.user_email=? ORDER BY a.appointment_date DESC"
                );
                ps.setString(1, userEmail);
                ResultSet rs = ps.executeQuery();
                while(rs.next()) {
        %>
        <tr>
            <td><%= rs.getString("doctor_name") %></td>
            <td><%= rs.getString("specialization") %></td>
            <td><%= rs.getDate("appointment_date") %></td>
            <td>
                <%
                    String status = rs.getString("status");
                    if("Pending".equals(status)) {
                %>
                    <button class="btn btn-warning btn-status" disabled>Request Pending</button>
                <%
                    } else if("Approved".equals(status)) {
                %>
                    <button class="btn btn-success btn-status" disabled>Approved</button>
                <%
                    } else if("Cancelled".equals(status)) {
                %>
                    <button class="btn btn-danger btn-status" disabled>Cancelled</button>
                <%
                    }
                %>
            </td>
            <td>
                <%
                    if("Pending".equals(status)) {
                %>
                <a href="DeleteAppointmentServlet?id=<%= rs.getInt("id") %>" class="btn btn-danger" onclick="return confirm('Are you sure to delete?')">Delete</a>
                <%
                    } else {
                %>
                <button class="btn btn-secondary" disabled>Delete</button>
                <%
                    }
                %>
            </td>
        </tr>
        <%
                }
                rs.close(); ps.close(); con.close();
            } catch(Exception e) {
                out.println("Error: "+e.getMessage());
            }
        %>
    </table>
</div><br><br><br><br><br><br><br><br><br><br><br><br><br><br>


<!-- Footer -->
<footer class="text-center py-3 mt-4" style="background:#1c1c1c; color:#fff; position:fixed; bottom:0; width:100%;">
  <div>
    <span>© 2025 CarePlus+. All Rights Reserved.</span>
  </div>
</footer>

</body>
</html>
