package controllers.employee;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.LeaveDAO;
import model.LeaveRequest;

@WebServlet("/employee/applyLeave")
public class ApplyLeaveServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("empId") == null) {
            response.sendRedirect(request.getContextPath() + "/employee/login.jsp");
            return;
        }

        String empId = (String) session.getAttribute("empId");
        String leaveType = request.getParameter("leaveType");
        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");
        String reason = request.getParameter("reason");

        if (leaveType == null || startDateStr == null || endDateStr == null || reason == null) {
            response.sendRedirect("apply_leave.jsp?error=All+fields+are+required");
            return;
        }

        try {
            Date startDate = Date.valueOf(startDateStr);
            Date endDate = Date.valueOf(endDateStr);

            LeaveRequest leave = new LeaveRequest();
            leave.setEmpId(empId);
            leave.setLeaveType(leaveType);
            leave.setStartDate(startDate);
            leave.setEndDate(endDate);
            leave.setReason(reason);
            leave.setStatus("PENDING");

            LeaveDAO dao = new LeaveDAO();
            boolean applied = dao.applyLeave(leave);

            if (applied) {
                response.sendRedirect("myLeaves.jsp?success=Leave+applied+successfully");
            } else {
                response.sendRedirect("apply/leave.jsp?error=Unable+to+apply+leave");
            }

        } catch (IllegalArgumentException e) {
            e.printStackTrace();
            response.sendRedirect("apply/leave.jsp?error=Invalid+dates");
        }
    }
}
