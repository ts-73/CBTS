package controllers.admin;

import java.io.IOException;
import java.io.InputStream;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import dao.EmployeeDAO;
import model.Employee;

@WebServlet("/admin/UpdateEmployeeServlet")
@MultipartConfig(maxFileSize = 16177215) // 16MB
public class UpdateEmployeeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Display the update form when GET request is made
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String empId = request.getParameter("empId");
        if (empId == null || empId.trim().isEmpty()) {
            response.sendRedirect("listEmployees?error=Missing+Employee+ID");
            return;
        }

        EmployeeDAO dao = new EmployeeDAO();
        Employee emp = dao.getEmployeeById(empId); // You must have this DAO method

        if (emp == null) {
        	response.sendRedirect("admin/list_employees.jsp?success=Employee+updated");

            return;
        }

        request.setAttribute("emp", emp);
        request.getRequestDispatcher("/admin/edit_employee.jsp").forward(request, response);
    }

    // Handle the POST request to update employee details
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String empId = request.getParameter("empId");
        String name = request.getParameter("name");
        String mobile = request.getParameter("mobile");
        String email = request.getParameter("email");
        String reportingManagerId = request.getParameter("reportingManagerId");
        Part photoPart = request.getPart("photo");

        if (empId == null || empId.isEmpty()) {
        	response.sendRedirect("list_employees.jsp?success=Employee+updated");

            return;
        }

        Employee emp = new Employee();
        emp.setEmpId(empId);
        emp.setName(name);
        emp.setPhoneNumber(mobile);
        emp.setEmail(email);
        emp.setReportingManagerId(reportingManagerId);

        if (photoPart != null && photoPart.getSize() > 0) {
            InputStream inputStream = photoPart.getInputStream();
            emp.setPhoto(inputStream);
        }

        EmployeeDAO dao = new EmployeeDAO();
        boolean updated = dao.updateEmployee(emp);

        if (updated) {
        	response.sendRedirect("list_employees.jsp?success=Employee+updated");

        } else {
            response.sendRedirect("list_employees.jsp?error=Unable+to+update+employee");
        }
    }
}
