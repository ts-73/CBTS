<%@ page import="java.sql.*" %>
<%@ page import="javax.mail.*" %>
<%@ page import="javax.mail.internet.*" %>
<%@ include file="partials.jsp" %>
<html>
<head>
    <title>Manage Leave Requests</title>
    <link rel="icon" type="image/png" href="assets/img/logo.png"/>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; background-color: #eaf0f8; min-height: 100vh; }
        h2 { text-align: center; color: #0066cc; padding: 20px; margin-top: 0; }
        table { border-collapse: collapse; width: 95%; margin: 20px auto; background: white; border-radius: 12px; overflow: hidden; box-shadow: 0 6px 15px rgba(0,0,0,0.2); }
        th, td { border: 1px solid #e1e1e1; padding: 12px; text-align: center; font-size: 14px; }
        th { background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1); color: white; font-size: 15px; }
        tr:nth-child(even) { background-color: #f4f9ff; }
        tr:hover { background-color: #e9f3ff; }
        a.button, a.reject { padding: 8px 14px; color: white; text-decoration: none; border-radius: 25px; font-weight: bold; transition: all 0.3s ease; display: inline-block; }
        a.button { background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1); }
        a.reject { background: linear-gradient(135deg, #ff5f5f, #ff3b3b, #b80000); }
        a.button:hover { color: #2196f3; border: 2px solid #2196f3; background: white; transform: scale(1.05); }
        a.reject:hover { color: #ff3b3b; border: 2px solid #ff3b3b; background: white; transform: scale(1.05); }
        td[colspan] { font-weight: bold; padding: 20px; }
        footer {  bottom: 0; left: 0; width: 100%; height: 60px; background: linear-gradient(135deg, #4fb3f6, #2196f3, #0d47a1); color: white; text-align: center; display: flex; align-items: center; justify-content: center; font-size: 1rem; box-shadow: 0 -4px 10px rgba(0,0,0,0.2); }
    </style>
</head>
<body>

<%
    String message = null;
    String dbUrl = "jdbc:mysql://localhost:3306/employee_leave_system";
    String dbUser = "root";
    String dbPass = "tiger";

    // Process approve/reject
    String leaveId = request.getParameter("leave_id");
    String status = request.getParameter("status");

    if (leaveId != null && status != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);

            // 1. Update leave status
            String sql = "UPDATE leave_requests SET status=? WHERE leave_id=?";
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, status);
            pst.setInt(2, Integer.parseInt(leaveId));
            int rows = pst.executeUpdate();

            if (rows > 0) {
                message = (status.equals("Approved")) ? "Leave request approved successfully!" : "Leave request rejected!";

                // 2. Fetch employee info
                String empEmail = "";
                String empName = "";
                String leaveType = "";
                Date startDate = null;
                Date endDate = null;

                String sqlEmp = "SELECT e.email, e.name, lr.leave_type, lr.start_date, lr.end_date "
                              + "FROM employee e JOIN leave_requests lr ON e.emp_id = lr.emp_id WHERE lr.leave_id=?";
                PreparedStatement pstEmp = conn.prepareStatement(sqlEmp);
                pstEmp.setInt(1, Integer.parseInt(leaveId));
                ResultSet rsEmp = pstEmp.executeQuery();
                if (rsEmp.next()) {
                    empEmail = rsEmp.getString("email");
                    empName = rsEmp.getString("name");
                    leaveType = rsEmp.getString("leave_type");
                    startDate = rsEmp.getDate("start_date");
                    endDate = rsEmp.getDate("end_date");
                }
                rsEmp.close();
                pstEmp.close();

                // 3. Send HTML Email
                if (!empEmail.isEmpty()) {
                    java.util.Properties props = new java.util.Properties();
                    props.put("mail.smtp.auth", "true");
                    props.put("mail.smtp.starttls.enable", "true");
                    props.put("mail.smtp.host", "smtp.gmail.com");
                    props.put("mail.smtp.port", "587");

                    Session mailSession = Session.getInstance(props, new Authenticator() {
                        protected PasswordAuthentication getPasswordAuthentication() {
                            return new PasswordAuthentication(
                                "thamatamlokeshkumar1234@gmail.com", 
                                "jkisbrfckjkupaze"
                            );
                        }
                    });

                    try {
                        Message mailMessage = new MimeMessage(mailSession);
                        mailMessage.setFrom(new InternetAddress("thamatamlokeshkumar1234@gmail.com"));
                        mailMessage.setRecipients(Message.RecipientType.TO, InternetAddress.parse(empEmail));
                        mailMessage.setSubject("Leave Request " + status);

                        // HTML content
                        String htmlContent = "<html>"
                            + "<body style='font-family: Arial, sans-serif; line-height: 1.6;'>"
                            + "<h2 style='color: #0d47a1;'>CBTS Employee Management System</h2>"
                            + "<p>Hello <strong>" + empName + "</strong>,</p>"
                            + "<p>Your leave request (ID: <strong>" + leaveId + "</strong>) has been <strong style='color:" 
                            + (status.equals("Approved") ? "green" : "red") + ";'>" + status.toLowerCase() + "</strong>.</p>"
                            + "<p>Leave Type: <strong>" + leaveType + "</strong></p>"
                            + "<p>Start Date: <strong>" + startDate + "</strong><br>"
                            + "End Date: <strong>" + endDate + "</strong></p>"
                            + "<hr>"
                            + "<p style='font-size: 0.9rem;'>Regards,<br>CBTS Employee Management System</p>"
                            + "</body></html>";

                        mailMessage.setContent(htmlContent, "text/html; charset=utf-8");
                        Transport.send(mailMessage);

                    } catch(Exception e){ e.printStackTrace(); }
                }
            } else {
                message = "Action failed! Please try again.";
            }

            pst.close();
            conn.close();
        } catch(Exception e){ e.printStackTrace(); message = "Error occurred! Please try again."; }
    }
%>

<h2>Employee Leave Requests</h2>

<table>
    <tr>
        <th>Leave ID</th>
        <th>Employee ID</th>
        <th>Employee Name</th>
        <th>Leave Type</th>
        <th>Start Date</th>
        <th>End Date</th>
        <th>Reason</th>
        <th>Status</th>
        <th>Applied On</th>
        <th>Actions</th>
    </tr>

<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);
        Statement stmt = conn.createStatement();
        String sql = "SELECT lr.leave_id, lr.emp_id, e.name AS emp_name, lr.leave_type, lr.start_date, lr.end_date, lr.reason, lr.status, lr.applied_on "
                   + "FROM leave_requests lr JOIN employee e ON lr.emp_id = e.emp_id";
        ResultSet rs = stmt.executeQuery(sql);

        boolean hasData = false;
        while (rs.next()) {
            hasData = true;
%>
    <tr>
        <td><%= rs.getInt("leave_id") %></td>
        <td><%= rs.getString("emp_id") %></td>
        <td><%= rs.getString("emp_name") %></td>
        <td><%= rs.getString("leave_type") %></td>
        <td><%= rs.getDate("start_date") %></td>
        <td><%= rs.getDate("end_date") %></td>
        <td><%= rs.getString("reason") %></td>
        <td><%= rs.getString("status") %></td>
        <td><%= rs.getTimestamp("applied_on") %></td>
        <td>
            <a class="button" href="?leave_id=<%=rs.getInt("leave_id")%>&status=Approved">Approve</a>
            <a class="reject" href="?leave_id=<%=rs.getInt("leave_id")%>&status=Rejected">Reject</a>
        </td>
    </tr>
<%
        }
        if (!hasData) {
%>
    <tr>
        <td colspan="10">No leave requests found.</td>
    </tr>
<%
        }
        rs.close();
        stmt.close();
        conn.close();
    } catch(Exception e){
        e.printStackTrace();
%>
    <tr>
        <td colspan="10" style="color:red;">Error fetching data</td>
    </tr>
<%
    }
%>
</table>

<%
    if(message != null){
%>
<script>
    alert('<%= message %>');
    if(window.history.replaceState){
        const url = new URL(window.location);
        url.search = '';
        window.history.replaceState({}, document.title, url);
    }
</script>
<%
    }
%>

<footer>
    &copy; 2025 CBTS Employee Management System
</footer>
</body>
</html>
