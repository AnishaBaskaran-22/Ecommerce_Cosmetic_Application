<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin - Add Makeup Product</title>
    <style>
        /* Reset & Base Styles */
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f2f6fc;
            line-height: 1.6;
        }

        /* ✅ Navbar */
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

        /* ✅ Container */
        .container {
            max-width: 900px;
            margin: 40px auto;
            background: #ffffff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.05);
        }

        /* ✅ Form Styling */
        form {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 25px 40px;
            border: 2px solid #DB7093;
            border-radius: 12px;
            padding: 30px;
            background-color: #fafafa;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
            font-size: 28px;
        }

        form label {
            font-weight: 600;
            color: #444;
            margin-bottom: 8px;
            display: block;
        }

        form input[type="text"],
        form input[type="number"],
        form input[type="date"],
        form input[type="file"],
        form select,
        form textarea {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 14px;
            transition: border 0.3s;
        }

        form input:focus,
        form textarea:focus,
        form select:focus {
            border-color: #1e90ff;
            outline: none;
        }

        form textarea {
            resize: vertical;
            min-height: 80px;
        }

        .optional {
            font-weight: normal;
            font-size: 12px;
            color: #888;
        }

        .full-width {
            grid-column: 1 / -1;
        }

        .btn {
            background-color:#DB7093;
            color: white;
            padding: 14px 24px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            transition: background 0.3s;
            width: 100%;
        }

        .btn:hover {
            background-color: #0d72d1;
        }

        .form-error {
            color: #b30000;
            background-color: #ffe6e6;
            border: 1px solid #ffcccc;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
            font-weight: 600;
        }

        @media (max-width: 768px) {
            form {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>

<!-- ✅ Navigation -->
<div class="navbar">
    <a href="${pageContext.request.contextPath}/admin_dashboard.jsp" class="brand">CharmHub</a>
    <div class="center-title">Makeup Products</div>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/admin_dashboard.jsp">Home</a>
        <a href="${pageContext.request.contextPath}/update_makeupproducts.jsp">Update</a>
          <a href="${pageContext.request.contextPath}/delete_makeupproducts.jsp">Delete</a>
    </div>
</div>

<!-- ✅ Form Container -->
<div class="container">
  
    <% String duplicateMsg = (String) request.getAttribute("duplicateMessage"); %>
    <% if (duplicateMsg != null) { %>
        <div class="form-error"><%= duplicateMsg %></div>
    <% } %>

    <form action="${pageContext.request.contextPath}/AddMakeupProductServlet" method="post" enctype="multipart/form-data">
        <!-- 1. Basic Info -->
        <div style="display: contents;">
    <div>
        <label>Category:</label>
        <input type="text" name="category" value="Makeup Product" readonly>
    </div>

    <div>
        <label>Subcategory:</label>
        <input type="text" name="subcategory" placeholder="e.g.Eyeliner,Lipstick" required>
    </div>
</div>

        <div>
            <label>Brand:</label>
            <input type="text" name="brand" required>
        </div>

        <div>
            <label>Product Name:</label>
            <input type="text" name="name" required>
        </div>

        <!-- 2. Dates -->
        <div>
            <label>Manufacturing Date:</label>
            <input type="date" name="mfg_date">
        </div>

        <div>
            <label>Expiry Date:</label>
            <input type="date" name="expiry_date">
        </div>

        <!-- 3. Price & Stock -->
        <div>
            <label>Price:</label>
            <input type="number" name="price" step="0.01" required>
        </div>

        <div>
            <label>Stock Quantity:</label>
            <input type="number" name="stock" required>
        </div>

        <!-- 4. Target Group -->
        <div>
            <label>Target Group:</label>
            <select name="target_group">
                <option value="">--Select--</option>
                <option>Women</option>
                <option>Men</option>
                <option>Unisex</option>
                <option>Teens</option>
            </select>
        </div>

        <div>
            <label>Skin Type:</label>
            <select name="skin_type">
                <option value="">--Select--</option>
                <option>Oily</option>
                <option>Dry</option>
                <option>Combination</option>
                <option>Sensitive</option>
                <option>All Types</option>
            </select>
        </div>

        <!-- 5. Optional Fields -->
        <div>
            <label>Color: <span class="optional">(Optional)</span></label>
            <input type="text" name="color" placeholder="e.g. Red, Nude, Peach, Shade 101">
        </div>

        <div class="full-width">
            <label>Ingredients: <span class="optional">(Optional)</span></label>
            <textarea name="ingredients" placeholder="e.g. Vitamin E, Shea Butter, Hyaluronic Acid"></textarea>
        </div>

        <div>
            <label>Discount / Offer: <span class="optional">(Optional)</span></label>
            <input type="text" name="discount" placeholder="e.g. 10%, Buy 1 Get 1">
        </div>

        <!-- 6. Product Image -->
        <div>
            <label>Product Image:</label>
            <input type="file" name="image" accept="image/*" required>
        </div>

        <!-- 7. Submit Button -->
        <div class="full-width">
            <button type="submit" class="btn">Add Product</button>
        </div>
    </form>
</div>

</body>
</html>
