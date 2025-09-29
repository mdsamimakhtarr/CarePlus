<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="java.util.*" %>
<%
    // Session check
    com.in.model.User user = (com.in.model.User) session.getAttribute("Session_user");
    if(user == null){
        response.sendRedirect("login.jsp");
        return;
    }
    String userName = user.getName();

    // Doctor images mapping
    HashMap doctorImages = new HashMap();
    doctorImages.put("Dr. Ananya Mehta", "https://media.istockphoto.com/photos/portrait-of-a-doctor-smiling-picture-id488117766?k=6&m=488117766&s=612x612&w=0&h=VPPSKNtLjX5_0Okl2hbW7T0ZJwfkaE4GBP5-gXRG4Tw=");
    doctorImages.put("Dr. Karan Kapoor", "https://cdn.pixabay.com/photo/2023/12/21/06/23/doctor-8461303_1280.jpg");
    doctorImages.put("Dr. Sneha Reddy", "https://static.vecteezy.com/system/resources/previews/035/681/291/non_2x/ai-generated-female-doctor-isolated-on-transparent-background-free-png.png");
    doctorImages.put("Dr. Mohit Verma", "https://cdn.pixabay.com/photo/2024/02/07/15/09/doctor-8559288_1280.png");
    doctorImages.put("Dr. Ritu Jain", "https://purepng.com/public/uploads/large/purepng.com-doctordoctorsdoctors-and-nursesclinicianmedical-practitionernotepadfemale-14215268571744ntgi.png");
    doctorImages.put("Dr. Aditya Singh", "https://thumbs.dreamstime.com/b/medical-doctor-office-portrait-cheerful-56746093.jpg");
    doctorImages.put("Dr. Priyanka Sharma", "https://i.pinimg.com/736x/c5/a3/90/c5a3904b38eb241dd03dd30889599dc4.jpg");
    doctorImages.put("Dr. Rajiv Bansal", "https://toppng.com/uploads/preview/doctor-png-115539657696wynrkvdhh.png");
    doctorImages.put("Dr. Neha Gupta", "https://tse2.mm.bing.net/th/id/OIP.TBKLgiWgQe7WVbmVpATq7wHaEo?pid=Api&P=0&h=180");
    doctorImages.put("Dr. Vikram Patil", "https://static.vecteezy.com/system/resources/previews/035/997/616/non_2x/ai-generated-young-handsome-doctor-with-stethoscope-isolated-free-photo.jpg");
    doctorImages.put("Dr. Sanya Rao", "https://png.pngtree.com/png-vector/20240528/ourlarge/pngtree-indian-doctor-woman-smiling-at-camera-png-image_12531120.png");
    doctorImages.put("Dr. Kunal Desai", "http://thumbs.dreamstime.com/z/senior-doctor-laughing-to-camera-16276713.jpg");
    doctorImages.put("Dr. Mehul Shah", "https://static.vecteezy.com/system/resources/previews/024/499/859/non_2x/doctor-image-with-transparent-background-free-ai-generative-free-png.png");
    doctorImages.put("Dr. Anjali Verma", "https://tse1.mm.bing.net/th?id=OIF.GjPGg4Cd8ZdQjWh2gbjI%2fw&pid=Api&P=0&h=180");
    doctorImages.put("Dr. Tanvi Kulkarni", "https://purepng.com/public/uploads/large/purepng.com-doctordoctorsdoctors-and-nursesclinicianmedical-practitionernotepadfemale-14215268571744ntgi.png");
    doctorImages.put("Dr. Harsh Chawla", "https://northislandurology.ca/wp-content/uploads/2020/03/Procedures_BladderCancerScreening-1024x682.jpg");
    doctorImages.put("Dr. Rajesh Kumar", "https://tse2.mm.bing.net/th/id/OIP.JnHkeXlWVgO-oRVj3O4cLAHaHa?pid=Api&P=0&h=180");
    doctorImages.put("Dr. Priya Sharma", "https://img.freepik.com/premium-photo/indian-female-doctor-indian-nurse_714173-202.jpg");
    doctorImages.put("Dr. Amit Verma", "https://img.freepik.com/premium-photo/doctor-real-photo-people-different-age-costume-gender-studio-photo-realistic-photo_1021165-1513.jpg");
    doctorImages.put("Dr. Rakesh Yadav", "https://i.pinimg.com/736x/f4/c9/ef/f4c9ef33d04a22050038e9e53eeb7d85.jpg");
    doctorImages.put("Dr. Sunita Gupta", "https://t4.ftcdn.net/jpg/03/20/74/45/360_F_320744517_TaGkT7aRlqqWdfGUuzRKDABtFEoN5CiO.jpg");
    doctorImages.put("Dr. Pallavi Nair", "https://media.istockphoto.com/id/1346711310/photo/portrait-of-smiling-female-doctor-wearing-uniform-standing.jpg?s=612x612&w=0&k=20&c=nPsBL7HwQ7y14HP6J7lcCyKl51X5pPSPGnweXHFzT9o=");
    doctorImages.put("Dr. Ravi Singh", "https://img.freepik.com/free-photo/portrait-male-doctor_23-2148480369.jpg?semt=ais_hybrid&w=740&q=80");
    doctorImages.put("Dr. Manish Agarwal", "https://cdn.pixabay.com/photo/2024/09/03/15/21/ai-generated-9019520_1280.png");
    doctorImages.put("Dr. Meera Joshi", "https://t4.ftcdn.net/jpg/04/72/16/47/360_F_472164755_Her4lvdu74u85ezegfzPEZqm09wMkkv9.jpg");
    doctorImages.put("Dr. Shweta Kapoor", "https://t3.ftcdn.net/jpg/01/14/89/28/360_F_114892812_Va0KWhvmSUOoYNEoHCAOJ8uYXzBiD8vY.jpg");
    doctorImages.put("Dr. Anil Khanna", "https://t3.ftcdn.net/jpg/02/95/51/80/360_F_295518052_aO5d9CqRhPnjlNDTRDjKLZHNftqfsxzI.jpg");
    
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>View Doctors - CarePlus+</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

<style>
body { font-family: Arial,sans-serif; background:#f4f4f4; margin:0; display:flex; flex-direction:column; min-height:100vh; color:#1c1c1c; }
.navbar { background:#1c1c1c; }
.navbar-brand { color:#00ffd5 !important; font-weight:bold; }
.btn-logout { background:#00ffd5; color:#1c1c1c; border-radius:10px; font-weight:600; }
.user-info { display:flex; align-items:center; }

.content-wrapper { display:flex; flex:1; }
.sidebar { width:220px; background-color:#1c1c1c; padding-top:80px; border-right:1px solid #00ffd5; min-height:100vh; position:fixed; }
.sidebar ul { list-style:none; padding:0; margin:0; }
.sidebar ul li { padding:15px 20px; border-bottom:1px solid rgba(0,255,213,0.2); }
.sidebar ul li a { color:#fff; text-decoration:none; display:block; }
.sidebar ul li a i { margin-right:10px; color:#00ffd5; }
.sidebar ul li:hover { background: rgba(0,255,213,0.1); border-radius:8px; }

.main-content { flex:1; margin-left:220px; padding:40px; }
.main-content h2 { color:#00bfa5; font-weight:bold; margin-bottom:20px; }

.doctor-category { margin-top:30px; }
.doctor-category h4 { color:#00bfa5; margin-bottom:15px; border-bottom:1px solid #00bfa5; padding-bottom:5px; }

.doctor-card { background:#fff; color:#1c1c1c; border-radius:10px; padding:15px; margin:10px; border:1px solid #00bfa5; box-shadow:0 4px 8px rgba(0,0,0,0.2); display:flex; flex-direction:column; align-items:center; text-align:center; transition:0.3s; }
.doctor-card:hover { transform:scale(1.03); box-shadow:0 6px 12px rgba(0,0,0,0.4); }
.doctor-card img { width:120px; height:120px; border-radius:50%; object-fit:cover; margin-bottom:10px; }
.doctor-card h5 { color:#00bfa5; margin-bottom:5px; }
.doctor-card p { margin:2px 0; font-size:14px; color:#333; }

footer { background:#1c1c1c; color:#fff; padding:30px 20px; text-align:center; border-radius:20px 20px 0 0; }
footer a { color:#00ffd5; text-decoration:none; margin:0 5px; }
footer a:hover { text-decoration:underline; }
.btn-neon-logout {
    background: #00ffd5;
    color: #1c1c1c;
    border: none;
    padding: 8px 18px;
    font-weight: 600;
    font-size: 14px;
    border-radius: 12px;
/*    box-shadow: 0 0 8px #00ffd5, 0 0 15px #00ffd5, 0 0 20px #00ffd5;*/
    transition: all 0.3s ease-in-out;
}

.btn-neon-logout:hover {
    background: #00ffc0;
    box-shadow: 0 0 12px #00ffd5, 0 0 20px #00ffd5, 0 0 25px #00ffd5;
    transform: translateY(-2px);
    color: #000;
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark fixed-top">
<div class="container-fluid">
<a class="navbar-brand" href="#">CarePlus+</a>
<div class="ms-auto user-info">
    <i class="bi bi-person-circle" style="color:#00ffd5; font-size:1.5rem;"></i><%= "&nbsp;w" %>
    <span class="text-white me-3"><%= userName %></span>
<form action="./logout" method="post">
    <button type="submit" 
            class="btn btn-neon-logout">
        <i class="bi bi-box-arrow-right"></i> Logout
    </button>
</form>

    </form>
</div>
</div>
</nav>

<div class="content-wrapper">
<!-- Sidebar -->
<div class="sidebar">
<h5 style="color:#00ffd5; text-align:center; padding:15px 0; border-bottom:1px solid rgba(0,255,213,0.2);">Our Services</h5>
<ul>
<li><a href="Profile.jsp"><i class="bi bi-person-circle"></i> Profile</a></li>
<li><a href="ViewDoctors.jsp"><i class="bi bi-journal-medical"></i> View Doctors</a></li>
<li><a href="bookAppointment.jsp"><i class="bi bi-calendar-check-fill"></i> Book Doctor Appointment</a></li>
<li><a href="myAppointment.jsp"><i class="bi bi-journal-check"></i> My Appointment</a></li>
<li><a href="MedicineRequest.jsp"><i class="bi bi-bandaid-fill"></i> Emergency Request</a></li>
<li><a href="LabRequest.jsp"><i class="bi bi-capsule-pill"></i> Order Medicine</a></li>
<li><a href="EmergencyRequest.jsp"><i class="bi bi-activity"></i> Lab Test</a></li>
<li><a href="Settings.jsp"><i class="bi bi-gear-fill"></i> Settings</a></li>
</ul>
</div>

<!-- Main Content -->
<div class="main-content">
<br><br>
<h2>Our Doctors</h2>

<%
    Connection con = null;
    Statement st = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/careplus","root","Samim");
        st = con.createStatement();

        // Get distinct specializations
        ResultSet specRs = st.executeQuery("SELECT DISTINCT specialization FROM doctors");
        while(specRs.next()) {
            String specialization = specRs.getString("specialization");
%>
<div class="doctor-category">
<h4><%= specialization %></h4>
<div class="row">
<%
            PreparedStatement ps = con.prepareStatement("SELECT name,email,phone FROM doctors WHERE specialization=?");
            ps.setString(1, specialization);
            ResultSet drs = ps.executeQuery();
            while(drs.next()){
                String name = drs.getString("name");
                String email = drs.getString("email");
                String phone = drs.getString("phone");

                String img = (String) doctorImages.get(name);
                if(img == null || img.trim().isEmpty()) img = "https://via.placeholder.com/120";
%>
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="doctor-card">
<img src="<%= img %>" alt="<%= name %>">
<h5><%= name %></h5>
<p><strong>Email:</strong> <%= email %></p>
<p><strong>Phone:</strong> <%= phone %></p>
</div>
</div>
<%
            }
            drs.close();
            ps.close();
%>
</div>
</div>
<%
        }
        specRs.close();
    } catch(Exception e){
        out.println("<p>Error: "+e.getMessage()+"</p>");
    } finally{
        try { if(st!=null) st.close(); if(con!=null) con.close(); } catch(Exception ex){}
    }
%>

</div>
</div>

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
