<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>CharmHub</title>
   <style>
       body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: url('images/bgfin.jpeg') no-repeat center center fixed;
            background-size: 100% 100%;
            color: white;
            display: flex;
            flex-direction: column;
            height: 100vh;
        }

        .navbar {
            background-color: rgba(0, 0, 0, 0.4);
            overflow: hidden;
            padding: 20px 30px;
            display: flex;
            justify-content: flex-end; /* ✅ Push links to rightmost end */
            align-items: center;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            padding: 12px 20px;
            font-weight: 500;
            font-size: 18px;
        }

        .navbar a:hover {
            color: #E9967A;
        }

        /* Centering area for CharmHub + quotes */
      .center-content {
    flex: 1;
    display: flex;
    flex-direction: column;
    justify-content: flex-start; /* push to top */
    align-items: center;        /* keep horizontal center */
    text-align: center;
    margin-top: 120px;          /* ✅ adjust this value to move a little above */
}
      

        .shop-name {
            font-size: 100px;
            font-weight: bold;
            font-style:italic;
         
            color: #CD5C5C;
            letter-spacing: 2px;
            text-shadow: 1px 1px 5px rgba(0, 0, 0, 0.4);
            margin-bottom: 0px;
        }

      .quote-area {
    font-size: 24px;
    font-weight: 400;
    font-style: italic;
    font-family: 'Dancing Script', cursive;  /* Slanting stylish font */
    color: #CD5C5C;
    text-shadow: 1px 1px 2px #00000050;
    max-width: 70%;
}
      
    </style>

    <script>
        let quotes = [
            "Beauty begins the moment you decide to be yourself. ",
           
            "Elegance is when the inside is as beautiful as the outside.",
           
            "Confidence is the best makeup you can wear."
        ];

        let index = 0;

        function rotateQuotes() {
            document.getElementById("quote").innerText = quotes[index];
            index = (index + 1) % quotes.length;
        }

        window.onload = function () {
            rotateQuotes();
            setInterval(rotateQuotes, 5000);
        }
    </script>
</head>
<body>

    <!-- Navbar at top -->
    <div class="navbar">
        <a href="choose_signup.jsp">Sign Up</a>
        <a href="choose_login.jsp">Login</a>
    </div>

    <!-- Centered content -->
    <div class="center-content">
        <div class="shop-name">CharmHub</div>
        <div class="quote-area">
            <p id="quote"></p>
        </div>
    </div>

</body>
</html>
