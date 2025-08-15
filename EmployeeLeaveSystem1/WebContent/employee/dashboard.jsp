<%@ page import="java.util.List" %>
<%@ page import="model.LeaveRequest" %>
<%@ page import="dao.LeaveDAO" %>
<%@ page import="model.Employee" %>
<%@ page import="dao.EmployeeDAO" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    if (session == null || session.getAttribute("empId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String empId = (String) session.getAttribute("empId");
    String name = (String) session.getAttribute("name");

    EmployeeDAO empDao = new EmployeeDAO();
    Employee emp = empDao.getEmployeeById(empId);

    LeaveDAO leaveDAO = new LeaveDAO();
    List<LeaveRequest> leaves = leaveDAO.getLeavesByEmployee(empId);

    int pending = 0, approved = 0, rejected = 0;
    int casualUsed = 0, sickUsed = 0, paidUsed = 0;

    if (leaves != null) {
        for (LeaveRequest leave : leaves) {
            String status = leave.getStatus();
            if (status != null) {
                switch (status.toUpperCase()) {
                    case "PENDING": pending++; break;
                    case "APPROVED": approved++; break;
                    case "REJECTED": rejected++; break;
                }
            }
            String type = leave.getLeaveType();
            if (type != null) {
                switch (type.toUpperCase()) {
                    case "CASUAL": casualUsed++; break;
                    case "SICK": sickUsed++; break;
                    case "PAID": paidUsed++; break;
                }
            }
        }
    }

    int casualTotal = 12, sickTotal = 8, paidTotal = 4;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Dashboard</title>
<link rel="icon" type="image/png" href="assets/img/logo.png"/>
<style>
footer {
     background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
    color: white;
    text-align: center;
    padding: 25px; /* taller footer */
    font-size: 18px; /* bigger text */
}
/* Navbar */
.admin-nav {
    background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
    color: white;
    padding: 1.5rem 2rem; /* increased padding */
    position: sticky;
    top: 0;
    z-index: 1000;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    font-family: 'Segoe UI', Arial, sans-serif;
}
.nav-header { display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; }
.admin-info { font-size: clamp(16px, 2.5vw, 20px); font-weight: bold; } /* bigger text */
.hamburger { font-size: 28px; cursor: pointer; display: none; color: white; }
.nav-links { list-style: none; padding: 0; margin: 0; display: flex; flex-direction: row; flex-wrap: wrap; }
.nav-links li { margin-left: clamp(15px, 2.5vw, 35px); }
.nav-links li a { color: white; text-decoration: none; font-weight: bold; padding: 0.6rem 1rem; border-radius: 4px; background-color: rgba(255,255,255,0.15); transition: all 0.3s ease; font-size: clamp(14px, 1.5vw, 16px); }
.nav-links li a:hover { background-color: white; color: #0a3d62; transform: scale(1.05); }

/* Responsive Nav */
@media (max-width: 900px) { .hamburger { display: block; } .nav-links { flex-direction: column; width: 100%; margin-top: 10px; display: none; background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1); border-radius: 0 0 10px 10px; padding: 10px 0; } .nav-links.show { display: flex; } .nav-links li { margin: 10px 0; text-align: center; } .nav-links li a { display: block; width: 90%; margin: 0 auto; } }
@media (max-width: 500px) { .admin-info { font-size: 14px; text-align: center; width: 100%; margin-bottom: 10px; } .hamburger { font-size: 24px; } }

/* Main Content */
body { margin:0; background-color:#f4f8ff; font-family:'Segoe UI', Arial, sans-serif; color:#003366; }
main { padding: 20px 30px; }
h2 { border-bottom: 2px solid #0066cc; padding-bottom: 5px; color: #003366; }
section { background: rgba(255,255,255,0.95); padding: 15px; margin-bottom: 20px; border-radius: 15px; box-shadow: 0 8px 25px rgba(0,0,0,0.1); animation: fadeIn 0.8s ease-in-out; }
@keyframes fadeIn { from { opacity:0; transform:translateY(-15px);} to{opacity:1; transform:translateY(0);} }

/* Leave Summary Blocks */
.leave-summary-container { display:flex; flex-wrap:wrap; gap:20px; margin-top:15px; }
.leave-block { flex:1; min-width:150px; text-align:center; padding:20px; border-radius:15px; color:white; font-weight:bold; box-shadow:0 5px 15px rgba(0,0,0,0.15); cursor:pointer; animation: fadeInUp 0.8s ease forwards; transition: transform 0.3s ease, box-shadow 0.3s ease; }
.leave-block:hover { transform:translateY(-5px); box-shadow:0 8px 25px rgba(0,0,0,0.2); }
.leave-block h3 { margin-bottom:10px; font-size:1.2rem; }
.leave-block p { font-size:1.5rem; margin:0; }
.pending { background: linear-gradient(135deg, #4fb3f6,#2196f3); }
.approved { background: linear-gradient(135deg, #0d47a1,#1976d2); }
.rejected { background: linear-gradient(135deg, #f44336,#e53935); }
@keyframes fadeInUp { from {opacity:0; transform:translateY(20px);} to {opacity:1; transform:translateY(0);} }

/* Leave Balance Cards */
.leave-balance { display:flex; gap:15px; flex-wrap:wrap; }
.leave-card { flex:1; background:white; border:1px solid #cce0ff; padding:12px; border-radius:10px; text-align:center; font-weight:bold; color:#003366; box-shadow:0 5px 15px rgba(0,0,0,0.05); transition: transform 0.3s ease, box-shadow 0.3s ease; }
.leave-card:hover { transform: translateY(-3px); box-shadow:0 8px 20px rgba(0,0,0,0.15); }

/* Table Styling */
table { width:100%; border-collapse: collapse; margin-top:15px; background-color:white; border-radius:8px; overflow:hidden; }
table th {  background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
    color: white; padding:10px; }
table td { border:1px solid #cce0ff; padding:8px; text-align:center; }
table tr:nth-child(even) { background-color:#f0f7ff; }

/* Footer */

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
            <li><a href="<%=request.getContextPath()%>/admin/ProfileServlet?empId=<%= emp.getEmpId() %>">Profile</a></li>
            <li><a href="logout.jsp">Logout</a></li>
        </ul>
    </div>
</nav>

<main>
    <!-- Leave Summary -->
    <section>
        <h2>Leave Summary</h2>
        <div class="leave-summary-container">
            <div class="leave-block pending">
                <h3>Pending</h3>
                <p><%= pending %></p>
            </div>
            <div class="leave-block approved">
                <h3>Approved</h3>
                <p><%= approved %></p>
            </div>
            <div class="leave-block rejected">
                <h3>Rejected</h3>
                <p><%= rejected %></p>
            </div>
        </div>
    </section>

    <!-- Leave Balance -->
    <section>
        <h2>Leave Balance / Per Year</h2>
        <div style="display:flex; flex-wrap:wrap; gap:20px; align-items:center;">
            <div class="leave-balance" style="flex:1;">
                <div class="leave-card">Casual Leave: <%= casualUsed %>/<%= casualTotal %></div>
                <div class="leave-card">Sick Leave: <%= sickUsed %>/<%= sickTotal %></div>
                <div class="leave-card">Paid Leave: <%= paidUsed %>/<%= paidTotal %></div>
            </div>
            <div style="flex:1; min-width:250px; max-width:300px; background:white; border:1px solid #cce0ff; padding:10px; border-radius:8px;">
                <canvas id="leavePieChart"></canvas>
            </div>
        </div>
    </section>

    <!-- Recent Leaves -->
    <section>
        <h2>Recent Leaves</h2>
        <table>
            <tr>
                <th>Leave ID</th>
                <th>Type</th>
                <th>Start Date</th>
                <th>End Date</th>
                <th>Reason</th>
                <th>Status</th>
            </tr>
            <%
                if (leaves != null && !leaves.isEmpty()) {
                    for (LeaveRequest leave : leaves) {
            %>
            <tr>
                <td><%= leave.getLeaveId() %></td>
                <td><%= leave.getLeaveType() %></td>
                <td><%= leave.getStartDate() %></td>
                <td><%= leave.getEndDate() %></td>
                <td><%= leave.getReason() %></td>
                <td><%= leave.getStatus() %></td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="6">No leave records found.</td>
            </tr>
            <%
                }
            %>
        </table>
    </section>
</main>

<footer>
    <p>&copy; 2025 CBTS Employee Leave System</p>
</footer>

<!-- Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
const ctx = document.getElementById('leavePieChart').getContext('2d');
const usedCasual = <%= casualUsed %>;
const usedSick = <%= sickUsed %>;
const usedPaid = <%= paidUsed %>;
new Chart(ctx, {
    type: 'pie',
    data: {
        labels: ['Casual Used','Sick Used','Paid Used'],
        datasets: [{
            data: [usedCasual, usedSick, usedPaid],
            backgroundColor: ['#4fb3f6','#2196f3','#0d47a1'],
            borderColor:'#fff',
            borderWidth:2
        }]
    },
    options: {
        responsive:true,
        plugins: {
            legend:{ position:'bottom', labels:{ color:'#003366', font:{ weight:'bold' } } },
            title:{ display:true, text:'Leave Usage', color:'#003366', font:{ size:16, weight:'bold' } }
        }
    }
});
</script>
</body>
</html>
