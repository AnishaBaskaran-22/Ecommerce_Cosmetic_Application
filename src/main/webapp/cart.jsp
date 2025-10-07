<%@ page import="java.sql.*, java.util.*, java.text.DecimalFormat" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="CharmHub.CartItem" %>

<%
    // 🔑 Login check
    Integer userIdObj = (Integer) session.getAttribute("userId");
    if (userIdObj == null) {
        response.sendRedirect("customer_login.jsp?error=Please login first");
        return;
    }
    int userId = userIdObj;

    HttpSession sessionObj = request.getSession();
    List<CartItem> cart = (List<CartItem>) sessionObj.getAttribute("cart");

    if (cart == null) {
        cart = new ArrayList<>();
        sessionObj.setAttribute("cart", cart);
    }

    // If a product is added
    String id = request.getParameter("id");
    String table = request.getParameter("table");

    if (id != null && table != null) {
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/charmhub", "root", "rudra");

            String sql = "SELECT * FROM " + table + " WHERE id = ?";
            ps = con.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(id));
            rs = ps.executeQuery();

            if (rs.next()) {
                CartItem item = new CartItem();
                item.setId(rs.getInt("id"));
                item.setTable(table);
                item.setName(rs.getString("name"));
                item.setBrand(rs.getString("brand"));
                item.setPrice(rs.getDouble("price"));

                String discountStr = rs.getString("discount");
                int discount = 0;
                if (discountStr != null) {
                    discountStr = discountStr.replaceAll("[^0-9]", "");
                    if (!discountStr.isEmpty()) {
                        discount = Integer.parseInt(discountStr);
                    }
                }

                item.setDiscount(discount);
                item.setNewPrice(item.getPrice() - (item.getPrice() * discount / 100.0));
                item.setImage(rs.getString("image"));
                cart.add(item);
            }
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        } finally {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (con != null) con.close();
        }
    }

    // Remove item
    String removeIndex = request.getParameter("remove");
    if (removeIndex != null) {
        int index = Integer.parseInt(removeIndex);
        if (index >= 0 && index < cart.size()) {
            cart.remove(index);
        }
    }

    // Update quantity
    String updateIndex = request.getParameter("update");
    String action = request.getParameter("action");
    if (updateIndex != null && action != null) {
        int index = Integer.parseInt(updateIndex);
        if (index >= 0 && index < cart.size()) {
            CartItem item = cart.get(index);
            if ("plus".equals(action)) {
                item.setQuantity(item.getQuantity() + 1);
            } else if ("minus".equals(action) && item.getQuantity() > 1) {
                item.setQuantity(item.getQuantity() - 1);
            }
        }
    }
%>

<html>
<head>
    <title>My Cart - CharmHub</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #fff0f5;
            margin: 0;
            padding: 0;
        }
        .navbar {
            background-color: #DB7093;
            padding: 15px;
            color: white;
            font-size: 20px;
            font-weight: bold;
            text-align: center;
            position: relative;
        }
        .navbar h1 { margin: 0; }
        .navbar a.home-link {
            position: absolute;
            right: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: white;
            text-decoration: none;
            font-size: 16px;
            font-weight: bold;
        }
        .navbar a.home-link:hover { text-decoration: underline; }
        .cart-container { padding: 20px; }
        .cart-item {
            background: #fff;
            border-radius: 15px;
            padding: 15px;
            margin-bottom: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }
        .cart-left { display: flex; align-items: center; flex: 1; }
        .cart-left img {
            width: 70px;
            height: 70px;
            border-radius: 10px;
            margin-right: 15px;
        }
        .item-details { display: flex; flex-direction: column; }
        .item-details h4 { margin: 0; font-size: 16px; font-weight: bold; }
        .item-details p { margin: 5px 0; color: #888; }
        .price { font-weight: bold; margin-top: 5px; }
        .cart-right { display: flex; align-items: center; gap: 15px; }
        .quantity-control { display: flex; align-items: center; gap: 5px; }
        .quantity-control button {
            background: #ff4081; color: white; border: none; padding: 5px 10px;
            border-radius: 5px; cursor: pointer;
        }
        .delete-btn {
            background: transparent; border: none; font-size: 20px;
            cursor: pointer; color: #ff4081;
        }
        .delete-btn:hover { color: #c51162; }
        .total-bar {
            background: #fff; border-top: 1px solid #eee; padding: 15px;
            display: flex; justify-content: space-between; align-items: center;
            font-size: 18px; font-weight: bold;
        }
        .checkout-btn {
            background: #ff4081; color: white; padding: 12px 25px;
            border-radius: 25px; border: none; font-weight: bold; cursor: pointer;
        }
    </style>
</head>
<body>

<div class="navbar">
  <h1>🛒 My Cart</h1>
  <a href="customer_dashboard.jsp" class="home-link">Home</a>
</div>

<div class="cart-container">
<%
    if (cart.isEmpty()) {
        out.println("<p>Your cart is empty.</p>");
    } else {
        DecimalFormat df = new DecimalFormat("0.00");
        double total = 0.0;
        int totalQty = 0;

        for (int i = 0; i < cart.size(); i++) {
            CartItem item = cart.get(i);
            double itemTotal = item.getNewPrice() * item.getQuantity();
            total += itemTotal;
            totalQty += item.getQuantity();
%>

        <div class="cart-item">
            <div class="cart-left">
                <img src="images/products/<%= item.getImage() %>" alt="<%= item.getName() %>">
                <div class="item-details">
                    <h4><%= item.getName() %></h4>
                    <p><%= item.getBrand() %></p>
                    <div class="price">$ <%= df.format(item.getNewPrice()) %></div>
                </div>
            </div>

            <div class="cart-right">
                <div class="quantity-control">
                    <form method="post" style="margin:0;">
                        <input type="hidden" name="update" value="<%= i %>">
                        <input type="hidden" name="action" value="plus">
                        <button type="submit">+</button>
                    </form>
                    <span><%= item.getQuantity() %></span>
                    <form method="post" style="margin:0;">
                        <input type="hidden" name="update" value="<%= i %>">
                        <input type="hidden" name="action" value="minus">
                        <button type="submit">-</button>
                    </form>
                </div>
                <form method="post" style="margin:0;">
                    <input type="hidden" name="remove" value="<%= i %>">
                    <button type="submit" class="delete-btn">🗑️</button>
                </form>
            </div>
        </div>

<%
        } // end for
%>

    <div class="total-bar">
        <span>Amount Price: $ <%= df.format(total) %></span>
        <form action="payment.jsp" method="post">
            <input type="hidden" name="totalAmount" value="<%= df.format(total) %>">
            <button type="submit" class="checkout-btn">Check Out (<%= totalQty %>)</button>
        </form>
    </div>

<%
    } // end else
%>
</div>

</body>
</html>
