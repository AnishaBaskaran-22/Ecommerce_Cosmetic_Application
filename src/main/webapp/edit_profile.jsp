<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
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
    <title>Edit Profile - CharmHuB</title>
    <style>
        body {font-family: 'Segoe UI', sans-serif; background-color: #f4f4f9; padding: 20px;}
        .container {max-width: 700px; margin: auto; background: #fff; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1);}
        h2 {text-align: center; margin-bottom: 20px;}
        form {display: flex; flex-direction: column;}
        label {margin: 10px 0 5px; font-weight: bold;}
        input {padding: 10px; border-radius: 5px; border: 1px solid #ccc; margin-bottom: 15px;}
        .buttons {text-align: center; margin-top: 20px;}
        .buttons input, .buttons a {text-decoration:none; padding: 10px 20px; margin:5px; background:#DDA0DD; color:#fff; border:none; border-radius:5px; cursor:pointer; transition:0.3s;}
        .buttons input:hover, .buttons a:hover {background:#C080C0;}
    </style>
</head>
<body>
    <div class="container">
        <h2>Edit Profile</h2>
        <form method="post" action="EditProfileServlet">
        
            <label>Admin ID</label>
            <input type="text" name="adminId" value="<%= session.getAttribute("adminId") %>" readonly>

            <label>Name</label>
            <input type="text" name="name" value="${name}" required>

            <label>Phone Number</label>
            <input type="text" name="phone" value="${phone}" required>

            <label>Location</label>
            <input type="text" name="location" value="${location}" required>

            <label>Email</label>
            <input type="email" name="email" value="${email}" readonly>

            <label>Password</label>
            <input type="password" name="password" placeholder="Enter new password or leave blank to keep">

            <div class="buttons">
                <input type="submit" value="Update Profile">
                <a href="AdminProfileServlet">Cancel</a>
            </div>
        </form>
    </div>
</body>
</html>
