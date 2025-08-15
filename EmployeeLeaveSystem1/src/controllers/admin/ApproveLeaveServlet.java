package controllers.admin;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.LeaveDAO;

@WebServlet("/approveLeave")
public class ApproveLeaveServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String leaveIdStr = request.getParameter("leaveId");
        String status = request.getParameter("status"); // APPROVED or REJECTED

        if (leaveIdStr == null || status == null) {
            response.sendRedirect("admin/dashboard.jsp?error=Missing+parameters");
            return;
        }

        try {
            int leaveId = Integer.parseInt(leaveIdStr);

            LeaveDAO leaveDAO = new LeaveDAO();
            boolean updated = leaveDAO.updateLeaveStatus(leaveId, status);

            if (updated) {
                response.sendRedirect("admin/dashboard.jsp?success=Leave+status+updated");
            } else {
                response.sendRedirect("admin/dashboard.jsp?error=Unable+to+update+status");
            }

        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("admin/dashboard.jsp?error=Invalid+leave+ID");
        }
    }
}
