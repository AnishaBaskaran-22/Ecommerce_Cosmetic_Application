<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>CharmHub Products</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; padding: 0; background-color: #f9f9f9; }

       

        /* Filter row */
        .filters {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            padding: 15px;
            background: #fff;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .filters input, .filters select, .filters button {
            padding: 8px;
            font-size: 14px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        .filters button {
            background-color:#DB7093;
            color: white;
            border: none;
            cursor: pointer;
        }
        .filters button:hover {
            background-color: #45a049;
        }

        /* Product grid */
        .container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 20px;
            padding: 20px;
        }
         /* Navbar */
.navbar {
    background-color: #DB7093;
    color: white;
    padding: 15px 30px;
    font-size: 22px;
    font-weight: bold;
    box-shadow: 0 2px 5px rgba(0,0,0,0.2);
    display: flex;               /* enable flexbox */
    justify-content: space-between; /* space between left and right */
    align-items: center;         /* vertical alignment */
}

/* Navigation links */
.nav-links {
    display: flex;
    gap: 15px; /* spacing between links */
}

.navbar .nav-links a {
    color: #fff;
    text-decoration: none;
    font-size: 16px;
    padding: 8px 16px;
    border-radius: 4px;
}
.navbar .nav-links a:hover {
    background: #374151;
}
         
        .product:hover { transform: scale(1.05); }
        .product img {
            max-width: 200px; max-height: 200px;
            border-radius: 8px; margin-bottom: 10px;
        }
        .product h3 { margin: 10px 0 5px; font-size: 18px; color: #333; }
        .product p { margin: 5px 0; font-size: 14px; color: #555; }
        .price-old { text-decoration: line-through; color: #999; font-size: 14px; }
        .price-new { font-weight: bold; font-size: 16px; color: #e60000; }
        .discount-label { color: green; font-size: 13px; font-weight: bold; }
        
        
        
        
        
  .slider {
    width: 100vw;         /* Full viewport width */
    max-height: 350px;
    overflow: hidden;
    position: relative;
    left: 50%;
    right: 50%;
    margin-left: -50vw;   /* Center by shifting half width to the left */
    margin-right: -50vw;  /* Remove default body padding/margins */
    background: #f5f5f5;
    border-radius: 10px;
}

.slides {
    display: flex;
    width: 1000%;         /* 10 images */
    animation: slide 50s infinite;
}

.slides img {
    width: 10vw;          /* 10 images in 100vw viewport: 10vw each */
    min-width: 100vw;     /* Ensure each image fills viewport area */
    height: 350px;
    object-fit: cover;
    flex-shrink: 0;
}

@keyframes slide {
    0%,8%   { transform: translateX(0vw); }
    10%,18% { transform: translateX(-100vw); }
    20%,28% { transform: translateX(-200vw); }
    30%,38% { transform: translateX(-300vw); }
    40%,48% { transform: translateX(-400vw); }
    50%,58% { transform: translateX(-500vw); }
    60%,68% { transform: translateX(-600vw); }
    70%,78% { transform: translateX(-700vw); }
    80%,88% { transform: translateX(-800vw); }
    90%,98% { transform: translateX(-900vw); }
    100%    { transform: translateX(0vw); }
}
  
        
    </style>
</head>
<body>
<div class="navbar">
    CharmHub
    <div class="nav-links">
        <a href="cart.jsp">My Cart</a>
        <a href="myorderspage.jsp">My Orders</a>
         <a href="feedback.jsp">Feedback</a>
    </div>
</div>

    

    <!-- Filters -->
    <form method="get" class="filters">
        <input type="text" name="search" placeholder="Search by Brand or Product">
        <select name="category">
            <option value="">All Categories</option>
            <option value="hair">Hair Care</option>
            <option value="skin">Skin Care</option>
            <option value="makeup">Makeup</option>
        </select>
        <input type="text" name="subcategory" placeholder="Subcategory (e.g., Serum, Lipstick)">
        <select name="target_group">
            <option value="">All Target Groups</option>
            <option value="women">Women</option>
            <option value="men">Men</option>
            <option value="unisex">Unisex</option>
            <option value="kids">Kids</option>
        </select>
        <select name="price_range">
            <option value="">All Prices</option>
            <option value="budget">Budget Friendly (₹0–₹500)</option>
            <option value="midrange">Mid Range (₹501–₹2000)</option>
            <option value="premium">Premium (₹2001–₹5000)</option>
            <option value="luxury">Luxury (₹5000+)</option>
        </select>
        <select name="skin_type">
            <option value="">Skin Type</option>
            <option value="oily">Oily</option>
            <option value="dry">Dry</option>
            <option value="sensitive">Sensitive</option>
            <option value="normal">Normal</option>
        </select>
        <select name="hair_type">
            <option value="">Hair Type</option>
            <option value="dry">Dry</option>
            <option value="frizzy">Frizzy</option>
            <option value="damaged">Damaged</option>
            <option value="normal">Normal</option>
        </select>
        <button type="submit">Filter</button>
    </form>
    
   <div class="slider">
    <div class="slides">
        <img src="images/slider1.jpg" alt="Slide 1">
        <img src="images/slider2.webp" alt="Slide 2">
        <img src="images/slider3.webp" alt="Slide 3">
        <img src="images/slider4.webp" alt="Slide 4">
        <img src="images/SLIDER5.webp" alt="Slide 5">
       
        <img src="images/slider7.webp" alt="Slide 7">
        <img src="images/slider8.webp" alt="Slide 8">
        <img src="images/slider9.avif" alt="Slide 9">
        <img src="images/slider10.webp" alt="Slide 10">
    </div>
</div>
   
    <!-- Products -->
    <div class="container">
    <%
        Connection con = null;
        Statement st = null;
        ResultSet rs = null;

        // Collect filters
        String search = request.getParameter("search");
        String category = request.getParameter("category");
        String subcategory = request.getParameter("subcategory");
        String targetGroup = request.getParameter("target_group");
        String priceRange = request.getParameter("price_range");
        String skinType = request.getParameter("skin_type");
        String hairType = request.getParameter("hair_type");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/charmhub", "root", "rudra");
            st = con.createStatement();

            // Decide tables based on category
            String[] tables;
            if ("hair".equals(category)) {
                tables = new String[]{"hair_products"};
            } else if ("skin".equals(category)) {
                tables = new String[]{"skin_products"};
            } else if ("makeup".equals(category)) {
                tables = new String[]{"makeup_products"};
            } else {
                tables = new String[]{"hair_products","skin_products","makeup_products"};
            }

            for (String table : tables) {
                StringBuilder query = new StringBuilder("SELECT * FROM " + table + " WHERE 1=1 ");

                if (search != null && !search.isEmpty()) {
                    query.append("AND (name LIKE '%").append(search).append("%' OR brand LIKE '%").append(search).append("%') ");
                }
                if (subcategory != null && !subcategory.isEmpty()) {
                    query.append("AND subcategory LIKE '%").append(subcategory).append("%' ");
                }
                if (targetGroup != null && !targetGroup.isEmpty()) {
                    query.append("AND target_group='").append(targetGroup).append("' ");
                }
                if (skinType != null && !skinType.isEmpty() && table.equals("skin_products")) {
                    query.append("AND skin_type='").append(skinType).append("' ");
                }
                if (hairType != null && !hairType.isEmpty() && table.equals("hair_products")) {
                    query.append("AND hair_type='").append(hairType).append("' ");
                }

                // Price ranges
                if ("budget".equals(priceRange)) {
                    query.append("AND price BETWEEN 0 AND 500 ");
                } else if ("midrange".equals(priceRange)) {
                    query.append("AND price BETWEEN 501 AND 2000 ");
                } else if ("premium".equals(priceRange)) {
                    query.append("AND price BETWEEN 2001 AND 5000 ");
                } else if ("luxury".equals(priceRange)) {
                    query.append("AND price > 5000 ");
                }

                rs = st.executeQuery(query.toString());
                while (rs.next()) {
                	String name = rs.getString("name");
                    String brand = rs.getString("brand");
                    double price = rs.getDouble("price");
                    String imageFile = rs.getString("image");
                    String discountStr = rs.getString("discount");

                    double discount = 0.0;
                    if (discountStr != null) {
                        // Remove % and text like "Off"
                        discountStr = discountStr.replaceAll("[^0-9]", ""); 
                        if (!discountStr.isEmpty()) {
                            discount = Double.parseDouble(discountStr);
                        }
                    }

                    double newPrice = price;
                    if (discount > 0) {
                        newPrice = price - (price * discount / 100.0);
                    }
    %>
                   <div class="product">
    <a href="add_to_cart.jsp?id=<%= rs.getInt("id") %>&table=<%= table %>">
        <img src="images/products/<%= imageFile %>" alt="<%= name %>">
    </a>
    <h3><%= name %></h3>
    <p>Brand: <%= brand %></p>
    <p>
        <% if (discount > 0) { %>
            <span class="price-old">Rs.<%= price %></span>
            <span class="price-new">Rs.<%= newPrice %></span>
            <span class="discount-label">(<%= rs.getString("discount") %>)</span>
        <% } else { %>
            <span class="price-new">Rs.<%= price %></span>
        <% } %>
    </p>
</div>
                    
    <%
                }
            }
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        } finally {
            if (rs != null) rs.close();
            if (st != null) st.close();
            if (con != null) con.close();
        }
    %>
    </div>
</body>
</html>
