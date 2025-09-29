<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="com.in.model.User" %>
<%
    User user = (User) session.getAttribute("Session_user");
    if (user == null) {
        response.sendRedirect("Profile.jsp");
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
<title>Book Appointment - CarePlus+</title>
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

/* Modern Doctor Card */
.doctor-card {
    border-radius:15px;
    background:white;
    box-shadow:0 4px 20px rgba(0,0,0,0.1);
    transition:transform .2s, box-shadow .2s;
    padding:20px;
}
.doctor-card:hover { transform:translateY(-5px); box-shadow:0 8px 30px rgba(0,0,0,0.2); }

.doctor-img {
    width:100%; height:180px; border-radius:12px; object-fit:cover;
    margin-bottom:15px;
}

.doctor-info h5 { margin-bottom:5px; }
.doctor-info p { margin-bottom:3px; }

.btn-book {
    background:#00bfa5; color:white; border-radius:10px; border:none;
    transition:background .2s;
}
.btn-book:hover { background:#009e88; }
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
  <h2 class="mb-4">Book Doctor Appointment</h2>


<%
    // Hardcoded map for doctor images
    Map<String, String> doctorImages = new HashMap<String, String>();
        doctorImages.put("Dr. Rajesh Kumar", "https://media.istockphoto.com/id/1346124900/photo/confident-successful-mature-doctor-at-hospital.jpg?s=612x612&w=0&k=20&c=S93n5iTDVG3_kJ9euNNUKVl9pgXTOdVQcI_oDGG-QlE=");
        doctorImages.put("Dr. Amit Verma", "https://t4.ftcdn.net/jpg/01/36/18/77/360_F_136187711_qeBMOwkPdTg1dCN8e5TR1AmduXDz60Xn.jpg");
        doctorImages.put("Dr. Rakesh Yadav", "https://www.shutterstock.com/image-photo/healthcare-medical-staff-concept-portrait-600nw-2281024823.jpg");
         doctorImages.put("Dr. Sneha Reddy", "https://t4.ftcdn.net/jpg/03/20/74/45/360_F_320744517_TaGkT7aRlqqWdfGUuzRKDABtFEoN5CiO.jpg");
         doctorImages.put("Dr. Vikram Patil", "https://thumbs.dreamstime.com/b/young-male-doctor-close-up-happy-looking-camera-56751540.jpg");
        
         doctorImages.put("Dr. Mohit Verma", "https://media.istockphoto.com/id/523086961/photo/portrait-of-a-smiling-handsome-male-doctor.jpg?s=612x612&w=0&k=20&c=cB3cnru-8TC6iri2J1JDgGiF6e-L50jKghYdckIQqlQ=");
         doctorImages.put("Dr. Pallavi Nair", "https://t3.ftcdn.net/jpg/06/64/62/08/360_F_664620894_KN7WA859syQPK6rwNWBSky1iLwYhb3Gt.jpg");
          doctorImages.put("Dr. Sunita Gupta", "https://t4.ftcdn.net/jpg/06/47/16/29/360_F_647162966_SFu8GP6awkeW0OnFnAxPjiGXSoeme4ht.jpg");
          doctorImages.put("Dr. Sanya Rao","https://images.unsplash.com/photo-1659353888906-adb3e0041693?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8ZmVtYWxlJTIwZG9jdG9yfGVufDB8fDB8fHww");
          doctorImages.put("Dr. Harsh Chawla", "https://media.istockphoto.com/id/1161336374/photo/portrait-of-confident-young-medical-doctor-on-blue-background.jpg?s=612x612&w=0&k=20&c=zaa4MFrk76JzFKvn5AcYpsD8S0ePYYX_5wtuugCD3ig=");
         doctorImages.put("Dr. Karan Kapoor", "https://static.vecteezy.com/system/resources/thumbnails/050/817/819/small_2x/happy-smiling-male-doctor-with-hand-present-something-empty-space-standing-isolate-on-transparent-background-png.png");
        doctorImages.put("Dr. Neha Gupta", "https://freerangestock.com/sample/147805/portrait-of-happy-female-doctor-smiling-in-hospital.jpg");
        doctorImages.put("Dr. Priya Sharma", "https://media.istockphoto.com/id/1189304032/photo/doctor-holding-digital-tablet-at-meeting-room.jpg?s=612x612&w=0&k=20&c=RtQn8w_vhzGYbflSa1B5ea9Ji70O8wHpSgGBSh0anUg=");
        doctorImages.put("Dr. Kunal Desai", "https://static.vecteezy.com/system/resources/previews/028/287/384/non_2x/a-mature-indian-male-doctor-on-a-white-background-ai-generated-photo.jpg");
         
%>

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus","root","Samim");
    PreparedStatement ps = con.prepareStatement("SELECT * FROM doctors ORDER BY specialization, name");
    ResultSet rs = ps.executeQuery();

    String currentSpec = "";
    boolean hasData = false;

    while(rs.next()) {
        hasData = true;
        String spec = rs.getString("specialization");

        if(!spec.equals(currentSpec)) {
            if(!currentSpec.equals("")) { %></div><% } // close previous row
%>
            <h3 class="section-header"><%= spec %> Doctors</h3>
            <div class="row g-4">
<%
            currentSpec = spec;
        }

        String docName = rs.getString("name");
        String imgLink = doctorImages.getOrDefault(docName, "https://via.placeholder.com/300x180.png?text=Doctor+Image");
%>
        <div class="col-md-4">
            <div class="doctor-card">
                <img src="<%= imgLink %>" alt="Doctor Image" class="doctor-img">
                <div class="doctor-info">
                    <h5><%= docName %></h5>
                    <p class="text-muted"><%= spec %></p>
                    <p><i class="bi bi-envelope-fill"></i> <%= rs.getString("email") %></p>
                    <p><i class="bi bi-telephone-fill"></i> <%= rs.getString("phone") %></p>
                </div>
                <form action="./BookAppointmentServlet" method="post">
                    <input type="hidden" name="doctorId" value="<%= rs.getInt("id") %>">
                    <input type="hidden" name="userEmail" value="<%= userEmail %>">
                    <input type="hidden" name="userName" value="<%= userName %>">
                    <div class="d-flex">
                        <input type="date" name="appointmentDate" class="form-control me-2" required>
                        <button type="submit" class="btn btn-book">Book</button>
                    </div>
                </form>
            </div>
        </div>
<%
    }
    if(hasData) { %></div><% } // close last row

    if(!hasData) { %>
        <p class="text-center text-muted">No doctors available.</p>
<%
    }

    rs.close(); ps.close(); con.close();
} catch(Exception e) {
%>
    <p class="text-center text-danger">Error: <%= e.getMessage() %></p>
<%
}
%>

</div>

<footer class="text-center py-3 mt-4">
  © 2025 CarePlus+. All Rights Reserved.
</footer>

</body>
</html>
