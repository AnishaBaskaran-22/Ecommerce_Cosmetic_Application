<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin - View Skin Products</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI', Arial, sans-serif; }

        body {
            background:white; /* ✅ Plum pink background */
        }

        /* ✅ Transparent Top Navigation Bar */
        .topbar {
            position: fixed;
            top:0;
            left:0;
            right:0;
            height:65px;
            background-color: rgba(219, 112, 147, 0.6); /* Transparent plum pink */
            display:flex;
            align-items:center;
            justify-content: space-between;
            padding:0 25px;
            font-size:22px;
            color:#fff;
            backdrop-filter: blur(10px);
            z-index:1000;
            box-shadow:0 2px 6px rgba(0,0,0,0.15);
        }

        .logo {
            font-size:26px;
            font-weight:bold;
            letter-spacing:1px;
        }

        .nav-links {
            display:flex;
            gap:20px;
        }

        .nav-links a {
            text-decoration:none;
            color:#fff;
            font-size:16px;
            font-weight:500;
            padding:6px 12px;
            border-radius:6px;
            transition:0.3s;
        }

        .nav-links a:hover {
            background:rgba(255,255,255,0.2);
        }

        .container {
            width:95%;
            margin:100px auto 30px auto; /* ✅ push down to leave space for topbar */
            background:rgba(255,255,255,0.95); /* white with slight transparency */
            padding:25px;
            border-radius:12px;
            box-shadow:0 6px 16px rgba(0,0,0,0.2);
        }

        h2 {
            text-align:center;
            margin-bottom:25px;
            color:#DB7093;
            font-size:28px;
            font-weight:700;
        }

        /* ✅ Styled Table */
        table {
            width:100%;
            border-collapse: collapse;
            border-radius:10px;
            overflow:hidden;
        }

        th, td {
            padding:14px;
            text-align:center;
        }

        th {
            background:#DB7093;  /* theme color header */
            color:white;
            font-size:15px;
        }

        tr:nth-child(even) { background:#fce4ec; } /* light pink row */
        tr:nth-child(odd) { background:#fff; }

        tr:hover { background:#f8bbd0; transition:0.3s; } /* hover effect */

        a.btn {
            padding:6px 12px;
            border-radius:6px;
            text-decoration:none;
            color:white;
            font-size:14px;
        }

      

        img {
            max-width:60px;
            max-height:60px;
            border-radius:6px;
            border:2px solid #DB7093;
        }
    </style>
</head>
<body>

    <!-- ✅ Top Navigation Bar -->
  <div class="topbar">
    <div class="logo">CharmHuB</div>
    <div class="nav-links">
        <a href="admin_dashboard.jsp">Home</a>
        <a href="add_skinproducts.jsp">Add Products</a>
        <a href="update_skinproducts.jsp">Update Stock</a>
        <a href="delete_skinproducts.jsp">Delete Products</a>
        <a href="view_hairproducts.jsp">Hair Products</a>
        <a href="view_makeupproducts.jsp">Makeup Products</a>
    </div>
</div>
  
<div class="container">
    <h2>Skin Products List</h2>

    <!-- 🔍 Search & Filter Section -->
    <div style="margin-bottom: 20px; display:flex; flex-wrap: wrap; gap: 15px; align-items: center;">
        <!-- Search Bar -->
        <input type="text" id="searchInput" placeholder="Search by brand or name..." 
               style="flex:1; padding:10px 14px; border:1px solid #ccc; border-radius:6px; font-size:14px;">

        <!-- Price Filter -->
<select id="priceFilter" style="padding:10px; border-radius:6px; font-size:14px;">
    <option value="">All Prices</option>
    <option value="budget">Budget Friendly (₹0–₹500)</option>
    <option value="midrange">Mid Range (₹501–₹2000)</option>
    <option value="premium">Premium (₹2001–₹5000)</option>
    <option value="luxury">Luxury (₹5000+)</option>
</select>
        <!-- Skin Type Filter -->
        <select id="skinTypeFilter" style="padding:10px; border-radius:6px; font-size:14px;">
            <option value="">All Skin Types</option>
            <option value="Dry">Dry</option>
            <option value="Oily">Oily</option>
            <option value="Combination">Combination</option>
            <option value="Sensitive">Sensitive</option>
            <option value="Normal">Normal</option>
        </select>

        <!-- Target Group Filter -->
        <select id="targetGroupFilter" style="padding:10px; border-radius:6px; font-size:14px;">
            <option value="">All Groups</option>
            <option value="Men">Men</option>
            <option value="Women">Women</option>
            <option value="Unisex">Unisex</option>
            <option value="Teens">Teens</option>
        </select>

        <!-- Ingredient Filter -->
        <input type="text" id="ingredientFilter" placeholder="Filter by ingredient (e.g., Aloe, Vitamin C)" 
               style="flex:1; padding:10px 14px; border:1px solid #ccc; border-radius:6px; font-size:14px;">
    </div>

    <!-- 🔽 Product Table -->
    <table id="productTable">
        <tr>
            <th>ID</th>
            <th>Sub Category</th>
            <th>Brand</th>
            <th>Name</th>
            <th>Price</th>
            <th>Stock</th>
            <th>Target Group</th>
            <th>Skin Type</th>
            <th>Ingredients</th>
            <th>Discount</th>
            <th>Image</th>
                    </tr>

        <% 
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/charmhub","root","rudra");
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM skin_products ORDER BY id DESC");

                while(rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
             <td><%= rs.getString("subcategory") %></td>
            <td><%= rs.getString("brand") %></td>
            <td><%= rs.getString("name") %></td>
            <td>₹<%= rs.getDouble("price") %></td>
            <td><%= rs.getInt("stock") %></td>
            <td><%= rs.getString("target_group") %></td>
            <td><%= rs.getString("skin_type") %></td>
            <td><%= rs.getString("ingredients") %></td>
            <td><%= rs.getString("discount") %></td>
            <td>
                <img src="images/products/<%=rs.getString("image")  %>" alt="<%="Product image" %>">
            </td>
        
        </tr>
        <% 
                }
                conn.close();
            } catch(Exception e) {
                out.println("<tr><td colspan='11'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        const searchInput = document.getElementById("searchInput");
        const priceFilter = document.getElementById("priceFilter");
        const skinTypeFilter = document.getElementById("skinTypeFilter");
        const targetGroupFilter = document.getElementById("targetGroupFilter");
        const ingredientFilter = document.getElementById("ingredientFilter");

        const table = document.getElementById("productTable");
        const rows = table.getElementsByTagName("tr");

        // ✅ Reset all filters when page loads
        searchInput.value = "";
        priceFilter.selectedIndex = 0;
        skinTypeFilter.selectedIndex = 0;
        targetGroupFilter.selectedIndex = 0;
        ingredientFilter.value = "";

        function filterTable() {
            const searchValue = searchInput.value.toLowerCase();
            const priceVal = priceFilter.value;
            const skinTypeVal = skinTypeFilter.value.toLowerCase();
            const targetGroupVal = targetGroupFilter.value.toLowerCase();
            const ingredientVal = ingredientFilter.value.toLowerCase();

            for (let i = 1; i < rows.length; i++) {
                const cells = rows[i].getElementsByTagName("td");
                const brand = cells[1].textContent.toLowerCase();
                const name = cells[2].textContent.toLowerCase();
                const price = parseFloat(cells[3].textContent.replace("₹", ""));
                const targetGroup = cells[5].textContent.toLowerCase();
                const skinType = cells[6].textContent.toLowerCase();
                const ingredients = cells[7].textContent.toLowerCase();

                let matches = [];

                // Search match
                if (searchValue && (brand.includes(searchValue) || name.includes(searchValue))) {
                    matches.push(true);
                }

                // Price match
                if (priceVal) {
                    if (priceVal === "budget" && price >= 0 && price <= 500) matches.push(true);
                    else if (priceVal === "midrange" && price >= 501 && price <= 2000) matches.push(true);
                    else if (priceVal === "premium" && price >= 2001 && price <= 5000) matches.push(true);
                    else if (priceVal === "luxury" && price > 5000) matches.push(true);
                }

                // Skin type match
                if (skinTypeVal && skinType.includes(skinTypeVal)) {
                    matches.push(true);
                }

                // Target group match
                if (targetGroupVal && targetGroup.includes(targetGroupVal)) {
                    matches.push(true);
                }

                // Ingredient match
                if (ingredientVal) {
                    const words = ingredientVal.split(/[\s,]+/);
                    const match = words.some(word => ingredients.includes(word.trim()));
                    if (match) matches.push(true);
                }

                // Show row if any filter matched OR if no filters are applied
                if (matches.length > 0) {
                    rows[i].style.display = "";
                } else if (
                    !searchValue && !priceVal && !skinTypeVal && !targetGroupVal && !ingredientVal
                ) {
                    rows[i].style.display = "";
                } else {
                    rows[i].style.display = "none";
                }
            }
        }

        // ✅ Attach filter events
        searchInput.addEventListener("input", filterTable);
        priceFilter.addEventListener("change", filterTable);
        skinTypeFilter.addEventListener("change", filterTable);
        targetGroupFilter.addEventListener("change", filterTable);
        ingredientFilter.addEventListener("input", filterTable);
    });
</script>


</body>
</html>
