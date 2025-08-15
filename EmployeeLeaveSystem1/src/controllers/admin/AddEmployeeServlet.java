package controllers.admin;

import dao.EmployeeDAO;
import model.Employee;
import util.IdGenerator;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.IOException;
import java.io.InputStream;

@WebServlet("/admin/add-employee")
@MultipartConfig(maxFileSize = 16177215) // ~16MB
public class AddEmployeeServlet extends HttpServlet {

    private EmployeeDAO employeeDAO = new EmployeeDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String empId = IdGenerator.generateEmpId();
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phoneNumber = request.getParameter("phoneNumber");
        String permanentAddress = request.getParameter("permanentAddress");
        String currentAddress = request.getParameter("currentAddress");
        String password = request.getParameter("password");

        Part photoPart = request.getPart("photo");
        InputStream photoStream = null;
        if (photoPart != null && photoPart.getSize() > 0) {
            photoStream = photoPart.getInputStream();
        }

        Employee emp = new Employee();
        emp.setEmpId(empId);
        emp.setName(name);
        emp.setEmail(email);
        emp.setPhoneNumber(phoneNumber);
        emp.setPermanentAddress(permanentAddress);
        emp.setCurrentAddress(currentAddress);
        emp.setPassword(password);
        emp.setPhoto(photoStream);

        boolean added = employeeDAO.addEmployee(emp);

        if (added) {
            request.setAttribute("success", "Employee added successfully: " + empId);
        } else {
            request.setAttribute("error", "Failed to add employee.");
        }

        request.getRequestDispatcher("/admin/add_employee.jsp").forward(request, response);
    }
}
