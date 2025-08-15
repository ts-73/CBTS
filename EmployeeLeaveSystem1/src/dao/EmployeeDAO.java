package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import org.omg.CORBA.portable.InputStream;

import model.Employee;

import config.DBUtil;

public class EmployeeDAO {

    // Add new employee
	public boolean addEmployee(Employee emp) {
	    String sql = "INSERT INTO employee (emp_id, name, email, phone_number, permanent_address, current_address, password, photo) " +
	                 "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

	    try (Connection conn = DBUtil.getConnection();
	         PreparedStatement ps = conn.prepareStatement(sql)) {

	        ps.setString(1, emp.getEmpId());
	        ps.setString(2, emp.getName());
	        ps.setString(3, emp.getEmail());
	        ps.setString(4, emp.getPhoneNumber()); // ✅ Important
	        ps.setString(5, emp.getPermanentAddress());
	        ps.setString(6, emp.getCurrentAddress());
	        ps.setString(7, emp.getPassword());

	        if (emp.getPhoto() != null) {
	            ps.setBlob(8, emp.getPhoto());
	        } else {
	            ps.setNull(8, java.sql.Types.BLOB);
	        }

	        return ps.executeUpdate() > 0;

	    } catch (Exception e) {
	        e.printStackTrace();
	        return false;
	    }
	}
	public byte[] getEmployeePhoto(String empId) {
	    byte[] photo = null;
	    try (Connection con = DBUtil.getConnection();
	         PreparedStatement ps = con.prepareStatement("SELECT photo FROM employee WHERE emp_id=?")) {
	        ps.setString(1, empId);
	        ResultSet rs = ps.executeQuery();
	        if (rs.next()) {
	            photo = rs.getBytes("photo");
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return photo;
	}


    // Retrieve all employees
 // Get all employees
    public List<Employee> getAllEmployees() {
        List<Employee> employees = new ArrayList<>();
        String sql = "SELECT emp_id, name, email, phone_number, reporting_manager_id FROM employee";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Employee emp = new Employee();
                emp.setEmpId(rs.getString("emp_id"));
                emp.setName(rs.getString("name"));
                emp.setEmail(rs.getString("email"));
                emp.setPhoneNumber(rs.getString("phone_number"));
                emp.setReportingManagerId(rs.getString("reporting_manager_id"));
                employees.add(emp);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return employees;
    }

    
 // Get employee by ID
    public Employee getEmployeeById(String empId) {
        String sql = "SELECT emp_id, name, email, phone_number, current_address, permanent_address, photo FROM employee WHERE emp_id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, empId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Employee emp = new Employee();
                    emp.setEmpId(rs.getString("emp_id"));
                    emp.setName(rs.getString("name"));
                    emp.setEmail(rs.getString("email"));
                    emp.setPhoneNumber(rs.getString("phone_number"));
                    emp.setCurrentAddress(rs.getString("current_address"));
                    emp.setPermanentAddress(rs.getString("permanent_address"));
                    
                    emp.setPhoto(rs.getBinaryStream("photo"));
                    return emp;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // Update employee profile
    public boolean updateEmployeeProfile(Employee emp) {
        String sql = "UPDATE employee SET email=?, current_address=?, photo=? WHERE emp_id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, emp.getEmail());
            ps.setString(2, emp.getCurrentAddress());

            if (emp.getPhoto() != null) {
                ps.setBlob(3, emp.getPhoto());
            } else {
                ps.setNull(3, java.sql.Types.BLOB);
            }

            ps.setString(4, emp.getEmpId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
// Validate employee login
    public Employee validateEmployee(String empId, String password) {
        String sql = "SELECT emp_id, name FROM employee WHERE emp_id=? AND password=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, empId);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Employee emp = new Employee();
                    emp.setEmpId(rs.getString("emp_id"));
                    emp.setName(rs.getString("name"));
                    return emp;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

 // Update employee details
    public boolean updateEmployee(Employee emp) {
        String sql = "UPDATE employee SET name=?, phone_number=?, email=?, photo=?, reporting_manager_id=? WHERE emp_id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, emp.getName());
            ps.setString(2, emp.getPhoneNumber());
            ps.setString(3, emp.getEmail());

            if (emp.getPhoto() != null) {
                ps.setBlob(4, emp.getPhoto());
            } else {
                ps.setNull(4, java.sql.Types.BLOB);
            }

            ps.setString(5, emp.getReportingManagerId());
            ps.setString(6, emp.getEmpId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Optionally, you can add updateEmployee and deleteEmployee methods here for full CRUD
}
