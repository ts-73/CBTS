<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String leaveId = request.getParameter("leave_id");
    String status = request.getParameter("status");

    String url = "jdbc:mysql://localhost:3306/employee_leave_system";
    String user = "root";
    String pass = "tiger";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(url, user, pass);

        String sql = "UPDATE leave_requests SET status=? WHERE leave_id=?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, status);
        ps.setInt(2, Integer.parseInt(leaveId));

        ps.executeUpdate();
        conn.close();

        // Redirect silently back to manage_leaves.jsp
        response.sendRedirect("manage_leaves.jsp");
        return;
    } catch (Exception e) {
        e.printStackTrace();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Error Updating Leave</title>
    <link rel="icon" type="image/png" href="assets/img/logo.png"/>
    
    <style>
        body {
            background-color: #f4f8ff;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .error-container {
            max-width: 500px;
            margin: 80px auto;
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            text-align: center;
        }
        .error-header {
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
            color: white;
            padding: 15px;
            font-size: 20px;
            font-weight: bold;
            border-radius: 6px 6px 0 0;
        }
        .error-message {
            margin: 20px 0;
            color: #333;
            font-size: 16px;
        }
        .back-btn {
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            transition: background 0.3s ease;
        }
        .back-btn:hover {
            background: linear-gradient(135deg, #2196f3, #0d47a1);
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-header">Error</div>
        <div class="error-message">There was an issue updating the leave status. Please try again.</div>
        <a href="manage_leaves.jsp" class="back-btn">Back to Manage Leaves</a>
    </div>
</body>
</html>
<%
    }
%>
