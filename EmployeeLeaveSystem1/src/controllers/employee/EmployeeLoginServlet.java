package controllers.employee;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.EmployeeDAO;
import model.Employee;

@WebServlet("/employee/login")
public class EmployeeLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String empId = request.getParameter("empId");
        String password = request.getParameter("password");

        if (empId == null || password == null || empId.isEmpty() || password.isEmpty()) {
            response.sendRedirect("login.jsp?error=Please+enter+both+EmpID+and+Password");
            return;
        }

        EmployeeDAO dao = new EmployeeDAO();
        Employee emp = dao.validateEmployee(empId, password);

        if (emp != null) {
            HttpSession session = request.getSession();
            session.setAttribute("empId", emp.getEmpId());
            session.setAttribute("name", emp.getName());
            response.sendRedirect("dashboard.jsp");
        } else {
            response.sendRedirect("login.jsp?error=Invalid+EmpID+or+Password");
        }
    }
}
