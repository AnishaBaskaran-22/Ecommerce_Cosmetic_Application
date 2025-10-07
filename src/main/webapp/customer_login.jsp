<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Login - CharmHub</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: url('images/login.webp') no-repeat center center fixed;
            background-size: cover;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .form-container {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            padding: 40px;
            border-radius: 15px;
            width: 400px;
            color: #fff;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        input {
            width: 100%;
            padding: 12px;
            margin: 12px 0;
            border: none;
            border-radius: 8px;
            background: rgba(255, 255, 255, 0.3);
            color: #fff;
            font-size: 16px;
            outline: none;
        }
        input::placeholder {
            color: #fff;
            opacity: 0.8;
        }
        button {
            width: 100%;
            padding: 12px;
            background:  #ff4081;
            color: #fff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
        }
        button:hover {
            background: #45a049;
        }
        .message {
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
        }
        .error { color: #ff6b6b; }
        .success { color: #4CAF50; }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Customer Login</h2>

        <% 
           String errorMessage = (String) request.getAttribute("errorMessage");
           String successMessage = (String) request.getAttribute("successMessage");
           if (errorMessage != null) { 
        %>
            <p class="message error"><%= errorMessage %></p>
        <% } else if (successMessage != null) { %>
            <p class="message success"><%= successMessage %></p>
        <% } %>

        <form action="CustomerLoginServlet" method="post">
            <input type="text" name="username" placeholder="Enter Username" required>
            <input type="password" name="password" placeholder="Enter Password" required>
            <button type="submit">Login</button>
        </form>

        <p class="message">New user? <a href="customer_signup.jsp" style="color:#ffeb3b;">Signup</a></p>
    </div>
</body>
</html>
