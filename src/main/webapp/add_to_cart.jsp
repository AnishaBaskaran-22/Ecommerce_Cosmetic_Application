<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Product Details - CharmHub</title>
    <style>
    body {
    background-image: url("images/cart.jpeg");
    background-size: cover;       /* makes it fill the screen */
    background-repeat: no-repeat; /* prevents tiling */
    background-attachment: fixed; /* keeps it fixed when scrolling */
}
    
        body { 
            font-family: Arial, sans-serif; 
            margin: 0; 
            background: #f9f9f9;
        }
        /* Navigation bar */
        .navbar {
            background-color: #DB7093;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: white;
        }
        .navbar h1 {
            margin: 0;
            font-size: 24px;
            font-weight: bold;
        }
        .navbar a {
            color: white;
            text-decoration: none;
            font-size: 16px;
            font-weight: bold;
        }
        .navbar a:hover {
            text-decoration: underline;
        }

        /* Container */
        .container {
            max-width: 600px; 
            margin: 40px auto; 
            border: 1px solid #ddd; 
            border-radius: 10px; 
            padding: 20px; 
            background: white;
            box-shadow: 0px 2px 8px rgba(0,0,0,0.2);
            text-align: center;
        }
        .product-img { 
            width: 300px; 
            height: auto; 
            border-radius: 8px; 
            margin-bottom: 20px;
        }
        .details { 
            text-align: center; 
        }
        .details p {
            margin: 8px 0;
            font-size: 15px;
        }
        .price-old { 
            text-decoration: line-through; 
            color: gray; 
            margin-right: 10px;
        }
        .price-new { 
            color: red; 
            font-weight: bold; 
            font-size: 20px; 
        }
        .btn {
            margin-top: 15px;
            padding: 12px 25px; 
            background: #ff4081; 
            color: #fff;
            border: none; 
            border-radius: 5px; 
            cursor: pointer;
            font-size: 16px;
        }
        .btn:hover { background: #e73370; }
    </style>
</head>
<body>

    <!-- Navigation Bar -->
    <div class="navbar">
        <h1>CharmHub</h1>
        <a href="customer_dashboard.jsp">Home</a>
    </div>

    <div class="container">
        <%
            String id = request.getParameter("id");
            String table = request.getParameter("table");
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
                    String name = rs.getString("name");
                    String brand = rs.getString("brand");
                    String category = rs.getString("category");
                    String subcategory = rs.getString("subcategory");
                    String targetGroup = rs.getString("target_group");
                    String ingredients = rs.getString("ingredients");
                    String image = rs.getString("image");
                    double price = rs.getDouble("price");
                    
                    String discountStr = rs.getString("discount");
                    int discount = 0;

                    if (discountStr != null) {
                        discountStr = discountStr.replaceAll("[^0-9]", ""); 
                        if (!discountStr.isEmpty()) {
                            discount = Integer.parseInt(discountStr);
                        }
                    }

                    double newPrice = price;
                    if (discount > 0) {
                        newPrice = price - (price * discount / 100.0);
                    }
        %>
                    <img src="images/products/<%= image %>" class="product-img" alt="<%= name %>">

                    <div class="details">
                        <h2><%= name %></h2>
                        <p><b>Brand:</b> <%= brand %></p>
                        <p><b>Category:</b> <%= subcategory %></p>
                        <p><b>Target Group:</b> <%= targetGroup %></p>
                        
                        <p><b>Ingredients:</b> <%= ingredients %></p>
                        <p>
                            <% if (discount > 0) { %>
                                <span class="price-old">Rs.<%= price %></span>
                                <span class="price-new">Rs.<%= newPrice %></span>
                                (<%= discount %>% OFF)
                            <% } else { %>
                                <span class="price-new">Rs.<%= price %></span>
                            <% } %>
                        </p>
                        <form action="cart.jsp" method="post">
                            <input type="hidden" name="id" value="<%= id %>">
                            <input type="hidden" name="table" value="<%= table %>">
                            <button type="submit" class="btn">Add to Cart</button>
                        </form>
                    </div>
        <%
                } else {
                    out.println("<p>Product not found.</p>");
                }
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            } finally {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            }
        %>
    </div>
</body>
</html>
