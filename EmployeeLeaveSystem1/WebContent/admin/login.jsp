<%@ page session="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login - Employee Leave System</title>
    <link rel="icon" type="image/png" href="assets/img/logo.png"/>
    
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .login-container {
            width: 350px;
            padding: 25px;
            background-color: rgba(255, 255, 255, 0.95);
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.3);
        }
        .login-container h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #0d47a1;
        }
        .login-container label {
            display: block;
            margin-top: 10px;
            font-weight: bold;
            color: #0d47a1;
        }
        .login-container input[type="text"],
        .login-container input[type="password"] {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            box-sizing: border-box;
            border: 1px solid #bbb;
            border-radius: 8px;
            font-size: 14px;
        }
        .login-container input[type="submit"] {
            width: 100%;
            padding: 10px;
            margin-top: 15px;
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
            color: white;
            font-weight: bold;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 15px;
        }
        .login-container input[type="submit"]:hover {
            background: white;
            color: #2196f3;
            border: 2px solid #2196f3;
            transform: scale(1.03);
        }
        .error-message {
            color: red;
            margin-top: 10px;
            text-align: center;
            font-weight: bold;
        }
        .success-message {
            color: green;
            margin-top: 10px;
            text-align: center;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h2>Admin Login</h2>
        <form action="<%= request.getContextPath() %>/adminLogin" method="post">
            <label>Username:</label>
            <input type="text" name="username" required />

            <label>Password:</label>
            <input type="password" name="password" required />

            <input type="submit" value="Login" />
        </form>

        <% if(request.getAttribute("error") != null) { %>
            <div class="error-message"><%= request.getAttribute("error") %></div>
        <% } %>

        <% if(request.getAttribute("success") != null) { %>
            <div class="success-message"><%= request.getAttribute("success") %></div>
        <% } %>
    </div>
</body>
</html>
