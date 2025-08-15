package model;

public class DashboardStats {
    private int totalEmployees;
    private int pendingLeaves;
    private int approvedLeaves;
    private int rejectedLeaves;

    public int getTotalEmployees() {
        return totalEmployees;
    }
    public void setTotalEmployees(int totalEmployees) {
        this.totalEmployees = totalEmployees;
    }
    public int getPendingLeaves() {
        return pendingLeaves;
    }
    public void setPendingLeaves(int pendingLeaves) {
        this.pendingLeaves = pendingLeaves;
    }
    public int getApprovedLeaves() {
        return approvedLeaves;
    }
    public void setApprovedLeaves(int approvedLeaves) {
        this.approvedLeaves = approvedLeaves;
    }
    public int getRejectedLeaves() {
        return rejectedLeaves;
    }
    public void setRejectedLeaves(int rejectedLeaves) {
        this.rejectedLeaves = rejectedLeaves;
    }
}
