<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Choose Signup - CharmHub</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: url('images/signupbg.jpg') no-repeat center center fixed;
            background-size: cover;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .container {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            padding: 40px;
            border-radius: 15px;
            text-align: center;
            color: #fff;
            width: 350px;
        }
        h2 {
            margin-bottom: 20px;
        }
        .btn {
            display: block;
            margin: 15px auto;
            padding: 12px;
            width: 100%;
            background: #ff4081;
            color: #fff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
        }
        .btn:hover {
            background: #e91e63;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Register As</h2>
        <form action="admin_signup.jsp" method="get">
            <button type="submit" class="btn">Admin</button>
        </form>
        <form action="customer_signup.jsp" method="get">
            <button type="submit" class="btn">Customer</button>
        </form>
       
    </div>
</body>
</html>
