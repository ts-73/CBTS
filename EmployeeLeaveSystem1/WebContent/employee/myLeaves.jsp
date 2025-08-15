<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%
    // Check if employee is logged in
    if (session == null || session.getAttribute("empId") == null) {
        response.sendRedirect(request.getContextPath() + "/employee/login.jsp");
        return;
    }

    String empId = (String) session.getAttribute("empId");
    String name = (String) session.getAttribute("name");

    // JDBC connection variables
    String jdbcURL = "jdbc:mysql://localhost:3306/employee_leave_system";
    String jdbcUsername = "root";
    String jdbcPassword = "tiger";

    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Leaves</title>
<link rel="icon" type="image/png" href="assets/img/logo.png"/>

<style>
/* Reset */
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

/* Flex layout for sticky footer */
html, body {
    height: 100%;
}
body {
    display: flex;
    flex-direction: column;
    min-height: 100vh;
    background-color: #f4f8ff;
    font-family: 'Segoe UI', Arial, sans-serif;
    color: #003366;
}

/* Navbar */
.admin-nav {
    background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
    color: white;
    padding: 1.5rem 2rem; /* taller header */
    position: relative;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    font-family: 'Segoe UI', Arial, sans-serif;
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

/* Responsive Nav */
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

/* Main content */
main {
    flex: 1; /* expands to push footer down */
    padding: 20px 30px;
}
h2 {
    border-bottom: 2px solid #0066cc;
    padding-bottom: 5px;
    color: #003366;
    margin-top: 20px;
}

/* Table with curved corners */
table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0;
    margin-top: 15px;
    background-color: white;
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
}
table th {
    background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
    color: white;
    padding: 15px; /* increased padding for taller header */
}
table td {
    border-bottom: 1px solid #cce0ff;
    padding: 10px; /* increased padding for better spacing */
    text-align: center;
}
table tr:last-child td {
    border-bottom: none;
}
table tr:nth-child(even) {
    background-color: #f0f7ff;
}
table tr:hover {
    background-color: #cce0ff;
    transition: background-color 0.3s ease;
}

/* Footer */
footer {
     background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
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
<nav class="admin-nav">
    <div class="nav-header">
        <div class="admin-info">Welcome, <%= name %></div>
        <div class="hamburger" onclick="toggleMenu()">&#9776;</div>
        <ul class="nav-links">
            <li><a href="dashboard.jsp">Dashboard</a></li>
            <li><a href="apply_leave.jsp">Apply Leave</a></li>
            <li><a href="myLeaves.jsp">My Leaves</a></li>
            <li><a href="<%=request.getContextPath()%>/employee/ProfileServlet?empId=<%= empId %>">Profile</a></li>
            <li><a href="logout.jsp">Logout</a></li>
        </ul>
    </div>
</nav>

<!-- Main Content -->
<main>
<h2>My Leave History</h2>
<table>
    <tr>
        <th>Leave ID</th>
        <th>Type</th>
        <th>Start Date</th>
        <th>End Date</th>
        <th>Reason</th>
        <th>Status</th>
        <th>Applied On</th>
    </tr>
<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);

        String sql = "SELECT leave_id, leave_type, start_date, end_date, reason, status, applied_on " +
                     "FROM leave_requests WHERE emp_id = ? ORDER BY applied_on DESC";
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, empId);
        rs = stmt.executeQuery();

        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        SimpleDateFormat datetimeFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm");

        boolean hasRecords = false;
        while (rs.next()) {
            hasRecords = true;
%>
    <tr>
        <td><%= rs.getInt("leave_id") %></td>
        <td><%= rs.getString("leave_type") %></td>
        <td><%= dateFormat.format(rs.getDate("start_date")) %></td>
        <td><%= dateFormat.format(rs.getDate("end_date")) %></td>
        <td><%= rs.getString("reason") %></td>
        <td><%= rs.getString("status") %></td>
        <td><%= datetimeFormat.format(rs.getTimestamp("applied_on")) %></td>
    </tr>
<%
        }
        if (!hasRecords) {
%>
    <tr>
        <td colspan="7" style="text-align:center;">No leave records found.</td>
    </tr>
<%
        }
    } catch (Exception e) {
%>
    <tr>
        <td colspan="7" style="text-align:center; color:red;">Error: <%= e.getMessage() %></td>
    </tr>
<%
    } finally {
        if (rs != null) try { rs.close(); } catch(Exception e) {}
        if (stmt != null) try { stmt.close(); } catch(Exception e) {}
        if (conn != null) try { conn.close(); } catch(Exception e) {}
    }
%>
</table>
</main>

<!-- Footer -->
<footer>
    <p>&copy; 2025 CBTS Employee Leave System</p>
</footer>

</body>
</html>
