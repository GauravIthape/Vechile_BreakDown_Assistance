<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Mechanic Login</title>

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

    .login-container {
        background: white;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        width: 300px;
        text-align: center;
    }

    .login-container h2 {
        margin-bottom: 20px;
        color: #333;
    }

    input[type="email"],
    input[type="password"] {
        width: 100%;
        padding: 10px;
        margin: 10px 0;
        border: 1px solid #ccc;
        border-radius: 6px;
        outline: none;
        transition: 0.3s;
    }

    input[type="email"]:focus,
    input[type="password"]:focus {
        border-color: #4facfe;
        box-shadow: 0 0 5px rgba(79,172,254,0.5);
    }

    input[type="submit"] {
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

    input[type="submit"]:hover {
        background: #007bff;
    }

    .footer-text {
        margin-top: 15px;
        font-size: 13px;
        color: #555;
    }

    .footer-text a {
        color: #4facfe;
        text-decoration: none;
        font-weight: bold;
    }

    .footer-text a:hover {
        text-decoration: underline;
    }
</style>

</head>

<body>
<%
String msg = request.getParameter("msg");
if(msg != null){
%>
    <div class="message">
        <%
        if(msg.equals("empty")){
            out.print("⚠ Please fill all fields");
        } else if(msg.equals("invalid")){
            out.print("❌ Invalid email or password");
        } else if(msg.equals("pending")){
            out.print("⏳ Your account is pending admin approval");
        } else if(msg.equals("rejected")){
            out.print("❌ Your account was rejected by admin");
        } else if(msg.equals("error")){
            out.print("⚠ Something went wrong");
        }
        %>
    </div>
<%
}
%>
<div class="login-container">
    <h2>Mechanic Login</h2>

    <form action="login_mech" method="post">
        <input type="email" name="uname" placeholder="Enter Email" required>
        <input type="password" name="pass" placeholder="Enter Password" required>
        <input type="submit" value="Login">
    </form>

    <div class="footer-text">
        Don't have an account? <a href="register_mech.jsp">Register here</a>
    </div>

    <div class="footer-text">
        Vehicle Breakdown Assistance
    </div>
</div>

</body>
</html>