<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>
<%
    // Check if admin is logged in
    String adminName = (String) session.getAttribute("adminName");
    String adminId = (String) session.getAttribute("adminId");
    if(adminName == null || adminId == null) {
        response.sendRedirect("admin_login.jsp"); // redirect if not logged in
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - CharmHuB</title>
    <style>
        * {margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI', sans-serif;}
       body {
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', sans-serif;
    background-color: #f4f4f9;
    min-height: 100vh;
    display: block;         /* ✅ remove flex so body scrolls */
    overflow-y: auto;       /* ✅ enable page scrolling */
}

/* Sidebar */
.sidebar {
    width: 250px;
    background-color: #DB7093;
    color: #fff;
    display: flex;
    flex-direction: column;
    padding: 80px 20px 20px 20px;
    position: fixed;
    top: 0;
    left: 0;
    height: 100%;
    overflow-y: auto;       /* ✅ sidebar scroll */
}

/* Main content */
.main-content {
    margin-left: 250px;     /* leave space for sidebar */
    padding: 80px 20px 20px 20px;
    min-height: 100vh;
    overflow-y: auto;       /* ✅ content scrolls independently if needed */
}
    .offers-brands-section {
    padding: 40px 10px;
    background: #fff;
    border-radius: 15px;
    box-shadow: 0 2px 12px rgba(219,112,147,0.10);
    margin-top: 30px;
}

.brands-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 35px;
    justify-items: center;
    align-items: stretch;
    margin-top: 10px;
}

.brand-card {
    background: #f8e7ef;
    border-radius: 12px;
    padding: 18px;
    box-shadow: 0 1px 6px rgba(219,112,147,0.08);
    text-align: center;
    transition: transform 0.2s, box-shadow 0.2s;
}

.brand-card:hover {
    transform: translateY(-4px) scale(1.03);
    box-shadow: 0 6px 18px rgba(219,112,147,0.16);
}

.brand-card img {
    width: 70px;
    height: 70px;
    object-fit: contain;
    border-radius: 8px;
    margin-bottom: 12px;
    background: #fff;
    box-shadow: 0 1px 4px rgba(0,0,0,0.03);
}

.brand-card h3 {
    color: #C080C0;
    margin-bottom: 10px;
    font-size: 1.2rem;
    font-weight: 600;
}

.brand-card p {
    color: #444;
    font-size: 0.98rem;
    margin-bottom: 6px;
}
       
        /* Top Navigation Bar */
        .topbar {
            position: fixed;
            top:0;
            left:0;
            right:0;
            height:60px;
            background-color: rgba(255, 255, 255, 0.5); /* transparent */
            display:flex;
            align-items:center;
            padding:0 20px;
            font-size:24px;
            font-weight:bold;
            color:#1a1a2e;
            backdrop-filter: blur(10px); /* nice frosted effect */
            z-index:1000;
        }

        /* Sidebar */
        
        .sidebar .profile {display:flex; flex-direction:column; align-items:center; margin-bottom:30px;}
        .sidebar .profile img {width:60px; height:60px; border-radius:50%; margin-bottom:10px;}
        .sidebar .profile p {font-size:18px; text-align:center;}
        .sidebar .menu {flex:1;}
        .sidebar .menu .menu-item {padding:12px 20px; margin-bottom:5px; border-radius:8px; cursor:pointer; transition:0.3s;}
        .sidebar .menu .menu-item:hover {background-color:#C080C0;}
        .sidebar .menu .submenu {display:none; padding-left:20px; margin-top:5px;}
        .sidebar .menu .submenu a {display:block; padding:8px 0; color:#fff; text-decoration:none; transition:0.3s;}
        .sidebar .menu .submenu a:hover {color:#ff6f61;}

        /* Main content */
        .main-content {
            margin-left:250px; /* leave space for sidebar */
            flex:1;
            padding:80px 20px 20px 20px; /* padding-top for topbar */
        }
    </style>
</head>
<body>

    <!-- Top Navigation Bar -->
    <div class="topbar">
        CharmHuB
    </div>

    <!-- Sidebar -->
    <div class="sidebar">
        <div class="profile">
            <img src="https://cdn-icons-png.flaticon.com/512/149/149071.png" alt="Profile">
            <p>Welcome, <%= adminName %></p>
        </div>

        <div class="menu">
            <div class="menu-item" onclick="location.href='AdminProfileServlet'">Profile</div>
            
            <div class="menu-item" onclick="toggleSubmenu('viewProductsSub')">View Products &#9662;</div>
            <div class="submenu" id="viewProductsSub">
                <a href="view_skinproducts.jsp">Skin Products</a>
                <a href="view_hairproducts.jsp">Hair Products</a>
                <a href="view_makeupproducts.jsp">Makeup Products</a>
            </div>

            <div class="menu-item" onclick="toggleSubmenu('addProductsSub')">Add Products &#9662;</div>
            <div class="submenu" id="addProductsSub">
                <a href="add_skinproducts.jsp">Skin Products</a>
                <a href="add_hairproducts.jsp">Hair Products</a>
                <a href="add_makeupproducts.jsp">Makeup Products</a>
            </div>

            <div class="menu-item" onclick="toggleSubmenu('deleteProductsSub')">Delete Products &#9662;</div>
            <div class="submenu" id="deleteProductsSub">
                <a href="delete_skinproducts.jsp">Skin Products</a>
                <a href="delete_hairproducts.jsp">Hair Products</a>
                <a href="delete_makeupproducts.jsp">Makeup Products</a>
            </div>

            <div class="menu-item" onclick="toggleSubmenu('updateStockSub')">Update Stocks &#9662;</div>
            <div class="submenu" id="updateStockSub">
                <a href="update_skinproducts.jsp">Skin Products</a>
                <a href="update_hairproducts.jsp">Hair Products</a>
                <a href="update_makeupproducts.jsp">Makeup Products</a>
            </div>
<div class="menu-item" onclick="location.href='viewfeedback.jsp'">View Customer Feedbacks</div>

            <div class="menu-item" onclick="location.href='LogoutServlet'">Logout</div>
        </div>
    </div>

    <!-- Main Content -->
    <div class="main-content">
   <div class="offers-brands-section">
    <h2 style="margin-bottom: 30px; text-align: center; color: #DB7093; font-size: 2.2rem;">Top Brands & Latest Offers</h2>
    <div class="brands-grid">
        <div class="brand-card">
            <img src="images/lorealparis.jpg" alt="L'Oréal Paris">
            <h3>L'Oréal Paris</h3>
            <p>Exclusive 20% off on hair care bundles. Trusted worldwide for beauty essentials.</p>
        </div>
        <div class="brand-card">
            <img src="images/maybelline.avif" alt="Maybelline">
            <h3>Maybelline</h3>
            <p>Buy 2, get 1 free on all makeup products! Enhance your look with vibrant styles.</p>
        </div>
        <div class="brand-card">
            <img src="images/neutogena.jpg" alt="Neutrogena">
            <h3>Neutrogena</h3>
            <p>Save ₹150 on selected skincare sets. Science-backed solutions for healthy skin.</p>
        </div>
        <div class="brand-card">
            <img src="images/revlon.jpeg" alt="Revlon">
            <h3>Revlon</h3>
            <p>Flash Sale: Up to 30% off lip and eye products. Iconic beauty for every occasion.</p>
        </div>
        <div class="brand-card">
    <img src="images/lakme.jpeg" alt="Lakmé">
    <h3>Lakmé</h3>
    <p>Flat 25% off on Absolute & 9 to 5 ranges. Tailored Indian shades for every mood.</p>
</div>
<div class="brand-card">
    <img src="images/mac cosmetics.jpg" alt="MAC Cosmetics">
    <h3>MAC Cosmetics</h3>
    <p>Buy a lipstick, get 15% off on Studio Fix foundation. Pro-quality for bold statements.</p>
</div>
<div class="brand-card">
    <img src="images/suagr.webp" alt="Sugar Cosmetics">
    <h3>Sugar Cosmetics</h3>
    <p>Buy 2 matte lipsticks, get 1 eyeliner free. Indian climate-proof colors.</p>
</div>
<div class="brand-card">
    <img src="images/plum.jpeg" alt="Plum Goodness">
    <h3>Plum Goodness</h3>
    <p>Flash sale: Free moisturizer, up to 17% off serums & creams. Vegan and gentle.</p>
</div>

    </div>
</div>


   
    </div>

    <script>
        function toggleSubmenu(id) {
            const submenus = document.querySelectorAll('.submenu');
            submenus.forEach(menu => {
                if (menu.id !== id) {
                    menu.style.display = "none"; // close others
                }
            });
            const submenu = document.getElementById(id);
            submenu.style.display = submenu.style.display === "block" ? "none" : "block";
        }
    </script>
</body>
</html>
