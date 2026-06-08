<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Vehicle Breakdown Assistance</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
    }

    .navbar {
        background: #2c3e50;
        padding: 15px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        color: white;
    }

    .navbar a {
        color: white;
        text-decoration: none;
        margin: 0 10px;
    }

    .navbar a:hover {
        text-decoration: underline;
    }

    .hero {
        background: url('https://images.unsplash.com/photo-1511919884226-fd3cad34687c') no-repeat center/cover;
        height: 90vh;
        display: flex;
        justify-content: center;
        align-items: center;
        color: white;
        text-align: center;
    }

    .hero h1 {
        font-size: 50px;
    }

    .hero button {
        padding: 12px 25px;
        font-size: 18px;
        background: #e74c3c;
        color: white;
        border: none;
        cursor: pointer;
    }

    .services {
        padding: 40px;
        text-align: center;
    }

    .service-box {
        display: inline-block;
        width: 200px;
        margin: 20px;
        padding: 20px;
        background: #ecf0f1;
        border-radius: 10px;
    }

    .footer {
        background: #2c3e50;
        color: white;
        text-align: center;
        padding: 10px;
    }

    .msg {
        background: #2ecc71;
        color: white;
        padding: 10px;
        text-align: center;
    }
</style>
</head>

<body>

<!-- ✅ LOGIN SUCCESS MESSAGE -->
<%
String login = request.getParameter("login");
if("success".equals(login)) {
%>
    <div class="msg">
        ✅ Login Successful! Welcome to QuickHelp
    </div>
<%
}
%>

<!-- NAVBAR -->
<div class="navbar">
    <h2>🚗 QuickHelp</h2>
    <div>
        <a href="index.jsp">Home</a>
        <a href="services.jsp">Services</a>

        <%
        String user = (String) session.getAttribute("uname"); // FIXED

        if(user != null){
        %>
            <span>Welcome, <%= user %></span>
            <a href="profile.jsp">Profile</a>
            <a href="Logout.jsp">Logout</a>
        <%
        } else {
        %>
            <a href="Login.jsp">Login/Register</a>
            
            
        <%
        }
        %>
    </div>
</div>

<!-- HERO -->
<div class="hero">
    <div>
        <h1>Stuck on the Road?</h1>
        <p>Get instant help from nearby mechanics</p>
        <button onclick="location.href='request_service.jsp'">Request Help</button>
    </div>
</div>

<!-- SERVICES -->
<div class="services">
    <h2>Our Services</h2>

    <div class="service-box">
        <h3>🔧 Repair</h3>
        <p>On-spot vehicle repair</p>
    </div>

    <div class="service-box">
        <h3>🚚 Towing</h3>
        <p>Vehicle towing service</p>
    </div>

    <div class="service-box">
        <h3>🔋 Battery</h3>
        <p>Battery jumpstart</p>
    </div>

    <div class="service-box">
        <h3>⛽ Fuel</h3>
        <p>Emergency fuel delivery</p>
    </div>
</div>

<!-- FOOTER -->
<div class="footer">
    <p>© 2026 Vehicle Breakdown Assistance | All Rights Reserved</p>
</div>

</body>
</html>