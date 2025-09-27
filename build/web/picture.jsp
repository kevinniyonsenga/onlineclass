<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, classes.DBUtil" %>
<%
// Database operations
String username = (String) session.getAttribute("username");
String fullName = "";
String regnumber = ""; 
String imagePath = ""; // Default image path

if (username != null) {
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    
    try {
        conn = DBUtil.getConnection();
        // Modified SQL to include image path
        String sql = "SELECT fullname, regnumber, images FROM students WHERE username = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, username);
        rs = pstmt.executeQuery();
        
        if (rs.next()) {
            fullName = rs.getString("fullname");
            if (rs.getString("regnumber") != null) {
                regnumber = rs.getString("regnumber");
            }
            // Get image path if exists
            if (rs.getString("images") != null && !rs.getString("images").isEmpty()) {
                imagePath = rs.getString("images");
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        // Close resources
        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Student Profile</title>
    <style>
        .profile-container {
            display: flex;
            align-items: center;
            gap: 20px;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 8px;
            max-width: 600px;
            margin: 20px auto;
        }
        .profile-image {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid #4CAF50;
        }
        .profile-info {
            line-height: 1.6;
        }
        .info-label {
            font-weight: bold;
            color: #555;
        }
    </style>
</head>
<body>
    <div class="profile-container">
        <!-- Student Image -->
        <img src="<%= imagePath %>" alt="Profile Image" class="profile-image" 
             onerror="this.src='default_profile.jpg'">
        
        <!-- Student Information -->
        <div class="profile-info">
            <div>
                <span class="info-label">Registration Number:</span>
                <span><%= regnumber %></span>
            </div>
            <div>
                <span class="info-label">Full Name:</span>
                <span><%= fullName %></span>
            </div>
            <div>
                <span class="info-label">Username:</span>
                <span><%= username %></span>
            </div>
        </div>
    </div>
</body>
</html>