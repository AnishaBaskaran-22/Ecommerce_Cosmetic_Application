<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.text.DecimalFormat" %>

<%
    // 🔑 Login check
    Integer userIdObj = (Integer) session.getAttribute("userId");
    if (userIdObj == null) {
        response.sendRedirect("customer_login.jsp?error=Please login first");
        return;
    }
    int userId = userIdObj;

    request.setCharacterEncoding("UTF-8");
    String totalAmountStr = request.getParameter("totalAmount");
    double totalAmount = 0.0;
    if (totalAmountStr != null && !totalAmountStr.isEmpty()) {
        totalAmount = Double.parseDouble(totalAmountStr);
    }

    session = request.getSession();
    java.util.List cart = (java.util.List) session.getAttribute("cart");
    int totalQty = 0;
    if (cart != null) {
        for (Object obj : cart) {
            try {
                java.lang.reflect.Field f = obj.getClass().getDeclaredField("quantity");
                f.setAccessible(true);
                totalQty += f.getInt(obj);
            } catch (Exception ignored) {}
        }
    }
    DecimalFormat df = new DecimalFormat("0.00");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Payment - CharmHub</title>
    <style>
        body { 
    background:url('images/aa3.jpg') no-repeat center center fixed;
    font-family: Arial, sans-serif; 
   
    margin: 0; 
    padding: 0; 
}
        
        
        .container { max-width: 500px; margin: 40px auto; background: #fff; padding: 20px; border-radius: 15px; box-shadow: 0 2px 6px rgba(0,0,0,0.1); }
        h2 { text-align: center; color: #DB7093; }
        label { font-weight: bold; display: block; margin: 10px 0 5px; }
        input[type="text"], select { width: 100%; padding: 10px; border-radius: 8px; border: 1px solid #ccc; }
        .btn { background: #ff4081; color: white; padding: 10px 20px; border: none; border-radius: 25px; cursor: pointer; margin-top: 15px; }
        .btn:hover { background: #e73370; }
        .summary { margin-top: 20px; font-size: 16px; font-weight: bold; background: #f9f9f9; padding: 15px; border-radius: 10px; }
        .success-message { text-align: center; font-size: 18px; color: green; margin-top: 20px; font-weight: bold; }
        .navbar { background-color: #DB7093; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; color: white; }
        .navbar h1 { margin: 0; font-size: 24px; font-weight: bold; }
        .navbar a { color: white; text-decoration: none; font-size: 16px; font-weight: bold; }
        .navbar a:hover { text-decoration: underline; }
    </style>

    <script>
        const GEOCODING_API_KEY = 'YOUR_GOOGLE_API_KEY'; // Replace with your real API key

        function useMyLocation() {
            if (!navigator.geolocation) {
                alert("Geolocation is not supported by your browser.");
                return;
            }

            navigator.geolocation.getCurrentPosition(async (position) => {
                const lat = position.coords.latitude;
                const lon = position.coords.longitude;

                try {
                    const res = await fetch(`https://maps.googleapis.com/maps/api/geocode/json?latlng=${lat},${lon}&key=${GEOCODING_API_KEY}`);
                    const data = await res.json();

                    if (data.status === 'OK' && data.results && data.results.length > 0) {
                        const address = data.results[0].formatted_address;
                        document.getElementById("location").value = address;
                    } else {
                        alert("Unable to fetch address. Please enter manually.");
                    }
                } catch (err) {
                    alert("Failed to connect to geocoding service.");
                }
            }, (err) => {
                alert("Geolocation error: " + err.message);
            });
        }

        function showSuccess() {
            document.getElementById("paymentForm").style.display = "none";
            document.getElementById("successMessage").style.display = "block";
            setTimeout(() => window.location.href = "customer_dashboard.jsp", 10000);
        }
    </script>
</head>

<body>
<div class="navbar">
    <h1>CharmHub</h1>
    <a href="customer_dashboard.jsp">Home</a>
</div>

<div class="container">
    <form id="paymentForm" action="PlaceOrderServlet" method="post">
        <label for="location">Delivery Location:</label>
        <input type="text" id="location" name="location" placeholder="Enter your delivery address">
        

        <div class="summary">
            <p>Total Items: <%= totalQty %></p>
            <p>Total Amount: Rs. <%= df.format(totalAmount) %></p>
        </div>

        <label for="payment">Select Payment Option:</label>
        <select id="payment" name="payment" required>
            <option value="">-- Select Payment Method --</option>
            <option value="gpay">Google Pay (GPay)</option>
            <option value="paytm">Paytm</option>
            <option value="phonepe">PhonePe</option>
            <option value="card">Debit / Credit Card</option>
            <option value="cod">Cash on Delivery</option>
            <option value="netbanking">Net Banking</option>
        </select>

        <button type="submit" class="btn">Order Now</button>
    </form>

    <div id="successMessage" class="success-message" style="display:none;">
        🎉 Ordered Successfully <br> Thank you, Visit Again!
    </div>
</div>
</body>
</html>
