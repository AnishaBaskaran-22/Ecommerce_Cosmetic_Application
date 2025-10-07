<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Orders - CharmHub</title>
    <meta charset="UTF-8">
    <style>
        body {
            margin: 0;
            padding: 0;
            background: #fff0f5;
            font-family: Arial, sans-serif;
        }
        .navbar {
            background: #DB7093;
            height: 60px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            color: #fff;
            padding: 0 32px;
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

        .orders-container { max-width: 900px; margin: 30px auto; }
        .order-card {
            background: #fff;
            margin-bottom: 35px;
            border-radius: 15px;
            box-shadow: 0 2px 7px rgba(0,0,0,0.1);
            padding: 22px 28px;
        }
        .order-header {
            display: flex;
            align-items: center;
            border-bottom: 1px solid #eee;
            padding-bottom: 14px;
            margin-bottom: 17px;
        }
        .order-img {
            width: 90px;
            height: 90px;
            border-radius: 12px;
            object-fit: cover;
            margin-right: 30px;
            background: #f1e4eb;
        }
        .order-meta {
            display: flex;
            flex-direction: column;
            gap: 4px;
            font-size: 16px;
        }
        .order-meta span { margin-bottom: 0;}
        .order-total {
            text-align: right;
            font-size: 17px;
            color: #DB7093;
            font-weight: bold;
            margin-top: 10px;
        }
        .products-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 8px;
        }
        .products-table th, .products-table td {
            padding: 9px 4px;
            text-align: left;
        }
        .products-table th {
            background: #fbe1ee;
            color: #DB7093;
            font-size: 15px;
            font-weight: bold;
        }
        .products-table tr {
            border-bottom: 1px solid #f0c6db;
        }
        .products-table td {
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <div class="brand">CharmHub</div>
        <div class="center-title">My Orders</div>
        <div class="right-link"><a href="customer_dashboard.jsp">Home</a></div>
    </div>
    <div class="orders-container">
<%
    // begin as before
    Integer userIdObj = (Integer) session.getAttribute("userId");
    if (userIdObj == null) {
        response.sendRedirect("customer_login.jsp?error=Please login first");
        return;
    }
    int userId = userIdObj;

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/charmhub", "root", "rudra");

        String sql = "SELECT o.order_id, o.order_date, o.location, o.payment_method, o.status, " +
                "oi.product_name, oi.brand, oi.quantity, oi.price, oi.image " +
                "FROM orders o " +
                "JOIN order_items oi ON o.order_id = oi.order_id " +
                "WHERE o.user_id = ? " +
                "ORDER BY o.order_date DESC, oi.order_item_id ASC";

        ps = con.prepareStatement(sql);
        ps.setInt(1, userId);
        rs = ps.executeQuery();

        int currentOrderId = -1;
        boolean first = true;
        double orderTotal = 0.0;
        List<Map<String, Object>> products = new ArrayList<>();

        while (rs.next()) {
            int orderId = rs.getInt("order_id");
            if (orderId != currentOrderId) {
                // display previous order if exists
                if (!first) {
                    // print products table
%>
                    <table class="products-table">
                        <tr>
                            <th>Product</th>
                            <th>Brand</th>
                            <th>Qty</th>
                            <th>Price</th>
                        </tr>
<%
                    for (Map<String, Object> prod : products) {
%>
                        
                        <tr>
    <td><%= prod.get("product_name") %></td>
    <td><%= prod.get("brand") %></td>
    <td><%= prod.get("quantity") %></td>
    <td>Rs. <%= prod.get("price") %></td>
    <td>
        <form action="feedback.jsp" method="get" style="margin:0;">
            <input type="hidden" name="productName" value="<%= prod.get("product_name") %>">
            <button type="submit" style="background:#DB7093;color:white;border:none;padding:6px 12px;border-radius:6px;cursor:pointer;">
                Give Feedback
            </button>
        </form>
    </td>
</tr>
                        
<%
                    }
%>
                    </table>
                    <div class="order-total">Total: Rs. <%= orderTotal %></div>
                </div>
<%
                }
                // reset for new order
                orderTotal = 0.0;
                products.clear();
                // start new order card
%>
                <div class="order-card">
                    <div class="order-header">
                        <img class="order-img" src="images/products/<%= rs.getString("image") %>" alt="Product">
                        <div class="order-meta">
                            <span><b>Order ID:</b> <%= orderId %></span>
                            <span><b>Date:</b> <%= rs.getTimestamp("order_date") %></span>
                            <span><b>Location:</b> <%= rs.getString("location") %></span>
                            <span><b>Payment:</b> <%= rs.getString("payment_method") %></span>
                            <span><b>Status:</b> <%= rs.getString("status") %></span>
                        </div>
                    </div>
<%
                currentOrderId = orderId;
                first = false;
            }
            // accumulate product list
            Map<String, Object> prod = new HashMap<>();
            prod.put("product_name", rs.getString("product_name"));
            prod.put("brand", rs.getString("brand"));
            prod.put("quantity", rs.getInt("quantity"));
            prod.put("price", rs.getDouble("price"));
            products.add(prod);

            orderTotal += rs.getDouble("price") * rs.getInt("quantity");
        }
        // print final order card/products
        if (!first) {
%>
           <table class="products-table">
    <tr>
        <th>Product</th>
        <th>Brand</th>
        <th>Qty</th>
        <th>Price</th>
        <th>Feedback</th> <!-- New column -->
    </tr>
<%
    for (Map<String, Object> prod : products) {
%>
    <tr>
        <td><%= prod.get("product_name") %></td>
        <td><%= prod.get("brand") %></td>
        <td><%= prod.get("quantity") %></td>
        <td>Rs. <%= prod.get("price") %></td>
        <td>
            <form action="feedback.jsp" method="get" style="margin:0;">
                <input type="hidden" name="productName" value="<%= prod.get("product_name") %>">
                <button type="submit" style="background:#DB7093;color:white;border:none;padding:6px 12px;border-radius:6px;cursor:pointer;">
                    Give Feedback
                </button>
            </form>
        </td>
    </tr>
<%
    }
%>
</table>
<div class="order-total">Total: Rs. <%= orderTotal %></div>
           
        </div>
<%
        }
    } catch (Exception e) {
        out.println("Error retrieving orders: " + e.getMessage());
        e.printStackTrace();
    } finally {
        if (rs != null) try { rs.close(); } catch (Exception ignore) {}
        if (ps != null) try { ps.close(); } catch (Exception ignore) {}
        if (con != null) try { con.close(); } catch (Exception ignore) {}
    }
%>
    </div>
</body>
</html>
