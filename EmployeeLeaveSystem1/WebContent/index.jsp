<%@ page session="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>CODE BINARY TECH SOLUTION PVT LTD</title>
    <link rel="icon" type="image/png" href="assets/img/logo.png"/>
    
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #2980b9, #6dd5fa, #ffffff);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            overflow: hidden;
            flex-direction: column;
        }

        .splash-container {
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        /* Logo animation */
        .logo {
            width: 160px;
            height: 160px;
            border-radius: 50%;
            object-fit: cover;
            border: 5px solid white;
            box-shadow: 0 0 20px rgba(0,0,0,0.3);
            animation: logoAnim 2s ease forwards;
        }

        @keyframes logoAnim {
            0%   { transform: scale(0) rotate(-720deg); opacity: 0; }
            50%  { transform: scale(1.2) rotate(360deg); opacity: 1; }
            70%  { transform: scale(0.9) rotate(450deg); }
            100% { transform: scale(1) rotate(0deg); }
        }

        /* Company Name Typing */
        .system-name {
            margin-top: 20px;
            color: white;
            font-size: 1.6rem;
            font-weight: bold;
            white-space: nowrap;
            overflow: hidden;
            border-right: 3px solid white;
            text-align: center;
            opacity: 0;
            animation: fadeInText 0.5s ease forwards;
            animation-delay: 2.2s;
        }

        @keyframes fadeInText {
            to { opacity: 1; }
        }

        /* Buttons */
        .login-buttons {
            margin-top: 30px;
            display: flex;
            gap: 20px;
            opacity: 0;
            animation: fadeInButtons 1s ease forwards;
            animation-delay: 3s;
        }

        @keyframes fadeInButtons {
            from { opacity: 0; transform: translateY(20px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        .button {
            background: white;
            color: #2980b9;
            padding: 12px 24px;
            text-decoration: none;
            font-size: 1rem;
            border-radius: 25px;
            font-weight: bold;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px rgba(0,0,0,0.2);
        }

        .button:hover {
            background: #f1f1f1;
            transform: scale(1.05);
        }

        /* Responsive */
        @media (max-width: 600px) {
            .logo { width: 120px; height: 120px; }
            .system-name { font-size: 1.3rem; }
            .button { padding: 10px 18px; font-size: 0.9rem; }
        }
    </style>
</head>
<body>
    <div class="splash-container">
        <img src="assets/img/logo.png" alt="Company Logo" class="logo" />
        <div id="autoType" class="system-name"></div>

        <div class="login-buttons">
            <a class="button" href="admin/login.jsp">Admin Login</a>
            <a class="button" href="employee/login.jsp">Employee Login</a>
        </div>
    </div>

    <script>
        const text = "CODE BINARY TECH SOLUTION PVT LTD";
        let index = 0;
        let deleting = false;
        const typingSpeed = 100;

        function typeEffect() {
            const autoType = document.getElementById("autoType");
            if (!deleting) {
                autoType.textContent = text.substring(0, index + 1);
                index++;
                if (index === text.length) {
                    deleting = true;
                    setTimeout(typeEffect, 1500);
                    return;
                }
            } else {
                autoType.textContent = text.substring(0, index - 1);
                index--;
                if (index === 0) deleting = false;
            }
            setTimeout(typeEffect, typingSpeed);
        }

        setTimeout(typeEffect, 2200); // start typing after logo animation
    </script>
</body>
</html>
