<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.vehicle_demo.dao.dbconnect" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Panel</title>

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: #f4f7fb;
    margin: 0;
}

.header {
    background: #343a40;
    color: white;
    padding: 15px;
    text-align: center;
}

.container {
    padding: 20px;
}

.card {
    background: white;
    padding: 15px;
    margin: 15px;
    border-radius: 10px;
    width: 280px;
    display: inline-block;
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

.btn {
    padding: 8px;
    border: none;
    border-radius: 5px;
    margin-top: 10px;
    cursor: pointer;
    width: 100%;
}

.approve { background: #28a745; color: white; }
.reject { background: #dc3545; color: white; }
</style>

</head>
<body>

<div class="header">
    🛠 Admin Dashboard - Mechanic Approval
</div>

<div class="container">

<%
Connection con = dbconnect.getConnection();

// show all mechanics
String query = "SELECT * FROM mechanics";
PreparedStatement ps = con.prepareStatement(query);
ResultSet rs = ps.executeQuery();

while(rs.next()){
%>

<div class="card">
    <p><b>Name:</b> <%= rs.getString("name") %></p>
    <p><b>Email:</b> <%= rs.getString("email") %></p>
    <p><b>Phone:</b> <%= rs.getString("phone_no") %></p>
    <p><b>Status:</b> <%= rs.getString("status") %></p>

    <!-- APPROVE -->
    <form action="UpdateMechanicStatus" method="post">
        <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
        <input type="hidden" name="status" value="Approved">
        <button class="btn approve">✔ Approve</button>
    </form>

    <!-- REJECT -->
    <form action="UpdateMechanicStatus" method="post">
        <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
        <input type="hidden" name="status" value="Rejected">
        <button class="btn reject">❌ Reject</button>
    </form>
</div>

<%
}
%>

</div>

</body>
</html>