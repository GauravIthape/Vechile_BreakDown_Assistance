<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Mechanic</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #4facfe, #00f2fe);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .container {
        background: #fff;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        width: 350px;
        text-align: center;
    }

    h2 {
        margin-bottom: 20px;
        color: #333;
    }

    .input-group {
        text-align: left;
        margin-bottom: 15px;
    }

    label {
        font-size: 14px;
        color: #555;
    }

    input[type="text"],
    input[type="email"],
    input[type="password"] {
        width: 100%;
        padding: 10px;
        margin-top: 5px;
        border-radius: 6px;
        border: 1px solid #ccc;
        outline: none;
        transition: 0.3s;
    }

    input:focus {
        border-color: #4facfe;
        box-shadow: 0 0 5px rgba(79,172,254,0.5);
    }

    .readonly-field {
        background-color: #f0f0f0;
        cursor: not-allowed;
    }

    .btn {
        width: 100%;
        padding: 10px;
        background: #4facfe;
        border: none;
        color: white;
        font-size: 16px;
        border-radius: 6px;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn:hover {
        background: #007bff;
    }

    .location-btn {
        margin-top: 10px;
        padding: 8px;
        width: 100%;
        border: none;
        background: #00c6ff;
        color: white;
        border-radius: 6px;
        cursor: pointer;
    }

    .location-btn:hover {
        background: #0094cc;
    }

    .status-message {
        font-size: 13px;
        color: #555;
        display: block;
        margin-top: 8px;
    }

    .footer {
        margin-top: 15px;
        font-size: 13px;
    }

    .footer a {
        color: #4facfe;
        text-decoration: none;
        font-weight: bold;
    }

    .footer a:hover {
        text-decoration: underline;
    }
</style>

</head>
<body>

<div class="container">
    <h2>Register Mechanic</h2>

    <form action="mechanicDao" method="get" id="mechForm">

        <div class="input-group">
            <label>Name</label>
            <input type="text" name="m_name" placeholder="Enter your Name" required>
        </div>

        <div class="input-group">
            <label>Phone Number</label>
            <input type="text" name="mobile" placeholder="Enter your mobile number" required>
        </div>

        <div class="input-group">
            <label>Email</label>
            <input type="email" name="mail" placeholder="Enter your email" required>
        </div>

        <div class="input-group">
            <label>Password</label>
            <input type="password" name="pass" placeholder="Enter password" required>
        </div>

        <div class="input-group">
            <label>Location</label>
            <input type="text" id="visibleLocation" class="readonly-field" placeholder="Click below to fetch" readonly>
            <button type="button" class="location-btn" onclick="getLocation()">Get Current Location</button>
            <span id="status" class="status-message"></span>
        </div>

        <input type="hidden" id="latitude" name="m_lat">
        <input type="hidden" id="longitude" name="m_lon">

        <input type="submit" id="submitBtn" value="Register" class="btn" disabled>

    </form>

    <div class="footer">
        Already have an account? <a href="login_mech.jsp">Login here</a>
    </div>
</div>

<script>
function getLocation() {
    const statusText = document.getElementById("status");
    
    if (navigator.geolocation) {
        statusText.innerText = "Fetching coordinates...";
        
        navigator.geolocation.getCurrentPosition(showPosition, showError, {
            enableHighAccuracy: true,
            timeout: 5000,
            maximumAge: 0
        });
    } else {
        statusText.innerText = "Geolocation not supported.";
    }
}

function showPosition(position) {
    const lat = position.coords.latitude;
    const lon = position.coords.longitude;

    document.getElementById("latitude").value = lat;
    document.getElementById("longitude").value = lon;

    document.getElementById("visibleLocation").value = lat.toFixed(5) + ", " + lon.toFixed(5);

    document.getElementById("status").innerText = "Location fetched successfully!";
    document.getElementById("submitBtn").disabled = false;
}

function showError(error) {
    const statusText = document.getElementById("status");

    switch(error.code) {
        case error.PERMISSION_DENIED:
            statusText.innerText = "Permission denied. Allow location access.";
            break;
        case error.POSITION_UNAVAILABLE:
            statusText.innerText = "Location unavailable.";
            break;
        case error.TIMEOUT:
            statusText.innerText = "Request timed out.";
            break;
        default:
            statusText.innerText = "Something went wrong.";
    }
}
</script>

</body>
</html>