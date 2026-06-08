<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Our Services - QuickHelp</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f6f7;
        }

        .navbar {
            background: #2c3e50;
            padding: 15px;
            display: flex;
            justify-content: space-between;
            color: white;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            margin: 0 10px;
        }

        /* Header */
        .header {
            text-align: center;
            padding: 40px;
            background: #34495e;
            color: white;
        }

        /* Services Section */
        .services {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            padding: 30px;
        }

        .card {
            background: white;
            width: 250px;
            margin: 15px;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }

        .card h3 {
            margin-bottom: 10px;
        }

        .card p {
            font-size: 14px;
            color: #555;
        }

        .card button {
            margin-top: 10px;
            padding: 10px 15px;
            background: #e74c3c;
            border: none;
            color: white;
            cursor: pointer;
            border-radius: 5px;
        }

        .card button:hover {
            background: #c0392b;
        }

        /* Footer */
        .footer {
            text-align: center;
            padding: 10px;
            background: #2c3e50;
            color: white;
        }
    </style>
</head>

<body>

   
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

    
    <div class="header">
        <h1>Our Services</h1>
        <p>Select the service you need and get help instantly</p>
    </div>

   
    <div class="services">

        <div class="card">
            <h3>🔧 Vehicle Repair</h3>
            <p>On-road repair for engine, puncture, and minor issues.</p>
<button  onclick="location.href='request_service.jsp'">Request</button>
        </div>

        <div class="card">
            <h3>🚚 Towing Service</h3>
            <p>Get your vehicle towed safely to a nearby garage.</p>
            <button  onclick="location.href='request_service.jsp'">Request</button>
        </div>

        <div class="card">
            <h3>🔋 Battery Jumpstart</h3>
            <p>Dead battery? Get instant jumpstart support.</p>
            <button  onclick="location.href='request_service.jsp'">Request</button>
        </div>

        <div class="card">
            <h3>⛽ Fuel Delivery</h3>
            <p>Out of fuel? We deliver fuel to your location.</p>
            <button  onclick="location.href='request_service.jsp'">Request</button>
        </div>

    </div>

    
    <div class="footer">
        <p>© 2026 QuickHelp | All Rights Reserved</p>
    </div>

    
    <script>
        function requestService(serviceType) {
            
            window.location.href = "request.jsp?service=" + serviceType;
        }
    </script>

</body>
</html>