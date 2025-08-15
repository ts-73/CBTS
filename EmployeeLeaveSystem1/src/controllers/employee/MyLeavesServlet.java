package controllers.employee;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.LeaveDAO;
import model.LeaveRequest;

@WebServlet("/employee/myLeaves")
public class MyLeavesServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("empId") == null) {
            response.sendRedirect(request.getContextPath() + "/employee/login.jsp");
            return;
        }

        String empId = (String) session.getAttribute("empId");
        LeaveDAO leaveDAO = new LeaveDAO();
        List<LeaveRequest> leaves = leaveDAO.getLeavesByEmployee(empId);

        request.setAttribute("leaves", leaves);
        request.getRequestDispatcher("/WEB-INF/employee/leave_history.jsp").forward(request, response);
    }
}
