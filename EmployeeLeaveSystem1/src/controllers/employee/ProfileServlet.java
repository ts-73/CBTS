package controllers.employee;

import java.io.IOException;
import java.io.OutputStream;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.EmployeeDAO;
import model.Employee;

@WebServlet("/employee/ProfileServlet")
@MultipartConfig(maxFileSize = 16177215) // 16MB
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String photoId = request.getParameter("photoId");
        if (photoId != null) {
            servePhoto(photoId, response);
            return;
        }

        // Get empId either from request (admin viewing) or session (employee viewing own)
        String empId = request.getParameter("empId");
        if (empId == null || empId.isEmpty()) {
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("empId") == null) {
                response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
                return;
            }
            empId = (String) session.getAttribute("empId");
        }

        EmployeeDAO dao = new EmployeeDAO();
        Employee emp = dao.getEmployeeById(empId);

        if (emp == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Employee not found");
            return;
        }

        request.setAttribute("emp", emp);
        request.getRequestDispatcher("/employee/profile.jsp").forward(request, response);
    }

    private void servePhoto(String empId, HttpServletResponse response) throws IOException {
        EmployeeDAO dao = new EmployeeDAO();
        byte[] photo = dao.getEmployeePhoto(empId);

        if (photo != null && photo.length > 0) {
            response.setContentType("image/jpeg");
            try (OutputStream out = response.getOutputStream()) {
                out.write(photo);
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("empId") == null) {
            response.sendRedirect(request.getContextPath() + "/employee/login.jsp");
            return;
        }

        String empId = (String) session.getAttribute("empId");
        String mobileNumber = request.getParameter("mobileNumber");

        Employee emp = new Employee();
        emp.setEmpId(empId);
        emp.setPhoneNumber(mobileNumber);

        EmployeeDAO dao = new EmployeeDAO();
        boolean updated = dao.updateEmployee(emp);

        if (updated) {
            response.sendRedirect(request.getContextPath() + "/admin/ProfileServlet?empId=" + empId + "&success=Profile+updated");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/ProfileServlet?empId=" + empId + "&error=Unable+to+update");
        }
    }
}
