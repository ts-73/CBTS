<%@ page import="util.IdGenerator" %>
<%@ include file="partials.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add Employee - Admin</title>
   <link rel="icon" type="image/png" href="assets/img/logo.png"/>
    <style>
        /* ===========================
           Add Employee Form Styles
        =========================== */
        body {
            background: #eaf0f8;
            font-family: 'Segoe UI', Arial, sans-serif;
            margin: 0;
            padding: 0;
        }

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
            letter-spacing: 0.5px;
            color: #0d47a1; /* Dark blue header */
        }

        .form-container label {
            display: block;
            margin-top: 12px;
            font-weight: 500;
            font-size: 0.95rem;
            color: #0d47a1; /* Dark blue text */
        }

        .form-container input[type="text"],
        .form-container input[type="email"],
        .form-container input[type="password"],
        .form-container input[type="file"],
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

        .form-container input:focus,
        .form-container textarea:focus {
            border-color: #2196f3;
            box-shadow: 0 0 6px rgba(33,150,243,0.4);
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
            box-shadow: 0 5px 15px rgba(33,150,243,0.4);
        }

        .form-container input[type="submit"]:active {
            transform: scale(0.98);
            box-shadow: 0 3px 10px rgba(33,150,243,0.3);
        }

        /* Footer Styles */
        footer {
            background-color: #0066cc;
            color: white;
            text-align: center;
            padding: 20px;
            font-size: 18px;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Manage Employees</h2>
        <form action="<%= request.getContextPath() %>/admin/add-employee" method="post" enctype="multipart/form-data">

            <label>Employee ID:</label>
            <input type="text" name="empId" value="<%= IdGenerator.generateEmpId() %>" readonly />

            <label>Name:</label>
            <input type="text" name="name" required />

            <label>Email:</label>
            <input type="email" name="email" required />

            <label>Mobile Number:</label>
            <input type="text" name="phoneNumber" required />

            <label>Password:</label>
            <input type="password" name="password" required />

            <label>Permanent Address:</label>
            <textarea name="permanentAddress" rows="2" required></textarea>

            <label>Current Address:</label>
            <textarea name="currentAddress" rows="2" required></textarea>

            <label>Reporting Manager ID:</label>
            <input type="text" name="reportingManagerId" required />

            <label>Photo:</label>
            <input type="file" name="photo" accept="image/*" />

            <input type="submit" value="Add Employee" />
        </form>
    </div>

    <footer>
        &copy; 2025 CBTS Employee Management System
    </footer>

    <!-- ==========================
         Success/Error Alert
    ========================== -->
    <script>
    <% if(request.getAttribute("success") != null){ %>
        alert("<%= request.getAttribute("success") %>");
    <% } %>

    <% if(request.getAttribute("error") != null){ %>
        alert("<%= request.getAttribute("error") %>");
    <% } %>
</script>


</body>
</html>
