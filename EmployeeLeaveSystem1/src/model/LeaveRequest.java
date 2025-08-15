package model;

import java.util.Date;

public class LeaveRequest {
    private int leaveId;
    private String empId;
    private String empName; // optional: for join queries
    private String leaveType;
    private Date startDate;
    private Date endDate;
    private String reason;
    private String status;
    private Date appliedOn;

    // Leave ID
    public int getLeaveId() {
        return leaveId;
    }
    public void setLeaveId(int leaveId) {
        this.leaveId = leaveId;
    }

    // Employee ID
    public String getEmpId() {
        return empId;
    }
    public void setEmpId(String empId) {
        this.empId = empId;
    }

    // Employee Name
    public String getEmpName() {
        return empName;
    }
    public void setEmpName(String empName) {
        this.empName = empName;
    }

    // Leave Type
    public String getLeaveType() {
        return leaveType;
    }
    public void setLeaveType(String leaveType) {
        this.leaveType = leaveType;
    }

    // Start Date
    public Date getStartDate() {
        return startDate;
    }
    public void setStartDate(Date startDate) {
        this.startDate = startDate;
    }

    // End Date
    public Date getEndDate() {
        return endDate;
    }
    public void setEndDate(Date endDate) {
        this.endDate = endDate;
    }

    // Reason
    public String getReason() {
        return reason;
    }
    public void setReason(String reason) {
        this.reason = reason;
    }

    // Status
    public String getStatus() {
        return status;
    }
    public void setStatus(String status) {
        this.status = status;
    }

    // Applied On
    public Date getAppliedOn() {
        return appliedOn;
    }
    public void setAppliedOn(Date appliedOn) {
        this.appliedOn = appliedOn;
    }
}
