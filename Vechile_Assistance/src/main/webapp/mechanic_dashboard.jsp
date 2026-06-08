<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.vehicle_demo.dao.dbconnect" %>

<%
String mechanic = (String) session.getAttribute("mechanic_name");

if(mechanic == null){
    response.sendRedirect("login_mech.jsp");
    return;
}

Connection con = dbconnect.getConnection();

// ✅ GET MECHANIC LOCATION (latitude/longitude)
String mechQuery = "SELECT latitude, longitude FROM mechanics WHERE name=?";
PreparedStatement mps = con.prepareStatement(mechQuery);
mps.setString(1, mechanic);

ResultSet mrs = mps.executeQuery();

double mlat = 0, mlon = 0;

if(mrs.next()){
    mlat = mrs.getDouble("latitude");
    mlon = mrs.getDouble("longitude");
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Mechanic Dashboard</title>

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    background: #f4f7fb;
}

.header {
    background: #007bff;
    color: white;
    padding: 15px;
    text-align: center;
}

.section {
    padding: 20px;
}

.grid {
    display: flex;
    flex-wrap: wrap;
    gap: 15px;
}

.card {
    background: white;
    padding: 15px;
    border-radius: 10px;
    width: 260px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

.btn {
    padding: 8px;
    border: none;
    border-radius: 5px;
    margin-top: 8px;
    width: 100%;
    cursor: pointer;
}

.map { background: #17a2b8; color: white; }
.accept { background: #28a745; color: white; }

.btn:hover { opacity: 0.9; }
</style>

</head>
<body>

<div class="header">
    🔧 Welcome, <%= mechanic %>
</div>

<!-- ================= PENDING ================= -->

<div class="section">
<h3>📋 Available Requests</h3>

<div class="grid">

<%
String query1 = "SELECT *, ST_Y(location) AS lat, ST_X(location) AS lon FROM service_requests WHERE status='Pending'";
PreparedStatement ps1 = con.prepareStatement(query1);
ResultSet rs1 = ps1.executeQuery();

while(rs1.next()){
    double lat = rs1.getDouble("lat");
    double lon = rs1.getDouble("lon");
%>

<div class="card">
    <p><b>User:</b> <%= rs1.getString("name") %></p>
    <p><b>Problem:</b> <%= rs1.getString("problem_type") %></p>
    <p><b>Location:</b> <%= lat %>, <%= lon %></p>

    <!-- ✅ GOOGLE DIRECTION -->
    <button class="btn map"
        onclick="openDirection(<%= mlat %>, <%= mlon %>, <%= lat %>, <%= lon %>)">
        🗺 Get Direction
    </button>

    <form action="AcceptServlet" method="post">
        <input type="hidden" name="id" value="<%= rs1.getInt("id") %>">
        <button type="submit" class="btn accept">✔ Accept</button>
    </form>
</div>

<%
}
%>

</div>
</div>

<hr>

<!-- ================= ACCEPTED ================= -->

<div class="section">
<h3>✅ My Accepted Requests</h3>

<div class="grid">

<%
String query2 = "SELECT *, ST_Y(location) AS lat, ST_X(location) AS lon FROM service_requests WHERE mechanic_name=?";
PreparedStatement ps2 = con.prepareStatement(query2);
ps2.setString(1, mechanic);

ResultSet rs2 = ps2.executeQuery();

while(rs2.next()){
    double lat = rs2.getDouble("lat");
    double lon = rs2.getDouble("lon");
%>

<div class="card">
    <p><b>User:</b> <%= rs2.getString("name") %></p>
    <p><b>Problem:</b> <%= rs2.getString("problem_type") %></p>
    <p><b>Location:</b> <%= lat %>, <%= lon %></p>
    <p><b>Status:</b> <%= rs2.getString("status") %></p>

    <!-- ✅ GOOGLE DIRECTION -->
    <button class="btn map"
        onclick="openDirection(<%= mlat %>, <%= mlon %>, <%= lat %>, <%= lon %>)">
        🗺 Get Direction
    </button>
</div>

<%
}
%>

</div>
</div>

<!-- ================= JS ================= -->

<script>
function openDirection(mlat, mlon, lat, lon) {
    const url = "https://www.google.com/maps/dir/" 
        + mlat + "," + mlon + "/" 
        + lat + "," + lon;

    window.open(url, "_blank");
}
</script>

</body>
</html>