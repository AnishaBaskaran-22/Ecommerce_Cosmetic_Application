<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // DB config
    String DB_URL = "jdbc:mysql://localhost:3306/charmhub";
    String DB_USER = "root";
    String DB_PASS = "rudra";

    String msg = request.getParameter("msg");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Update Skin Product Stock</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f2f6fc; margin: 0; padding: 0; color: #3D1F30; }
        h2 { text-align: center; color: #B35676; margin: 20px 0; font-size: 28px; }
        .navbar { background-color: #DB7093; color: white; padding: 16px 30px;
                  display: flex; justify-content: space-between; align-items: center; position: relative; }
        .navbar .brand { font-size: 24px; font-weight: bold; color: #fff; text-decoration: none; }
        .navbar .center-title { position: absolute; left: 50%; transform: translateX(-50%); font-size: 20px; font-weight: 600; }
        .navbar .nav-links a { color: #fff; text-decoration: none; font-size: 16px; padding: 8px 16px; border-radius: 4px; }
        .navbar .nav-links a:hover { background: #374151; }
        .message { text-align: center; margin: 10px auto; color: green; font-weight: bold; }
        .container { width: 95%; margin: 20px auto; background: #ffffff; padding: 20px; border-radius: 12px;
                     box-shadow: 0 8px 20px rgba(219, 112, 147, 0.1); }
        table { width: 100%; border-collapse: collapse; background: white; margin-top: 20px;
                box-shadow: 0 0 15px rgba(219, 112, 147, 0.15); }
        th, td { padding: 12px; text-align: center; border-bottom: 1px solid #F4C4D3; }
        th { background-color: #F7A8BA; color: #521931; }
        tr:hover { background-color: #FFD3E0; }
        input[type="number"] { width: 80px; padding: 6px; }
        input[type="submit"] { background-color: #DB7093; color: white; border: none;
                               padding: 6px 12px; border-radius: 4px; cursor: pointer; }
        input[type="submit"]:hover { background-color: #c35a84; }
    </style>
</head>
<body>
<!-- ✅ Navbar -->
<div class="navbar">
    <a href="${pageContext.request.contextPath}/admin_dashboard.jsp" class="brand">CharmHub</a>
    <div class="center-title">Update Skin Products Stock</div>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/admin_dashboard.jsp">Home</a>
        <a href="${pageContext.request.contextPath}/view_skinproducts.jsp">View Products</a>
        <a href="${pageContext.request.contextPath}/add_skinproducts.jsp">Add Products</a>
        <a href="${pageContext.request.contextPath}/delete_skinproducts.jsp">Delete</a>
    </div>
</div>

<div class="container">

   <% if (msg != null && !msg.trim().isEmpty()) { %>
    <div class="message" id="statusMsg"><%= msg %></div>
    <script>
        setTimeout(() => {
            const el = document.getElementById("statusMsg");
            if (el) el.style.display = "none";
        }, 3000);
    </script>
   <% } %>

    <!-- 🔍 Search & Filter Section (CLIENT-SIDE) -->
    <div style="margin-bottom: 20px; display:flex; flex-wrap: wrap; gap: 15px; align-items: center;">
        <input type="text" id="searchInput" placeholder="Search by brand or name..." 
               style="flex:1; padding:10px 14px; border:1px solid #ccc; border-radius:6px; font-size:14px;">

        <select id="priceFilter" style="padding:10px; border-radius:6px; font-size:14px;">
            <option value="">All Prices</option>
            <option value="budget">Budget Friendly (₹0–₹500)</option>
            <option value="midrange">Mid Range (₹501–₹2000)</option>
            <option value="premium">Premium (₹2001–₹5000)</option>
            <option value="luxury">Luxury (₹5000+)</option>
        </select>

        <select id="skinTypeFilter" style="padding:10px; border-radius:6px; font-size:14px;">
            <option value="">All Skin Types</option>
            <option value="Normal">Normal</option>
            <option value="Dry">Dry</option>
            <option value="Oily">Oily</option>
            <option value="Sensitive">Sensitive</option>
            <option value="Combination">Combination</option>
            <option value="All Types">All Types</option>
        </select>

        <select id="targetGroupFilter" style="padding:10px; border-radius:6px; font-size:14px;">
            <option value="">All Groups</option>
            <option value="Men">Men</option>
            <option value="Women">Women</option>
            <option value="Unisex">Unisex</option>
            <option value="Kids">Kids</option>
        </select>
    </div>

    <!-- ✅ Table with Products -->
    <table id="productTable">
        <tr>
            <th>ID</th>
            <th>Brand</th>
            <th>Name</th>
            <th>Target Group</th>
            <th>Skin Type</th>
            <th>Price</th>
            <th>Current Stock</th>
            <th>Add Stock</th>
            <th>Update</th>
        </tr>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

                String query = "SELECT id, brand, name, target_group, skin_type, price, stock FROM skin_products ORDER BY id DESC";
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(query);

                boolean found = false;
                while(rs.next()) {
                    found = true;
        %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("brand") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("target_group") %></td>
                <td><%= rs.getString("skin_type") %></td>
                <td>₹<%= rs.getDouble("price") %></td>
                <td><%= rs.getInt("stock") %></td>
                <td>
                    <form method="post" action="UpdateSkinProductServlet" style="display:inline;">
                        <input type="number" name="addedStock" min="1" required>
                        <input type="hidden" name="productId" value="<%= rs.getInt("id") %>">
                </td>
                <td>
                        <input type="submit" value="Update">
                    </form>
                </td>
            </tr>
        <%
                }
                if (!found) {
                    out.println("<tr><td colspan='9' style='text-align:center; color:#B35676;'>No products found.</td></tr>");
                }
                conn.close();
            } catch(Exception e) {
                out.println("<tr><td colspan='9' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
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

    const table = document.getElementById("productTable");
    const rows = table.getElementsByTagName("tr");

    function filterTable() {
        const searchValue = searchInput.value.toLowerCase();
        const priceVal = priceFilter.value;
        const skinTypeVal = skinTypeFilter.value.toLowerCase();
        const targetGroupVal = targetGroupFilter.value.toLowerCase();

        for (let i = 1; i < rows.length; i++) {
            const cells = rows[i].getElementsByTagName("td");
            const brand = cells[1].textContent.toLowerCase();
            const name = cells[2].textContent.toLowerCase();
            const targetGroup = cells[3].textContent.toLowerCase();
            const skinType = cells[4].textContent.toLowerCase();
            const price = parseFloat(cells[5].textContent.replace("₹", ""));

            let show = true;

            // Search by brand or name
            if (searchValue && !(brand.includes(searchValue) || name.includes(searchValue))) show = false;

            // Price filter
            if (show && priceVal) {
                if (priceVal === "budget" && !(price >= 0 && price <= 500)) show = false;
                else if (priceVal === "midrange" && !(price >= 501 && price <= 2000)) show = false;
                else if (priceVal === "premium" && !(price >= 2001 && price <= 5000)) show = false;
                else if (priceVal === "luxury" && !(price > 5000)) show = false;
            }

            // Skin Type filter
            if (show && skinTypeFilter.value && skinTypeFilter.value !== "" && !skinType.includes(skinTypeVal)) show = false;

            // Target Group filter
            if (show && targetGroupFilter.value && targetGroupFilter.value !== "" && !targetGroup.includes(targetGroupVal)) show = false;

            rows[i].style.display = show ? "" : "none";
        }
    }

    searchInput.addEventListener("input", filterTable);
    priceFilter.addEventListener("change", filterTable);
    skinTypeFilter.addEventListener("change", filterTable);
    targetGroupFilter.addEventListener("change", filterTable);

    // Reset all filters on load
    searchInput.value = "";
    priceFilter.selectedIndex = 0;
    skinTypeFilter.selectedIndex = 0;
    targetGroupFilter.selectedIndex = 0;
});
</script>
</body>
</html>
