<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Signup - CharmHub</title>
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
            margin: 12px 0;
            border: none;
            border-radius: 8px;
            background: rgba(255, 255, 255, 0.3);
            color: #fff;
            font-size: 16px;
            outline: none;
        }
        input::placeholder {
            color: #fff;
            opacity: 0.8;
        }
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
        button:hover {
            background: #e91e63;
        }
        #response {
            margin-top: 15px;
            font-weight: bold;
            text-align: center;
        }
    </style>
    <script>
        function submitForm(event) {
            event.preventDefault(); // prevent default form submission

            var formData = new FormData(document.getElementById("signupForm"));

            var xhr = new XMLHttpRequest();
            // URL of PHP validator in XAMPP
            xhr.open("POST", "http://localhost/bookvalidation/validate.php", true); 
            xhr.onload = function() {
                if (xhr.status === 200) {
                    var responseDiv = document.getElementById("response");
                    responseDiv.innerHTML = xhr.responseText;

                    // Change text color based on validation
                    if (xhr.responseText.includes("Signup data is valid")) {
                        responseDiv.style.color = "lightgreen";
                        document.getElementById("signupForm").reset();
                    } else {
                        responseDiv.style.color = "red";
                    }
                } else {
                    document.getElementById("response").innerText = "Error contacting PHP server.";
                    document.getElementById("response").style.color = "red";
                }
            };
            xhr.send(formData);
        }
    </script>
</head>
<body>
    <div class="form-container">
        <h2>Hey Stunning! Sign up today and discover your shine</h2>

        <!-- Form -->
        <form id="signupForm" onsubmit="submitForm(event)">
            <input type="text" name="name" placeholder="Full Name" required>
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>
            <button type="submit">Sign Up</button>
        </form>

        <!-- Response from PHP -->
        <div id="response"></div>
    </div>
</body>
</html>
