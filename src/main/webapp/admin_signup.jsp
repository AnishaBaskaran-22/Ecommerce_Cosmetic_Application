<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Signup - CharmHub</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: url('images/login.webp') no-repeat center center fixed;
            background-size: cover;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .form-container {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            padding: 40px;
            border-radius: 15px;
            width: 400px;
            color: #fff;
        }
        input {
            width: 100%;
            padding: 12px;
            margin: 6px 0 16px 0; /* space for error above */
            border: none;
            border-radius: 8px;
            background: rgba(255, 255, 255, 0.3);
            color: #fff;
            font-size: 16px;
            outline: none;
        }
        input::placeholder { color: #fff; opacity: 0.8; }
        button {
            width: 100%;
            padding: 12px;
            background: #ff4081;
            color: #fff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
        }
        button:hover { background: #e91e63; }
        .error { 
            display: block;
            color: red; 
            font-size: 14px; 
            margin-bottom: -8px; /* push input field down */
        }
        .success { color: lightgreen; font-size: 14px; }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Create an Account</h2>

        <form id="signupForm">
            <span id="nameError" class="error"></span>
            <input type="text" id="name" name="name" placeholder="Full Name" required>

            <span id="emailError" class="error"></span>
            <input type="text" id="email" name="email" placeholder="Email" required>

            <span id="passwordError" class="error"></span>
            <input type="password" id="password" name="password" placeholder="Password" required>

            <span id="phoneError" class="error"></span>
            <input type="text" id="phonenumber" name="phonenumber" placeholder="Phone Number" required>

            <span id="locationError" class="error"></span>
            <input type="text" id="location" name="location" placeholder="Location" required>

            <button type="submit">Sign Up</button>
        </form>
        <div id="serverResponse"></div>
    </div>

<script>
document.getElementById("signupForm").addEventListener("submit", function(e) {
    e.preventDefault();

    // Collect values
    let name = document.getElementById("name").value.trim();
    let email = document.getElementById("email").value.trim();
    let password = document.getElementById("password").value.trim();
    let phone = document.getElementById("phonenumber").value.trim();
    let location = document.getElementById("location").value.trim();

    // Clear errors
    document.querySelectorAll(".error").forEach(el => el.innerText = "");
    document.getElementById("serverResponse").innerText = "";

    // Client-side validation
    let valid = true;

    if (name.length < 3) { 
        document.getElementById("nameError").innerText = "❌ Name must be at least 3 characters"; 
        valid = false; 
    }

    let emailPattern = /^[^@\s]+@[^@\s]+\.[^@\s]+$/;
    if (!emailPattern.test(email)) { 
        document.getElementById("emailError").innerText = "❌ Invalid email format"; 
        valid = false; 
    }

    let passPattern = /^(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{6,}$/;
    if (!passPattern.test(password)) {
        document.getElementById("passwordError").innerText = "❌ Password must be 6+ chars, 1 uppercase, 1 number & 1 special char";
        valid = false;
    }

    if (!/^\d{10}$/.test(phone)) { 
        document.getElementById("phoneError").innerText = "❌ Phone number must contain exactly 10 digits"; 
        valid = false; 
    }

    if (location.length < 2) { 
        document.getElementById("locationError").innerText = "❌ Please enter a valid location"; 
        valid = false; 
    }

    if (!valid) return;

    // AJAX request
    let xhr = new XMLHttpRequest();
    xhr.open("POST", "AdminSignupServlet", true);
    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

    xhr.onreadystatechange = function() {
        if (xhr.readyState === 4 && xhr.status === 200) {
            let res = JSON.parse(xhr.responseText);
            if (res.status === "success") {
                document.getElementById("serverResponse").innerHTML = "<p class='success'>✅ " + res.message + "</p>";
                setTimeout(() => window.location.href="admin_dashboard.jsp", 1500); 
            } else {
                // Show specific error above field if provided
                if (res.field && document.getElementById(res.field+"Error")) {
                    document.getElementById(res.field+"Error").innerText = "❌ " + res.message;
                } else {
                    document.getElementById("serverResponse").innerHTML = "<p class='error'>❌ " + res.message + "</p>";
                }
            }
        }
    };

    let params = "name=" + encodeURIComponent(name) +
                 "&email=" + encodeURIComponent(email) +
                 "&password=" + encodeURIComponent(password) +
                 "&phonenumber=" + encodeURIComponent(phone) +
                 "&location=" + encodeURIComponent(location);

    xhr.send(params);
});
</script>
</body>
</html>
