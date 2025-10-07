<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>All Feedbacks</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: url('https://5.imimg.com/data5/SELLER/Default/2024/2/391635047/EE/OH/AZ/9277553/cosmetic-products-500x500.jpg');
            background-size: cover;
            padding: 30px;
        }
        h1 {
            text-align: center;
            color: #FFFFFF;
        }
       .navbar {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    background: #DB7093;
    height: 60px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    color: #fff;
    padding: 0 32px;
    z-index: 1000;
}

.navbar .brand {
    font-size: 22px;
    font-weight: bold;
    letter-spacing: 1px;
}
.navbar .center-title {
    font-size: 20px;
    text-align: center;
    flex: 1;
    font-weight: bold;
}
.navbar .right-link a {
    color: white;
    text-decoration: none;
    font-size: 16px;
    font-weight: bold;
    background: #ff4081;
    border-radius: 20px;
    padding: 8px 18px;
}
.navbar .right-link a:hover { background: #c51162; }
       
        table {
            width: 85%;
            margin: auto;
            border-collapse: collapse;
            background: #fff;
            box-shadow: 0px 8px 16px rgba(0,0,0,0.2);
        }
        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
        }
        th {
            background: #DB7093;
            color: white;
        }
        tr:nth-child(even) {
            background: #f9f9f9;
        }
    </style>
</head>
<body>
 <div class="navbar">
        <div class="brand">CharmHub</div>
        <div class="center-title">📋 Customer Feedbacks</div>
        <div class="right-link"><a href="admin_dashboard.jsp">Home</a></div>
    </div>
   <br>
   <br>
   <br>
   
    <table>
        <tr>
            <th>Name</th>
            <th>Email</th>
            <th>Product</th>
            <th>Rating</th>
            <th>Comment</th>
            <th>Submitted At</th>
        </tr>
        <%
            // Database credentials
            String jdbcURL = "jdbc:mysql://localhost:3306/charmhub"; 
            String dbUser = "root";   
            String dbPass = "rudra"; 

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(jdbcURL, dbUser, dbPass);

                String sql = "SELECT name, email, product, rating, comment, submitted_at FROM feedback ORDER BY submitted_at DESC";
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql);

                boolean hasData = false;
                while (rs.next()) {
                    hasData = true;
        %>
                    <tr>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getString("email") %></td>
                        <td><%= rs.getString("product") %></td>
                        <td><%= rs.getInt("rating") %></td>
                        <td><%= rs.getString("comment") %></td>
                        <td><%= rs.getTimestamp("submitted_at") %></td>
                    </tr>
        <%
                }

                if (!hasData) {
        %>
                    <tr><td colspan="6" style="text-align:center;">No feedback available.</td></tr>
        <%
                }

                rs.close();
                stmt.close();
                conn.close();

            } catch (Exception e) {
                out.println("<tr><td colspan='6'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>
</body>
</html>
