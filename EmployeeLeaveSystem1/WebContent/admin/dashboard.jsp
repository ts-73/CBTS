<%@ page import="dao.EmployeeDAO" %>
<%@ page import="dao.LeaveDAO" %>
<%@ page import="model.Employee" %>
<%@ page import="model.LeaveRequest" %>
<%@ include file="partials.jsp" %>
<%@ page import="java.util.List" %>

<%
    EmployeeDAO empDao = new EmployeeDAO();
    List<Employee> allEmployees = empDao.getAllEmployees();
    int totalEmployees = allEmployees != null ? allEmployees.size() : 0;

    LeaveDAO leaveDao = new LeaveDAO();
    List<LeaveRequest> allLeaves = leaveDao.getAllLeaves();

    int pendingLeaves = 0;
    int approvedLeaves = 0;
    int rejectedLeaves = 0;

    if (allLeaves != null) {
        for (LeaveRequest leave : allLeaves) {
            if (leave.getStatus().equalsIgnoreCase("Pending")) {
                pendingLeaves++;
            } else if (leave.getStatus().equalsIgnoreCase("Approved")) {
                approvedLeaves++;
            } else if (leave.getStatus().equalsIgnoreCase("Rejected")) {
                rejectedLeaves++;
            }
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
        <title>Admin Dashboard - Employee Leave System</title>

  
 
    <link rel="icon" type="image/png" href="assets/img/logo.png"/>

    

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background-color: #eaf0f8;
            color: #333;
        }

        .container {
            max-width: 1200px;
            margin: auto;
            padding: 20px;
        }

        h2 {
            text-align: center;
            color: #0066cc;
            margin-bottom: 20px;
        }

        /* Dashboard Cards */
        .dashboard-cards {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
            margin-bottom: 40px;
        }

        .card {
            flex: 1 1 200px;
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
            color: white;
            padding: 20px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            cursor: pointer;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.15);
        }
        .card h3 {
            margin: 0 0 10px;
        }
        .card p {
            font-size: 1.8rem;
            font-weight: bold;
        }

        /* Table Styling */
        table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px;
            text-align: center;
        }

        th {
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f5f8fc;
        }

        tr:hover {
            background-color: #e0eaf4;
        }

        /* Footer */
        footer {
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
            color: white;
            text-align: center;
            padding: 20px;
            font-size: 18px;
            position: fixed;
            bottom: 0;
            left: 0;
            width: 100%;
        }

        @media (max-width: 768px) {
            .dashboard-cards {
                flex-direction: column;
            }
        }
    </style>

    <script>
        function showAlert(msg) {
            alert(msg);
        }
    </script>
</head>
<body>
<div class="container">
    <h2>Admin Dashboard</h2>

    <!-- Summary Cards -->
    <div class="dashboard-cards">
        <div class="card" onclick="showAlert('Total Employees: <%= totalEmployees %>')">
            <h3>Total Employees</h3>
            <p><%= totalEmployees %></p>
        </div>
        <div class="card" onclick="showAlert('Pending Leaves: <%= pendingLeaves %>')">
            <h3>Pending Leaves</h3>
            <p><%= pendingLeaves %></p>
        </div>
        <div class="card" onclick="showAlert('Approved Leaves: <%= approvedLeaves %>')">
            <h3>Approved Leaves</h3>
            <p><%= approvedLeaves %></p>
        </div>
        <div class="card" onclick="showAlert('Rejected Leaves: <%= rejectedLeaves %>')">
            <h3>Rejected Leaves</h3>
            <p><%= rejectedLeaves %></p>
        </div>
    </div>

    <!-- Recent Leaves Table -->
    <h3>Recent Leave Requests</h3>
    <table>
        <tr>
            <th>Leave ID</th>
            <th>Employee ID</th>
            <th>Name</th>
            <th>Type</th>
            <th>Start Date</th>
            <th>End Date</th>
            <th>Status</th>
        </tr>
        <%
            if (allLeaves != null && !allLeaves.isEmpty()) {
                for (LeaveRequest leave : allLeaves) {
                    Employee emp = empDao.getEmployeeById(leave.getEmpId());
        %>
        <tr>
            <td><%= leave.getLeaveId() %></td>
            <td><%= leave.getEmpId() %></td>
            <td><%= emp != null ? emp.getName() : "N/A" %></td>
            <td><%= leave.getLeaveType() %></td>
            <td><%= leave.getStartDate() %></td>
            <td><%= leave.getEndDate() %></td>
            <td><%= leave.getStatus() %></td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="7" style="text-align:center;">No leave requests found.</td>
        </tr>
        <%
            }
        %>
    </table>
</div>

<footer>
    &copy; 2025 CBTS Employee Management System
</footer>
</body>
</html>
