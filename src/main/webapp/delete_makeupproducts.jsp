<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*, java.util.*" %>
<%
    // DB config
    String DB_URL = "jdbc:mysql://localhost:3306/charmhub";
    String DB_USER = "root";
    String DB_PASS = "rudra";

    String message = (String) session.getAttribute("message");
    String msgType = (String) session.getAttribute("msgType");

    // Clear the message after displaying it once
    session.removeAttribute("message");
    session.removeAttribute("msgType");

    // Params from form or filters
    String brandSearch = request.getParameter("brandSearch") != null ? request.getParameter("brandSearch").trim() : "";
    String filterGender = request.getParameter("filterGender") != null ? request.getParameter("filterGender") : "";
    String filterMakeupType = request.getParameter("filterMakeupType") != null ? request.getParameter("filterMakeupType") : "";
    String expiryDate = request.getParameter("expiryDate") != null ? request.getParameter("expiryDate") : "";
%>
<!DOCTYPE html>
<html>
<head>
    <title>Delete Makeup Products - Charmhub</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f2f6fc;
            line-height: 1.6;
            color: #3D1F30;
        }

        .navbar {
            background-color: #DB7093;
            color: white;
            padding: 16px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 1000;
            position: relative;
        }

        .navbar .brand {
            font-size: 24px;
            font-weight: bold;
            color: #fff;
            text-decoration: none;
            flex: 0 0 auto;
        }

        .navbar .center-title {
            position: absolute;
            left: 50%;
            transform: translateX(-50%);
            font-size: 20px;
            font-weight: 600;
            color: #fff;
        }

        .navbar .nav-links a {
            color: #fff;
            text-decoration: none;
            font-size: 16px;
            padding: 8px 16px;
            border-radius: 4px;
            transition: background 0.3s;
        }

        .navbar .nav-links a:hover {
            background: #374151;
        }

        h2 {
            text-align: center;
            color: #B35676;
            margin-bottom: 30px;
            font-size: 32px;
            font-weight: 700;
        }







/* Modal background */
.modal {
    display: none; 
    position: fixed; 
    z-index: 9999; 
    left: 0; top: 0;
    width: 100%; height: 100%;
    background: rgba(61, 31, 48, 0.6); /* dark plum overlay */
    justify-content: center; 
    align-items: center;
}

/* Modal box */
.modal-content {
    background: #fff;
    padding: 25px 30px;
    border-radius: 12px;
    border: 2px solid #7D748C; /* plum steel border */
    text-align: center;
    width: 350px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.25);
    color: #3D1F30;
    font-weight: 600;
}

/* Buttons */
.modal-actions {
    margin-top: 20px;
    display: flex;
    justify-content: space-around;
    gap: 15px;
}

.modal-btn {
    padding: 10px 20px;
    border-radius: 8px;
    border: 2px solid #7D748C;  /* plum steel border */
    font-size: 15px;
    font-weight: bold;
    cursor: pointer;
    transition: all 0.3s ease;
}

.modal-btn.confirm {
    background: #7D748C;  /* plum steel */
    color: white;
}

.modal-btn.confirm:hover {
    background: #5E576B;
}

.modal-btn.cancel {
    background: white;
    color: #7D748C;
}

.modal-btn.cancel:hover {
    background: #F4EEF9;
}

        /* ✅ Container */
       .container {
    width: 100%;              /* Take full page width */
    margin: 20px auto;
    background: #ffffff;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(219, 112, 147, 0.1);
}
        /* ✅ Search Form */
        form.search-form {
    width: 100%;              /* Full width */
    border: 2px solid #DB7093;
    border-radius: 12px;
    padding: 20px;
    background-color: #fafafa;
    display: flex;
    flex-direction: column;
    gap: 20px;
}
.search-row {
    display: flex;
    align-items: center;   /* align items vertically centered */
    justify-content: center;
    gap: 20px;
    flex-wrap: wrap;
}


.search-row .search-fields {
    display: flex;
    gap: 30px;
    flex-wrap: wrap;
}

        .search-fields {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 30px;
            margin: 15px 0 10px;
        }

        .search-group {
            display: flex;
            flex-direction: column;
            min-width: 180px;
        }

        .search-form input[type="text"],
        .search-form select,
        .search-form input[type="date"] {
            padding: 10px 12px;
            border-radius: 8px;
            border: 1.5px solid #DB7093;
            font-size: 15px;
            color: #3D1F30;
            outline: none;
            width: 100%;
        }

        .search-form input:focus,
        .search-form select:focus {
            border-color: #B35676;
            box-shadow: 0 0 6px rgba(219, 112, 147, 0.4);
        }

       .search-form button {
    background-color: #DB7093;
    border: none;
    color: white;
    font-weight: 700;
    padding: 10px 20px;      /* match input padding */
    border-radius: 8px;
    cursor: pointer;
    font-size: 16px;
    min-width: 120px;
    height: auto;            /* let padding define height */
    line-height: 1.5;        /* keeps text centered */
}
       

        .search-form button:hover {
            background-color: #B35676;
        }

       .table-wrapper {
    width: 100%;
    margin-top: 20px;
    overflow: visible;        /* ❌ remove scroll */
}

table {
    width: 100%;              /* Stretches full width */
    border-collapse: collapse;
    border-radius: 12px;
    box-shadow: 0 0 15px rgba(219, 112, 147, 0.15);
    background: white;
    text-align: center;
}

        th, td {
            padding: 14px 18px;
            border-bottom: 1px solid #F4C4D3;
            font-weight: 500;
            color: #3D1F30;
        }

        th {
            background-color: #F7A8BA;
            color: #521931;
            font-weight: 700;
        }

        tr:hover {
            background-color: #FFD3E0;
        }

        .delete-btn {
            background-color: #C94F4F;
            border: none;
            color: white;
            padding: 8px 18px;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 700;
            font-size: 14px;
        }

        .delete-btn:hover {
            background-color: #E07373;
        }

        .message {
            position: fixed;
            top: 20px;
            left: 50%;
            transform: translateX(-50%);
            z-index: 9999;
            font-size: 16px;
            font-weight: 600;
            padding: 15px 25px;
            border-radius: 8px;
            box-shadow: 0 0 12px rgba(0, 0, 0, 0.15);
            text-align: center;
            min-width: 300px;
            max-width: 90%;
            opacity: 1;
            transition: opacity 0.5s ease-in-out;
        }

        .success {
            background-color: #6BBB5B;
            color: #ffffff;
        }

        .error {
            background-color: #D25252;
            color: #ffffff;
        }

        .message.hide {
            opacity: 0;
            pointer-events: none;
        }
    </style>
</head>
<body>

<div class="navbar">
    <a href="${pageContext.request.contextPath}/admin_dashboard.jsp" class="brand">CharmHub</a>
    <div class="center-title">Delete Products</div>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/admin_dashboard.jsp">Home</a>
         <a href="${pageContext.request.contextPath}/view_makeupproducts.jsp">View Products</a>
        <a href="${pageContext.request.contextPath}/update_makeupproducts.jsp">Update</a>
        <a href="${pageContext.request.contextPath}/add_makeupproducts.jsp">Add Products</a>
    </div>
</div>

<div class="container">
   

    <% if (message != null) { %>
        <div class="message <%= msgType %>"><%= message %></div>
    <% } %>

    <!-- ✅ Search & Results Form -->
    <form class="search-form" method="get" action="delete_makeupproducts.jsp" autocomplete="off">
        <!-- Filters -->
        <div class="search-fields">
            <div class="search-group">
                <label for="brandSearch">Brand:</label>
                <input type="text" id="brandSearch" name="brandSearch"
                       placeholder="Enter brand name" value="<%= brandSearch %>">
            </div>

            <div class="search-group">
                <label for="filterGender">Filter by Gender:</label>
                <select id="filterGender" name="filterGender">
                    <option value="">All</option>
                    <option value="Men" <%= "Men".equals(filterGender) ? "selected" : "" %>>Men</option>
                    <option value="Women" <%= "Women".equals(filterGender) ? "selected" : "" %>>Women</option>
                    <option value="Unisex" <%= "Unisex".equals(filterGender) ? "selected" : "" %>>Unisex</option>
                </select>
            </div>

            <div class="search-group">
                <label for="filterMakeupType">Filter by Skin Type:</label>
                <select id="filterMakeupType" name="filterMakeupType">
                    <option value="">All</option>
                    <option value="Frizzy" <%= "Oily".equals(filterMakeupType) ? "selected" : "" %>>Oily</option>
                    <option value="Dry" <%= "Dry".equals(filterMakeupType) ? "selected" : "" %>>Dry</option>
                    <option value="Combination" <%= "Combination".equals(filterMakeupType) ? "selected" : "" %>>Combination</option>
                    <option value="Normal" <%= "Normal".equals(filterMakeupType) ? "selected" : "" %>>Normal</option>
                </select>
            </div>

            <div class="search-group">
                <label for="expiryDate">Expiry Before:</label>
                <input type="date" id="expiryDate" name="expiryDate"
                       value="<%= expiryDate %>">
            </div>

            <button type="submit">Search</button>
        </div>

        <!-- Results Table -->
        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Category</th>
                        <th>Brand</th>
                        <th>Name</th>
                        <th>Mfg Date</th>
                        <th>Expiry Date</th>
                        <th>Price</th>
                        <th>Target Group</th>
                        <th>Skin Type</th>
                        <th>Stock</th>
                        <th>Discount</th>
                        <th>Delete</th>
                    </tr>
                </thead>
                <tbody>
                <%
                if (!brandSearch.isEmpty() || !filterGender.isEmpty() || !filterMakeupType.isEmpty() || !expiryDate.isEmpty()) {
                    Connection conn = null;
                    PreparedStatement ps = null;
                    ResultSet rs = null;
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

                        StringBuilder query = new StringBuilder("SELECT * FROM makeup_products WHERE 1=1");
                        List<String> params = new ArrayList<>();

                        if (!brandSearch.isEmpty()) {
                            query.append(" AND brand LIKE ?");
                            params.add("%" + brandSearch + "%");
                        }
                        if (!filterGender.isEmpty()) {
                            query.append(" AND target_group = ?");
                            params.add(filterGender);
                        }
                        if (!filterMakeupType.isEmpty()) {
                            query.append(" AND skin_type = ?");
                            params.add(filterMakeupType);
                        }
                        if (!expiryDate.isEmpty()) {
                            query.append(" AND expiry_date <= ?");
                            params.add(expiryDate);
                        }

                        query.append(" ORDER BY id ASC");
                        ps = conn.prepareStatement(query.toString());

                        for (int i = 0; i < params.size(); i++) {
                            ps.setString(i + 1, params.get(i));
                        }

                        rs = ps.executeQuery();
                        boolean foundAny = false;
                        while (rs.next()) {
                            foundAny = true;
                %>
                            <tr>
                                <td><%= rs.getInt("id") %></td>
                                <td><%= rs.getString("category") %></td>
                                <td><%= rs.getString("brand") %></td>
                                <td><%= rs.getString("name") %></td>
                                <td><%= rs.getString("mfg_date") %></td>
                                <td><%= rs.getString("expiry_date") %></td>
                                <td><%= rs.getDouble("price") %></td>
                                <td><%= rs.getString("target_group") %></td>
                                <td><%= rs.getString("skin_type") %></td>
                                <td><%= rs.getInt("stock") %></td>
                                <td><%= rs.getString("discount") %></td>
                                <td>
                                    <button type="button" class="delete-btn" onclick="submitDelete(<%= rs.getInt("id") %>)">
                                        Delete
                                    </button>
                                </td>
                            </tr>
                <%
                        }
                        if (!foundAny && message == null) {
                %>
                            <tr><td colspan="12" style="text-align:center; color:#B35676; font-weight:600;">No products found.</td></tr>
                <%
                        }
                    } catch (Exception e) {
                        out.println("<tr><td colspan='12' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
                    } finally {
                        if (rs != null) try { rs.close(); } catch (Exception ignored) {}
                        if (ps != null) try { ps.close(); } catch (Exception ignored) {}
                        if (conn != null) try { conn.close(); } catch (Exception ignored) {}
                    }
                } else {
                %>
                    <tr><td colspan="12" style="text-align:center; color:#B35676; font-weight:600;">
                        Please enter at least one filter to search products.
                    </td></tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </form>
</div>

<script>
let productToDelete = null;

// Open modal
function submitDelete(productId) {
    productToDelete = productId;
    document.getElementById("deleteModal").style.display = "flex";
}

window.addEventListener("DOMContentLoaded", () => {
    // Yes Delete
    document.getElementById("confirmDeleteBtn").addEventListener("click", () => {
        if (productToDelete) {
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = '<%= request.getContextPath() %>/DeleteMakeupProductServlet';


            // send product ID
            const idInput = document.createElement('input');
            idInput.type = 'hidden';
            idInput.name = 'productId';
            idInput.value = productToDelete;
            form.appendChild(idInput);

            // preserve filters
            const params = {
                brandSearch: '<%= brandSearch %>',
                filterGender: '<%= filterGender %>',
                filterMakeupType: '<%= filterMakeupType %>',
                expiryDate: '<%= expiryDate %>'
            };

            Object.keys(params).forEach(field => {
                const input = document.createElement('input');
                input.type = 'hidden';
                input.name = field;
                input.value = params[field];
                form.appendChild(input);
            });

            document.body.appendChild(form);
            form.submit();
        }
    });

    // Cancel Delete
    document.getElementById("cancelDeleteBtn").addEventListener("click", () => {
        document.getElementById("deleteModal").style.display = "none";
        productToDelete = null;
    });

    // Auto-hide message after 4s
    const alertBox = document.querySelector('.message');
    if (alertBox) {
        setTimeout(() => {
            alertBox.classList.add('hide');
        }, 4000);
    }
});
</script>

<!-- Custom Delete Confirmation Modal -->
<div id="deleteModal" class="modal">
    <div class="modal-content">
        <p>Are you sure you want to delete this product?</p>
        <div class="modal-actions">
            <button id="confirmDeleteBtn" class="modal-btn confirm">Delete</button>
            <button id="cancelDeleteBtn" class="modal-btn cancel">Cancel</button>
        </div>
    </div>
</div>


</body>
</html>
