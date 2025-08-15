<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Login</title>
<link rel="icon" type="image/png" href="assets/img/logo.png"/>

<style>
body {
    font-family: 'Segoe UI', Arial, sans-serif;
    margin: 0;
    background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

/* Login Container */
.login-container {
    width: 380px;
    padding: 30px;
    background-color: rgba(255, 255, 255, 0.95);
    border-radius: 15px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.25);
    animation: fadeIn 0.8s ease-in-out;
}

.login-container h2 {
    text-align: center;
    margin-bottom: 25px;
    color: #0d47a1;
    font-size: 1.6rem;
    font-weight: bold;
}

.login-container label {
    display: block;
    margin-top: 12px;
    font-weight: 600;
    color: #0d47a1;
    font-size: 0.95rem;
}

.login-container input[type="text"],
.login-container input[type="password"] {
    width: 100%;
    padding: 12px;
    margin-top: 6px;
    box-sizing: border-box;
    border: 1px solid #bbb;
    border-radius: 10px;
    font-size: 14px;
    outline: none;
    transition: all 0.3s ease;
}

.login-container input[type="text"]:focus,
.login-container input[type="password"]:focus {
    border-color: #2196f3;
    box-shadow: 0 0 8px rgba(33, 150, 243, 0.4);
}

.login-container input[type="submit"] {
    width: 100%;
    padding: 12px;
    margin-top: 20px;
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

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(-20px); }
    to { opacity: 1; transform: translateY(0); }
}
</style>
</head>
<body>

<div class="login-container">
    <h2>Employee Login</h2>
    <form action="login" method="post">
        <label>Employee ID:</label>
        <input type="text" name="empId" required />

        <label>Password:</label>
        <input type="password" name="password" required />

        <input type="submit" value="Login" />
    </form>

    <% if(request.getParameter("error") != null) { %>
        <div class="error-message"><%= request.getParameter("error") %></div>
    <% } %>

    <% if(request.getParameter("success") != null) { %>
        <div class="success-message"><%= request.getParameter("success") %></div>
    <% } %>
</div>

</body>
</html>
