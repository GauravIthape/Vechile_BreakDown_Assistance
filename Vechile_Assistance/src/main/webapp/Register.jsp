<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Register Type</title>

    <style>
        body {
            margin: 0;
            font-family: Arial;
            background: #f4f6f7;
        }

        .container {
            text-align: center;
            padding: 50px;
        }

        h1 {
            margin-bottom: 30px;
        }

        .cards {
            display: flex;
            justify-content: center;
            gap: 40px;
        }

        .card {
            background: white;
            width: 250px;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
            cursor: pointer;
            transition: 0.3s;
        }

        .card:hover {
            transform: scale(1.05);
        }

        .card h2 {
            margin-bottom: 10px;
        }

        .card p {
            color: #555;
        }
    </style>
</head>

<body>

<div class="container">
    <h1>Select Login Type</h1>

    <div class="cards">

        
        <div class="card" onclick="goToLogin('user')">
            <h2>👤 User</h2>
            <p>Register as a vehicle owner to request help</p>
        </div>

        
        <div class="card" onclick="goToLogin('mechanic')">
            <h2>🔧 Mechanic</h2>
            <p>Register as a mechanic to accept requests</p>
        </div>

    </div>
</div>

<script>
    function goToLogin(type) {
        if(type === 'user') {
            window.location.href = "register_user.jsp";
        } else {
            window.location.href = "register_mech.jsp";
        }
    }
</script>

</body>
</html>