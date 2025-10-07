<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>
<%
    // Get existing session without creating a new one
    session = request.getSession(false);
    
    if (session == null || session.getAttribute("adminId") == null) {
        response.sendRedirect("admin_login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Profile - CharmHuB</title>
    <style>
        body {font-family: 'Segoe UI', sans-serif; background-color: #f4f4f9; padding: 20px;}
        .container {max-width: 700px; margin: auto; background: #fff; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1);}
        h2 {text-align: center; margin-bottom: 20px;}
        table {width: 100%; border-collapse: collapse;}
        td {padding: 10px; border-bottom: 1px solid #ddd;}
        td.label {font-weight: bold; width: 30%; color: #333;}
        .buttons {margin-top: 20px; text-align: center;}
        .buttons a {text-decoration: none; padding: 10px 20px; margin: 5px; background: #DDA0DD; color: #fff; border-radius: 5px; transition: 0.3s;}
        .buttons a:hover {background: #C080C0;}
    </style>
</head>
<body>
    <div class="container">
        <h2>Admin Profile</h2>
        <table>
            <tr><td class="label">Admin ID</td><td>${adminId}</td></tr>
            <tr><td class="label">Name</td><td>${adminName}</td></tr>
            <tr><td class="label">Email</td><td>${email}</td></tr>
            <tr><td class="label">Phone Number</td><td>${phone}</td></tr>
            <tr><td class="label">Location</td><td>${location}</td></tr>
            <tr><td class="label">Created At</td><td>${createdAt}</td></tr>
        </table>

        <div class="buttons">
            <a href="admin_dashboard.jsp">Go to Dashboard</a>
           <a href="EditProfileServlet">Edit Profile</a>
           
        </div>
    </div>
</body>
</html>
