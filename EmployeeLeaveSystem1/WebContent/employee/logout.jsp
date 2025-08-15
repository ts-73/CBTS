<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Invalidate session to log out user
    if (session != null) {
        session.invalidate();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Logout</title>
    <link rel="icon" type="image/png" href="assets/img/logo.png"/>
    
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            margin: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
            color: #0d47a1;
            text-align: center;
            flex-direction: column;
        }

        h2 {
            font-size: 1.8rem;
            margin-bottom: 25px;
            color: white;
            font-weight: bold;
            text-shadow: 1px 1px 4px rgba(0,0,0,0.2);
        }

        a {
            display: inline-block;
            text-decoration: none;
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
            color: white;
            padding: 12px 25px;
            border-radius: 25px;
            font-weight: bold;
            font-size: 1rem;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(33,150,243,0.4);
        }

        a:hover {
            background: white;
            color: #2196f3;
            transform: scale(1.05);
            box-shadow: 0 8px 20px rgba(33,150,243,0.5);
        }
    </style>
</head>
<body>
    <h2>You have been logged out successfully.</h2>
    <a href="<%= request.getContextPath() %>/employee/login.jsp">Go to Login</a>
</body>
</html>
