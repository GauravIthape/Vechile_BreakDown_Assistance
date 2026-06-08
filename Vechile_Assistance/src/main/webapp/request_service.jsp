<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.sql.*, com.vehicle_demo.dao.dbconnect" %>

<%
String user = (String) session.getAttribute("uname");

if(user == null){
    response.sendRedirect("Login.jsp?msg=login_required");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Request Service</title>

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #667eea, #764ba2);
    margin: 0;
    padding: 0;
    color: #333;
}

/* Header */
h2 {
    text-align: center;
    color: white;
    margin-top: 20px;
}

/* Section Title */
h3 {
    color: #fff;
    margin-left: 20px;
}

/* Mechanic Cards */
.card {
    background: #ffffff;
    padding: 15px;
    margin: 15px;
    border-radius: 12px;
    width: 220px;
    display: inline-block;
    box-shadow: 0 8px 16px rgba(0,0,0,0.2);
    transition: 0.3s;
    text-align: center;
}

.card:hover {
    transform: translateY(-5px);
}

/* Form Container */
form {
    background: #ffffff;
    max-width: 500px;
    margin: 30px auto;
    padding: 25px;
    border-radius: 15px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
}

/* Inputs */
input, select, textarea {
    width: 100%;
    padding: 10px;
    margin-top: 5px;
    margin-bottom: 15px;
    border-radius: 8px;
    border: 1px solid #ccc;
    outline: none;
    font-size: 14px;
}

/* Buttons */
button {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 8px;
    background: #667eea;
    color: white;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #5a67d8;
}

/* Special Button */
button[type="button"] {
    background: #27ae60;
}

button[type="button"]:hover {
    background: #219150;
}

/* Divider */
hr {
    margin: 40px 0;
    border: 1px solid #ddd;
}
</style>
</head>

<body>

<h2>Welcome, <%= user %></h2>

<!-- 🔧 SHOW MECHANICS -->
<h3>Nearby Mechanics</h3>
 <div style="text-align:center;">
<%
try(Connection con = dbconnect.getConnection()){
    String query = "SELECT * FROM mechanics";
    PreparedStatement ps = con.prepareStatement(query);
    ResultSet rs = ps.executeQuery();
   
    while(rs.next()){
%>
</div>
<div class="card">
    <h4><%= rs.getString("name") %></h4>
</div>

<%
    }
}catch(Exception e){
    e.printStackTrace();
}
%>

<hr>

<!-- 📋 REQUEST FORM -->
<form action="RequestServlet" method="post" onsubmit="return validateLocation()">

    <h2>Request Mechanic</h2>

    Name:
    <input type="text" name="name" value="<%= user %>" readonly>

    Phone:
    <input type="text" name="phone" required>

    Vehicle Model:
    <input type="text" name="vehicleModel" required>

    Vehicle Number:
    <input type="text" name="vehicleNumber" required>

    Problem:
    <select name="problem">
        <option>Engine Issue</option>
        <option>Flat Tyre</option>
        <option>Battery Problem</option>
        <option>Fuel Empty</option>
    </select>

    Description:<br>
    <textarea name="description"></textarea>
    <input type="hidden" name="lat" id="lat">
    <input type="hidden" name="lng" id="lng">

    Location:
    <input type="text" id="locationDisplay" readonly placeholder="Click button to fetch">

    <button type="button" onclick="getLocation()">Get Location</button>

    Urgency:
    <select name="urgency">
        <option>Normal</option>
        <option>Urgent</option>
    </select>

    <button type="submit">Request Mechanic</button>

</form>

<script>
function getLocation() {
    if (navigator.geolocation) {
        navigator.geolocation.getCurrentPosition(function(position){
            let lat = position.coords.latitude;
            let lng = position.coords.longitude;

            document.getElementById("lat").value = lat;
            document.getElementById("lng").value = lng;

            document.getElementById("locationDisplay").value =
                "Lat: " + lat + ", Lng: " + lng;
        });
    } else {
        alert("Geolocation not supported");
    }
}

function validateLocation() {
    let lat = document.getElementById("lat").value;
    let lng = document.getElementById("lng").value;

    if(lat === "" || lng === ""){
        alert("Please click 'Get Location' first!");
        return false;
    }
    return true;
}
</script>

</body>
</html>