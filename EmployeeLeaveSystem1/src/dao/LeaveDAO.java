package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.LeaveRequest;
import config.DBUtil;

public class LeaveDAO {

    // Get all leaves (for admin)
	public List<LeaveRequest> getAllLeaves() {
	    List<LeaveRequest> leaves = new ArrayList<>();
	    String sql = "SELECT l.leave_id, l.emp_id, e.name AS emp_name, l.leave_type, " +
	                 "l.start_date, l.end_date, l.reason, l.status, l.applied_on " +
	                 "FROM leave_requests l " +
	                 "LEFT JOIN employee e ON l.emp_id = e.emp_id " +
	                 "ORDER BY l.applied_on DESC";

	    try (Connection conn = DBUtil.getConnection();
	         PreparedStatement ps = conn.prepareStatement(sql);
	         ResultSet rs = ps.executeQuery()) {

	        while (rs.next()) {
	            LeaveRequest leave = new LeaveRequest();
	            leave.setLeaveId(rs.getInt("leave_id"));
	            leave.setEmpId(rs.getString("emp_id"));
	            leave.setEmpName(rs.getString("emp_name") != null ? rs.getString("emp_name") : "N/A");
	            leave.setLeaveType(rs.getString("leave_type"));
	            leave.setStartDate(rs.getDate("start_date"));
	            leave.setEndDate(rs.getDate("end_date"));
	            leave.setReason(rs.getString("reason"));
	            leave.setStatus(rs.getString("status"));
	            leave.setAppliedOn(rs.getTimestamp("applied_on"));
	            leaves.add(leave);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return leaves;
	}

    // Get leaves for a specific employee
    public List<LeaveRequest> getLeavesByEmployee(String empId) {
        List<LeaveRequest> leaves = new ArrayList<>();
        String sql = "SELECT l.leave_id, l.leave_type, l.start_date, l.end_date, l.reason, l.status, l.applied_on, " +
                     "e.name AS emp_name FROM leave_requests l " +
                     "JOIN employee e ON l.emp_id = e.emp_id " +
                     "WHERE l.emp_id=? ORDER BY l.applied_on DESC";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, empId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LeaveRequest leave = new LeaveRequest();
                    leave.setLeaveId(rs.getInt("leave_id"));
                    leave.setEmpId(empId);
                    leave.setEmpName(rs.getString("emp_name"));
                    leave.setLeaveType(rs.getString("leave_type"));
                    leave.setStartDate(rs.getDate("start_date"));
                    leave.setEndDate(rs.getDate("end_date"));
                    leave.setReason(rs.getString("reason"));
                    leave.setStatus(rs.getString("status"));
                    leave.setAppliedOn(rs.getTimestamp("applied_on"));
                    leaves.add(leave);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return leaves;
    }


    // Apply new leave
    public boolean applyLeave(LeaveRequest leave) {
        String sql = "INSERT INTO leave_requests (emp_id, leave_type, start_date, end_date, reason, status) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, leave.getEmpId());
            ps.setString(2, leave.getLeaveType());
            ps.setDate(3, leave.getStartDate() != null ? new java.sql.Date(leave.getStartDate().getTime()) : null);
            ps.setDate(4, leave.getEndDate() != null ? new java.sql.Date(leave.getEndDate().getTime()) : null);
            ps.setString(5, leave.getReason());
            ps.setString(6, leave.getStatus());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Update leave status (approve/reject)
    public boolean updateLeaveStatus(int leaveId, String status) {
        String sql = "UPDATE leave_requests SET status = ? WHERE leave_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, leaveId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
