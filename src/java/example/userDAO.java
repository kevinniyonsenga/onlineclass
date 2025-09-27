package example;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class userDAO {
    final private String dbURL = "jdbc:mysql://localhost:3306/school";
    final private String dbUser = "root"; // Update with your DB username
    final private String dbPassword = ""; // Update with your DB password

    public List<user> getAllUsers() {
        List<user> users = new ArrayList<>();
        String sql = "SELECT * FROM students"; // Ensure this matches your table structure
        try (Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                int id = rs.getInt("id");
                String fullname = rs.getString("fullname");
                String email = rs.getString("email");
                String username = rs.getString("username");
                int regnumber = rs.getInt("regnumber");
                users.add(new user(id, fullname, email, username, regnumber));
            }
        } catch (SQLException e) {
            e.printStackTrace(); // Log the exception
        }
        return users;
    }

    public void addUser(String fullname, String email, String username, int regnumber) {
        String sql = "INSERT INTO students (fullname, email, username, regnumber) VALUES (?, ?, ?, ?)";
        try (Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, fullname);
            stmt.setString(2, email);
            stmt.setString(3, username);
            stmt.setInt(4, regnumber);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace(); // Log the exception
        }
    }

    public user getUserById(int id) {
        user user = null;
        String sql = "SELECT * FROM students WHERE id = ?";
        try (Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                String fullname = rs.getString("fullname");
                String email = rs.getString("email");
                String username = rs.getString("username");
                int regnumber = rs.getInt("regnumber");
                user = new user(id, fullname, email, username, regnumber);
            }
        } catch (SQLException e) {
            e.printStackTrace(); // Log the exception
        }
        return user;
    }

    public void updateUser(int id, String fullname, String email, String username, int regnumber) {
        String sql = "UPDATE students SET fullname = ?, email = ?, username = ?, regnumber = ? WHERE id = ?";
        try (Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, fullname);
            stmt.setString(2, email);
            stmt.setString(3, username);
            stmt.setInt(4, regnumber);
            stmt.setInt(5, id);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace(); // Log the exception
        }
    }

    public void deleteUser(int id) {
        String sql = "DELETE FROM students WHERE id = ?";
        try (Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace(); // Log the exception
        }
    }
}
