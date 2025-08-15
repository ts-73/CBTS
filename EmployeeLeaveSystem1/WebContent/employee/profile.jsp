<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Employee" %>

<%
    Employee emp = (Employee) request.getAttribute("emp");
    if (emp == null) {
        response.sendRedirect(request.getContextPath() + "/employee/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Profile</title>
    <link rel="icon" type="image/png" href="assets/img/logo.png"/>
    
    <style>
        /* Navbar */
        .admin-nav {
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
            color: white;
            padding: 1.5rem 2rem; /* same as dashboard */
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            font-family: 'Segoe UI', Arial, sans-serif;
        }
        .nav-header { display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; }
        .admin-info { font-size: clamp(16px, 2.5vw, 20px); font-weight: bold; }
        .hamburger { font-size: 28px; cursor: pointer; display: none; color: white; }
        .nav-links { list-style: none; padding: 0; margin: 0; display: flex; flex-direction: row; flex-wrap: wrap; }
        .nav-links li { margin-left: clamp(15px, 2.5vw, 35px); }
        .nav-links li a { color: white; text-decoration: none; font-weight: bold; padding: 0.6rem 1rem; border-radius: 4px; background-color: rgba(255,255,255,0.15); transition: all 0.3s ease; font-size: clamp(14px, 1.5vw, 16px); }
        .nav-links li a:hover { background-color: white; color: #0a3d62; transform: scale(1.05); }

        @media (max-width: 900px) { 
            .hamburger { display: block; } 
            .nav-links { flex-direction: column; width: 100%; margin-top: 10px; display: none; background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1); border-radius: 0 0 10px 10px; padding: 10px 0; } 
            .nav-links.show { display: flex; } 
            .nav-links li { margin: 10px 0; text-align: center; } 
            .nav-links li a { display: block; width: 90%; margin: 0 auto; } 
        }
        @media (max-width: 500px) { 
            .admin-info { font-size: 14px; text-align: center; width: 100%; margin-bottom: 10px; } 
            .hamburger { font-size: 24px; } 
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f4faff;
            margin: 0;
            padding: 0;
            color: #003366;
        }
        .container {
            max-width: 650px;
            margin: 40px auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 12px rgba(0,0,0,0.15);
            border-top: 5px solid #1976d2;
        }
        h2 {
            text-align: center;
            color: #1976d2;
            margin-bottom: 20px;
        }
        .photo-container {
            text-align: center;
            margin-bottom: 20px;
        }
        .photo-container img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            border: 3px solid #1976d2;
            object-fit: cover;
        }
        .form-group {
            margin-bottom: 18px;
        }
        .form-group label {
            display: block;
            font-weight: bold;
            color: #1976d2;
            margin-bottom: 6px;
        }
        .form-group input {
            width: 100%;
            padding: 8px 10px;
            border: 1px solid #b0bec5;
            border-radius: 4px;
            background-color: #f8fbff;
        }
        .form-group input[readonly] {
            background-color: #eef3f8;
            color: #455a64;
        }
        .btn-container {
            text-align: center;
        }
        .btn {
            background-color: #1976d2;
            color: #ffffff;
            padding: 10px 25px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 15px;
        }
        .btn:hover {
            background-color: #1565c0;
        }
        .message {
            text-align: center;
            margin-bottom: 15px;
            font-weight: bold;
        }
        .success { color: green; }
        .error { color: red; }

       footer {
    background-color: #0066cc;
    color: white;
    text-align: center;
    padding: 25px; /* taller footer */
    font-size: 18px; /* bigger text */
}
</style>
    <script>
        function toggleMenu() {
            document.querySelector('.nav-links').classList.toggle('show');
        }
    </script>
</head>
<body>
<!-- Navbar -->


<div class="container">
    <h2>Profile</h2>

    <% if (request.getParameter("success") != null) { %>
        <div class="message success"><%= request.getParameter("success") %></div>
    <% } %>
    <% if (request.getParameter("error") != null) { %>
        <div class="message error"><%= request.getParameter("error") %></div>
    <% } %>

    <div class="photo-container">
        <img src="<%=request.getContextPath()%>/admin/ProfileServlet?photoId=<%=emp.getEmpId()%>" alt="Profile Photo">
    </div>

    <form method="post" action="<%= request.getContextPath() %><%= request.getServletPath() %>">
        <div class="form-group">
            <label>Employee ID</label>
            <input type="text" value="<%= emp.getEmpId() %>" readonly>
        </div>
        <div class="form-group">
            <label>Name</label>
            <input type="text" value="<%= emp.getName() %>" readonly>
        </div>
        <div class="form-group">
            <label>Email</label>
            <input type="text" value="<%= emp.getEmail() %>" readonly>
        </div>
        <div class="form-group">
            <label>Address</label>
            <input type="text" value="<%= emp.getCurrentAddress() %>" readonly>
        </div>
        <div class="form-group">
            <label>Mobile Number</label>
            <input type="text" name="phoneNumber" value="<%= emp.getPhoneNumber() %>" readonly>
        </div>
    </form>
</div>


</body>
</html>
