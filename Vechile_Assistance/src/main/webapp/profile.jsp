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
<title>My Requests</title>

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #667eea, #764ba2);
    margin: 0;
}

/* NAVBAR (Simple Style like you wanted) */
.navbar {
    background: #333;
    color: white;
    padding: 12px 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.navbar h2 {
    margin: 0;
}

.navbar a {
    color: white;
    margin-left: 15px;
    text-decoration: none;
}

.navbar a:hover {
    text-decoration: underline;
}

/* PAGE */
h2.title {
    text-align: center;
    color: white;
    margin-top: 20px;
}

.container {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
}

/* CARD */
.card {
    background: white;
    padding: 15px;
    margin: 15px;
    border-radius: 12px;
    width: 260px;
    box-shadow: 0 8px 16px rgba(0,0,0,0.2);
    transition: 0.3s;
}

.card:hover {
    transform: translateY(-5px);
}

.card h3 {
    margin: 0;
}

.card p {
    margin: 5px 0;
}

/* STATUS */
.status {
    padding: 5px 10px;
    border-radius: 6px;
    color: white;
    font-size: 12px;
}

.pending { background: orange; }
.completed { background: green; }
</style>

</head>
<body>

<!-- ✅ SIMPLE NAVBAR -->
<div class="navbar">
    <h2>🚗 QuickHelp</h2>

    <div>
        <a href="index.jsp">Home</a>
        <a href="services.jsp">Services</a>

        <span>Welcome, <%= user %></span>
        <a href="Logout.jsp">Logout</a>
    </div>
</div>

<h2 class="title">📋 My Service Requests</h2>

<div class="container">

<%
try(Connection con = dbconnect.getConnection()){
    
    String query = "SELECT * FROM service_requests WHERE name=?";
    PreparedStatement ps = con.prepareStatement(query);
    ps.setString(1, user);

    ResultSet rs = ps.executeQuery();

    boolean hasData = false;

    while(rs.next()){
        hasData = true;

        String status = "Pending";
        try {
            status = rs.getString("status");
        } catch(Exception e) {}
%>

    <div class="card">
        <h3><%= rs.getString("vehicle_model") %></h3>
        <p><b>Vehicle No:</b> <%= rs.getString("vehicle_number") %></p>
        <p><b>Problem:</b> <%= rs.getString("problem_type") %></p>
        <p><b>Phone:</b> <%= rs.getString("phone") %></p>
        <p><b>Urgency:</b> <%= rs.getString("urgency") %></p>

        <p>
            <span class="status <%= status.equalsIgnoreCase("Completed") ? "completed" : "pending" %>">
                <%= status %>
            </span>
        </p>
    </div>

<%
    }

    if(!hasData){
%>
    <h3 style="color:white;">No requests found</h3>
<%
    }

}catch(Exception e){
    e.printStackTrace();
}
%>

</div>

</body>
</html>