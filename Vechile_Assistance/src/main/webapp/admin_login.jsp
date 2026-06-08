<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<style>
body {
    font-family: Arial;
    background: linear-gradient(135deg, #343a40, #6c757d);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.container {
    background: white;
    padding: 25px;
    border-radius: 10px;
    width: 300px;
    text-align: center;
}

input {
    width: 100%;
    padding: 10px;
    margin: 10px 0;
}

button {
    width: 100%;
    padding: 10px;
    background: #343a40;
    color: white;
    border: none;
}
</style>
</head>

<body>
<%
String admin = (String) session.getAttribute("admin");

if(admin != null){
    response.sendRedirect("admin_dashboard.jsp"); // ✅ correct
    return;
}
%>
<div class="container">
    <h2>Admin Login</h2>

    <form action="admin_login" method="post">
        <input type="email" name="email" placeholder="Enter Email" required>
        <input type="password" name="pass" placeholder="Enter Password" required>
        <button type="submit">Login</button>
    </form>
</div>

</body>
</html>