<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String productName = request.getParameter("productName");
    if(productName == null) productName = "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Customer Feedback</title>
    <style>
       body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: url('https://www.shutterstock.com/image-photo/professional-decorative-cosmetics-makeup-products-600nw-2472074165.jpg') no-repeat center center fixed;
    background-size: cover;
    margin: 0; 
    padding: 0;
}

/* Navbar always at top */
.navbar {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    background: #DB7093;
    height: 60px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    color: #fff;
    padding: 0 32px;
    z-index: 1000;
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

/* Feedback form container */
.feedback-container {
    background: #fff; 
    padding: 25px 35px; 
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.2); 
    width: 400px;
    margin: 100px auto;   /* ✅ pushes form below navbar */
}
       
        h2 { text-align: center; color: #333; margin-bottom: 20px; }
        label { font-weight: bold; color: #444; }
        input, select, textarea {
            width: 100%; padding: 10px; margin-top: 6px; margin-bottom: 16px;
            border: 1px solid #ccc; border-radius: 8px;
        }
        textarea { resize: none; height: 100px; }
        .btn-submit {
            width: 100%; padding: 12px; background: #DB7093; border: none; color: #fff;
            font-size: 16px; font-weight: bold; border-radius: 8px; cursor: pointer;
        }
        .btn-submit:hover { background: #176580; }
    </style>
</head>
<body>
 <div class="navbar">
        <div class="brand">CharmHub</div>
      
        <div class="right-link"><a href="customer_dashboard.jsp">Home</a></div>
    </div>
    <div class="feedback-container">
        <h2>✨ Customer Feedback ✨</h2>
        <!-- Match action with Servlet mapping -->
        <form action="FeedbacksServlet" method="post">
            
            <label for="name">Full Name</label>
            <input type="text" name="name" id="name" required>

            <label for="email">Email Address</label>
            <input type="email" name="email" id="email" required>

            <label for="product">Product (Optional)</label>
            <input type="text" name="product" id="product" value="<%= productName %>">

            <label for="rating">Rating</label>
            <select name="rating" id="rating" required>
                <option value="">-- Select Rating --</option>
                <option value="5">⭐⭐⭐⭐⭐ Excellent</option>
                <option value="4">⭐⭐⭐⭐ Good</option>
                <option value="3">⭐⭐⭐ Average</option>
                <option value="2">⭐⭐ Poor</option>
                <option value="1">⭐ Very Bad</option>
            </select>

            <label for="comment">Your Comments</label>
            <textarea name="comment" id="comment" placeholder="Write your feedback..." required></textarea>

            <button type="submit" class="btn-submit">Submit Feedback</button>
        </form>
    </div>
</body>
</html>
