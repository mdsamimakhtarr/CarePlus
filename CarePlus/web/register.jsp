<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Register - CarePlus+</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
  /* Body */
  body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    margin: 0;
    padding: 0;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
    color: #fff;
  }

  /* Navbar */
  .navbar {
    position: sticky;
    top: 0;
    width: 100%;
    background: rgba(0,0,0,0.7);
    transition: background 0.5s ease, opacity 0.5s ease;
    z-index: 1000;
  }
  .navbar.scrolled {
    background: rgba(0,0,0,0.9);
    opacity: 0.95;
  }
  .navbar-brand {
    font-weight: bold;
    font-size: 1.6rem;
    color: #00ffd5 !important;
  }
  .nav-link {
    color: #fff !important;
    margin: 0 10px;
    transition: color 0.3s;
  }
  .nav-link:hover { color: #00ffd5 !important; }

  /* Register box */
  .register-box {
    background: #1c1c1c;
    padding: 40px 30px;
    border-radius: 20px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.5);
    max-width: 400px;
    width: 100%;
    color: #fff;
    animation: fadeIn 1s ease-in-out;
  }
  .register-box h3 {
    text-align: center;
    margin-bottom: 30px;
    color: #00ffd5;
  }
  .register-box .form-control {
    border-radius: 10px;
    padding: 12px 15px;
    margin-bottom: 15px;
    border: 1px solid #00ffd5;
    background-color: #2c2c2c;
    color: #fff;
  }
  .register-box .form-control::placeholder { color: #ccc; }
  .register-box .btn-custom {
    background-color: #00ffd5;
    color: #1c1c1c;
    border-radius: 12px;
    font-weight: 600;
    transition: transform 0.2s;
  }
  .register-box .btn-custom:hover {
    background-color: #00e6c3;
    transform: translateY(-2px);
  }
  .register-box p {
    text-align: center;
    margin-top: 20px;
  }
  .register-box a { color: #00ffd5; text-decoration: none; }
  .register-box a:hover { text-decoration: underline; color: #00e6c3; }

  /* Footer */
  footer {
    background: #0f2027;
    color: white;
    padding: 40px 20px;
    text-align: center;
    width: 100%;
  }
  footer a { color: #00ffd5; text-decoration: none; margin: 0 8px; }
  footer a:hover { text-decoration: underline; }

  /* Animations */
  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(-20px); }
    to { opacity: 1; transform: translateY(0); }
  }
</style>
</head>
<body>

<!-- Navbar -->
<nav id="navbar" class="navbar navbar-expand-lg navbar-dark">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">CarePlus+</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link active" href="index.html">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="index.html">About</a></li>
        <li class="nav-item"><a class="nav-link" href="index.html">Services</a></li>
        <li class="nav-item"><a class="nav-link" href="index.html">Contact</a></li>
        <li class="nav-item"><a class="nav-link" href="login.jsp">User Login</a></li>
      </ul>
    </div>
  </div>
</nav>
<br> <br>

<!-- Register Section -->
<div class="register-box">
  <h3>📝 User Registration</h3>
  
  <!-- ✅ Show Success/Error messages -->
  <%
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
  %>
    <div class="alert alert-info text-center"><%= msg %></div>
  <%
    }
  %>

  <form action="./register" method="post">
    Name: <input type="text" name="full_name" class="form-control" placeholder="Full Name" required>
    Email: <input type="email" name="email" class="form-control" placeholder="Email" required>
    Password: <input type="password" name="pass" class="form-control" placeholder="Password" required>
    <button type="submit" class="btn btn-custom w-100">Create an Account</button>
  </form>
  <p>Already have an account? <a href="login.jsp">Login Here</a></p>
</div>

<br> <br>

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
<script>
  // Navbar fade on scroll
  const navbar = document.getElementById("navbar");
  window.addEventListener("scroll", () => {
    if (window.scrollY > 50) navbar.classList.add("scrolled");
    else navbar.classList.remove("scrolled");
  });
</script>

</body>
</html>
