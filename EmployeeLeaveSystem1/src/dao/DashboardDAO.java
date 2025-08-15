package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import model.DashboardStats;

import config.DBUtil;

public class DashboardDAO {

    public DashboardStats getDashboardStats() {
        DashboardStats stats = new DashboardStats();

        try (Connection conn = DBUtil.getConnection()) {

            // Total Employees
            try (PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM employee");
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.setTotalEmployees(rs.getInt(1));
                }
            }

            // Pending Leaves
            try (PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM leave_requests WHERE status='PENDING'");
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.setPendingLeaves(rs.getInt(1));
                }
            }

            // Approved Leaves
            try (PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM leave_requests WHERE status='APPROVED'");
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.setApprovedLeaves(rs.getInt(1));
                }
            }

            // Rejected Leaves
            try (PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM leave_requests WHERE status='REJECTED'");
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.setRejectedLeaves(rs.getInt(1));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return stats;
    }
}
