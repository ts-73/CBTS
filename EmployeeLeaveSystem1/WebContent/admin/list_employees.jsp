<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Employee" %>
<%@ page import="dao.EmployeeDAO" %>
<%@ include file="partials.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Employees</title>
    <link rel="icon" type="image/png" href="assets/img/logo.png"/>
    
    <style>
        body, html {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #eaf0f8;
            height: 100%;
        }

        .content {
            padding: 80px 20px 100px 20px;
            max-width: 95%;
            margin: auto;
            overflow-x: auto;
        }

        h1 {
            text-align: center;
            color: #0066cc;
            margin-bottom: 30px;
        }

        /* Search bar styling */
        .search-container {
            text-align: center;
            margin-bottom: 20px;
        }

        input[name="search"] {
            padding: 8px;
            width: 250px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 0.9rem;
            margin-right: 8px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: #ffffff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 6px 20px rgba(0,0,0,0.15);
            animation: fadeIn 0.8s ease-in-out;
        }

        th, td {
            padding: 14px 16px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        th {
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
            color: white;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.9rem;
        }

        tr:nth-child(even) {
            background-color: rgba(33,150,243,0.05);
        }

        tr:hover {
            background-color: rgba(33,150,243,0.1);
            transition: background 0.3s ease;
        }

        .btn, .action-btn {
            display: inline-block;
            padding: 8px 16px;
            border-radius: 8px;
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
            color: white;
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 500;
            transition: all 0.3s ease;
            margin: 0 5px;
        }

        .btn:hover, .action-btn:hover {
            background: linear-gradient(135deg, #2196f3, #0d47a1, #4fb3f6);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(33,150,243,0.4);
        }

        img {
            border-radius: 8px;
            border: 2px solid #ddd;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        footer {
            bottom: 0;
            left: 0;
            width: 100%;
            height: 60px;
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
            color: white;
            text-align: center;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1rem;
            box-shadow: 0 -4px 10px rgba(0,0,0,0.2);
        }

        @media (max-width: 768px) {
            .content {
                padding: 100px 10px 100px 10px;
            }
            th, td {
                padding: 10px 8px;
            }
        }
    </style>
</head>
<body>

    <div class="content">
        <h1>Manage Employees</h1>

        <!-- Search Form -->
        <div class="search-container">
            <form method="get" action="">
                <input type="text" name="search" placeholder="Search by ID or Name"
                       value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                <button type="submit" class="btn">Search</button>
            </form>
        </div>

        <%
            EmployeeDAO dao = new EmployeeDAO();
            List<Employee> employees = dao.getAllEmployees();

            String search = request.getParameter("search");
            if (search != null && !search.trim().isEmpty()) {
                String searchLower = search.toLowerCase(); // avoid reassigning original
                employees.removeIf(emp -> 
                    !(String.valueOf(emp.getEmpId()).toLowerCase().contains(searchLower) || 
                      emp.getName().toLowerCase().contains(searchLower))
                );
            }
        %>

        <table>
            <tr>
                <th>Photo</th>
                <th>Employee ID</th>
                <th>Name</th>
                <th>Mobile</th>
                <th>Email</th>
                <th>Reporting Manager ID</th>
                <th>Actions</th>
            </tr>
            <%
                for (Employee emp : employees) {
            %>
            <tr>
                <td>
                    <img src="<%=request.getContextPath()%>/admin/ProfileServlet?photoId=<%=emp.getEmpId()%>" width="60" height="60">
                </td>
                <td><%=emp.getEmpId()%></td>
                <td><%=emp.getName()%></td>
                <td><%=emp.getPhoneNumber()%></td>
                <td><%=emp.getEmail()%></td>
                <td><%=emp.getReportingManagerId()%></td>
                <td>
                    <a class="btn" href="<%=request.getContextPath()%>/admin/ProfileServlet?empId=<%=emp.getEmpId()%>">View Profile</a>
                    <a class="action-btn" href="UpdateEmployeeServlet?empId=<%= emp.getEmpId() %>">Edit</a>
                </td>
            </tr>
            <% } %>
        </table>
    </div>

    <footer>
        &copy; 2025 CBTS Employee Management System
    </footer>

</body>
</html>
