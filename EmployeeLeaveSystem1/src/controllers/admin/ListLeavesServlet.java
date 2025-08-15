package controllers.admin;

import dao.LeaveDAO;
import model.LeaveRequest;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/listLeaves")
public class ListLeavesServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        LeaveDAO leaveDAO = new LeaveDAO();
        List<LeaveRequest> leaveRequests = leaveDAO.getAllLeaves();

        request.setAttribute("leaveRequests", leaveRequests);
        request.getRequestDispatcher("/WEB-INF/admin/manage_leaves.jsp").forward(request, response);
    }
}

