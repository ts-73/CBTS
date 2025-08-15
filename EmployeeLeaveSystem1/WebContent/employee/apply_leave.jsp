<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session == null || session.getAttribute("empId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String empId = (String) session.getAttribute("empId");
    String name = (String) session.getAttribute("name");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Apply Leave</title>
    <link rel="icon" type="image/png" href="assets/img/logo.png"/>
    
    <style>
        /* Navbar Base - matches table theme */
        .admin-nav {
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
            color: white;
            padding: 1.5rem 2rem; /* increased padding for taller header */
            position: relative;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            font-family: Arial, sans-serif;
        }
        .nav-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
        }
        .admin-info {
            font-size: clamp(16px, 2.5vw, 20px); /* bigger text */
            font-weight: bold;
        }
        .hamburger {
            font-size: 28px;
            cursor: pointer;
            display: none;
            color: white;
        }
        .nav-links {
            list-style: none;
            padding: 0;
            margin: 0;
            display: flex;
            flex-direction: row;
            flex-wrap: wrap;
        }
        .nav-links li {
            margin-left: clamp(15px, 2.5vw, 35px);
        }
        .nav-links li a {
            color: white;
            text-decoration: none;
            font-weight: bold;
            padding: 0.6rem 1rem;
            border-radius: 4px;
            background-color: rgba(255,255,255,0.15);
            transition: all 0.3s ease;
            font-size: clamp(14px, 1.5vw, 16px);
        }
        .nav-links li a:hover {
            background-color: white;
            color: #0a3d62;
            transform: scale(1.05);
        }
        @media (max-width: 900px) {
            .hamburger { display: block; }
            .nav-links {
                flex-direction: column;
                width: 100%;
                margin-top: 10px;
                display: none;
                background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
                border-radius: 0 0 10px 10px;
                padding: 10px 0;
            }
            .nav-links.show { display: flex; }
            .nav-links li {
                margin: 10px 0;
                text-align: center;
            }
            .nav-links li a {
                display: block;
                width: 90%;
                margin: 0 auto;
            }
        }
        @media (max-width: 500px) {
            .admin-info {
                font-size: 14px;
                text-align: center;
                width: 100%;
                margin-bottom: 10px;
            }
            .hamburger { font-size: 24px; }
        }

        /* Form Styling */
        .form-container {
            width: 500px;
            margin: 40px auto;
            padding: 25px 30px;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
            animation: fadeIn 0.8s ease-in-out;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-15px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .form-container h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #0d47a1;
        }
        .form-container label {
            display: block;
            margin-top: 12px;
            font-weight: 500;
            font-size: 0.95rem;
            color: #0d47a1;
        }
        .form-container select,
        .form-container input[type="date"],
        .form-container textarea {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 8px;
            outline: none;
            transition: all 0.3s ease;
            font-size: 0.95rem;
        }
        .form-container select:focus,
        .form-container input:focus,
        .form-container textarea:focus {
            border-color: #2196f3;
            box-shadow: 0 0 6px rgba(33, 150, 243, 0.4);
        }
        .form-container input[type="submit"] {
            width: 100%;
            padding: 12px;
            margin-top: 20px;
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
            color: white;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            font-size: 1rem;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .form-container input[type="submit"]:hover {
            background: linear-gradient(135deg, #2196f3, #0d47a1, #4fb3f6);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(33, 150, 243, 0.4);
        }

        /* Footer */
       footer {
    background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
    color: white;
    text-align: center;
    padding: 25px; /* taller footer */
    font-size: 18px; /* bigger text */
}

        body {
            margin: 0;
            background-color: #f4f8ff;
            font-family: 'Segoe UI', Arial, sans-serif;
            color: #003366;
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
    <nav class="admin-nav">
        <div class="nav-header">
            <div class="admin-info">Welcome, <%= name %></div>
            <div class="hamburger" onclick="toggleMenu()">&#9776;</div>
            <ul class="nav-links">
                <li><a href="dashboard.jsp">Dashboard</a></li>
                <li><a href="apply_leave.jsp">Apply Leave</a></li>
                <li><a href="myLeaves.jsp">My Leaves</a></li>
                <li><a href="<%=request.getContextPath()%>/admin/ProfileServlet?empId=<%= empId %>">Profile</a></li>
                <li><a href="logout.jsp">Logout</a></li>
            </ul>
        </div>
    </nav>

    <!-- Form -->
    <div class="form-container">
        <h2>Apply for Leave</h2>
        <form action="applyLeave" method="post">
            <label>Leave Type:</label>
            <select name="leaveType" required>
                <option value="Casual">Casual</option>
                <option value="Sick">Sick</option>
                <option value="Earned">Earned</option>
            </select>
            <label>Start Date:</label>
            <input type="date" name="startDate" required />
            <label>End Date:</label>
            <input type="date" name="endDate" required />
            <label>Reason:</label>
            <textarea name="reason" required></textarea>
            <input type="submit" value="Apply Leave" />
        </form>
    </div>

    <footer>
        <p>&copy; 2025 CBTS Employee Leave System</p>
    </footer>
</body>
</html>
