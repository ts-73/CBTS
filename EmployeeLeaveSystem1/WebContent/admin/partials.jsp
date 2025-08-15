<%@ page session="false" %>
<%
    HttpSession session = request.getSession(false);
    if (session == null || session.getAttribute("adminId") == null) {
        response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
        return;
    }
    String adminName = (String) session.getAttribute("adminName");
%>



<nav class="admin-nav">
    <div class="nav-header">
        <div class="admin-info">
            Welcome, <strong><%= adminName != null ? adminName : "CODE BINARY TECH SOLUTION PVT LTD" %></strong>
        </div>

        <!-- Hamburger Icon -->
        <div class="hamburger" onclick="toggleMenu()">&#9776;</div>

        <ul class="nav-links" id="navLinks">
            <li><a href="<%= request.getContextPath() %>/admin/dashboard.jsp">Dashboard</a></li>
            <li><a href="<%= request.getContextPath() %>/admin/add_employee.jsp">Add Employee</a></li>
            <li><a href="<%= request.getContextPath() %>/admin/list_employees.jsp">List Employees</a></li>
            <li><a href="<%= request.getContextPath() %>/admin/manage_leaves.jsp">Manage Leaves</a></li>
            <li><a href="<%= request.getContextPath() %>/admin/logout">Logout</a></li>
        </ul>
    </div>
</nav>

<style>
/* Navbar */
.admin-nav {
    background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
    color: white;
    padding: 1rem 1.5rem;
    font-family: Arial, sans-serif;
    position: sticky;
    top: 0;
    z-index: 1000;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

.nav-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
}

.admin-info {
    font-size: clamp(14px, 2vw, 16px);
    font-weight: bold;
}

/* Hamburger */
.hamburger {
    font-size: 28px;
    cursor: pointer;
    display: none;
}

/* Menu Links */
.nav-links {
    list-style: none;
    padding: 0;
    margin: 0;
    display: flex;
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

/* Responsive for Tablets & Mobile */
@media (max-width: 900px) {
    .hamburger {
        display: block;
    }
    .nav-links {
        flex-direction: column;
        width: 100%;
        display: none;
        background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
        border-radius: 0 0 10px 10px;
        padding: 10px 0;
    }
    .nav-links.show {
        display: flex;
    }
    .nav-links li {
        margin: 10px 0;
        text-align: center;
    }
    .nav-links li a {
        width: 90%;
        margin: 0 auto;
    }
}

/* Very Small Screens */
@media (max-width: 500px) {
    .admin-info {
        font-size: 13px;
        text-align: center;
        width: 100%;
        margin-bottom: 10px;
    }
    .hamburger {
        font-size: 24px;
    }
}
</style>

<script>
function toggleMenu() {
    document.getElementById("navLinks").classList.toggle("show");
}
</script>
