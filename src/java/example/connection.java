package example;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class connection {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/school?useSSL=false"; // Update if necessary
    private static final String DB_USER = "root"; // Your database username
    private static final String DB_PASSWORD = ""; // Your database password
    
    static {
        try {
            // Load the MySQL JDBC driver
            Class.forName("com.mysql.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("MySQL JDBC Driver not found");
            e.printStackTrace(); // Log driver loading error
        }
    }

    public static Connection getConnection() throws SQLException {
        Connection connection = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
        if (connection != null) {
            System.out.println("Successfully connected to the database!");
        }
        return connection;
    }

    public static void testConnection() {
        try (Connection conn = getConnection()) {
            // Just testing connection, no operations needed here
            // Close happens automatically due to try-with-resources
        } catch (SQLException e) {
            System.err.println("Connection failed: " + e.getMessage());
        }
    }
}