<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Edit Employee</title>
    <link rel="icon" type="image/png" href="assets/img/logo.png"/>
    
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1);
        }

        .container {
            width: 500px;
            margin: 50px auto;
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

        h2 {
            text-align: center;
            margin-bottom: 20px;
            letter-spacing: 0.5px;
            color: #0d47a1;
        }

        label {
            display: block;
            margin-top: 12px;
            font-weight: 500;
            font-size: 0.95rem;
            color: #0d47a1;
        }

        input[type="text"],
        input[type="email"],
        input[type="file"] {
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

        input:focus {
            border-color: #2196f3;
            box-shadow: 0 0 6px rgba(33, 150, 243, 0.4);
        }

        input[type="submit"] {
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

        input[type="submit"]:hover {
            background: linear-gradient(135deg, #2196f3, #0d47a1, #4fb3f6);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(33, 150, 243, 0.4);
        }

        input[type="submit"]:active {
            transform: scale(0.98);
            box-shadow: 0 3px 10px rgba(33, 150, 243, 0.3);
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Edit Employee</h2>
    <form action="${pageContext.request.contextPath}/admin/UpdateEmployeeServlet"
          method="post" enctype="multipart/form-data">
        <input type="hidden" name="empId" value="${emp.empId}" />

        <label>Name:</label>
        <input type="text" name="name" value="${emp.name}" required />

        <label>Mobile:</label>
        <input type="text" name="mobile" value="${emp.phoneNumber}" required />

        <label>Email:</label>
        <input type="email" name="email" value="${emp.email}" required />

        <label>Reporting Manager ID:</label>
        <input type="text" name="reportingManagerId" value="${emp.reportingManagerId}" />

        <label>Photo:</label>
        <input type="file" name="photo" accept="image/*" />

        <input type="submit" value="Update Employee" />
    </form>
</div>
</body>
</html>
