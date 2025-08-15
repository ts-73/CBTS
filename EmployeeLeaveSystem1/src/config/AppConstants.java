package config;

public class AppConstants {

    // Session keys
    public static final String SESSION_ADMIN = "loggedAdmin";
    public static final String SESSION_EMPLOYEE = "loggedEmployee";

    // Leave types
    public static final String LEAVE_TYPE_CASUAL = "Casual Leave";
    public static final String LEAVE_TYPE_SICK = "Sick Leave";
    public static final String LEAVE_TYPE_EARNED = "Earned Leave";

    // Leave limits per year
    public static final int MAX_CASUAL_LEAVES_PER_YEAR = 12;
    public static final int MAX_SICK_LEAVES_PER_YEAR = 10;
    public static final int MAX_EARNED_LEAVES_PER_YEAR = 15;

    // Email notifications
    public static final String EMAIL_SUBJECT_APPROVED = "Leave Application Approved";
    public static final String EMAIL_SUBJECT_REJECTED = "Leave Application Rejected";

    // Employee ID
    public static final String EMPLOYEE_ID_PREFIX = "CBTS";

    // File upload settings
    public static final String UPLOAD_DIRECTORY = "uploads";
    public static final long MAX_FILE_SIZE = 5 * 1024 * 1024; // 5 MB

    // Date format
    public static final String DATE_FORMAT = "yyyy-MM-dd";

    // Database config keys (for db.properties)
    public static final String DB_URL = "db.url";
    public static final String DB_USERNAME = "db.username";
    public static final String DB_PASSWORD = "db.password";

    private AppConstants() {
        // Prevent instantiation
    }
}
