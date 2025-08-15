package model;

import java.io.InputStream;

public class Employee {

    private String empId;
    private String name;
    private String email;
    private String phoneNumber;
    private String permanentAddress;
    private String currentAddress;
    private String password;
    private String reportingManagerId; // Added field
    private InputStream photo;

    // ===== Getters and Setters =====
    public String getEmpId() { return empId; }
    public void setEmpId(String empId) { this.empId = empId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPhoneNumber() { return phoneNumber; }
    public void setPhoneNumber(String phoneNumber) { this.phoneNumber = phoneNumber; }

    public String getPermanentAddress() { return permanentAddress; }
    public void setPermanentAddress(String permanentAddress) { this.permanentAddress = permanentAddress; }

    public String getCurrentAddress() { return currentAddress; }
    public void setCurrentAddress(String currentAddress) { this.currentAddress = currentAddress; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getReportingManagerId() { return reportingManagerId; }
    public void setReportingManagerId(String reportingManagerId) { this.reportingManagerId = reportingManagerId; }

    public InputStream getPhoto() { return photo; }
    public void setPhoto(InputStream photo) { this.photo = photo; }
}
