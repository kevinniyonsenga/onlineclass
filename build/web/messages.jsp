<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ include file="header1.jsp" %>

<%
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    try {
        conn = DBUtil.getConnection();
        
        // Mark all unchecked claims as viewed
        String updateSql = "UPDATE claim SET checked = 1 WHERE checked = 0";
        PreparedStatement updateStmt = conn.prepareStatement(updateSql);
        updateStmt.executeUpdate();
        updateStmt.close();
        
        // Join claim and students table
        String sql = "SELECT claim.*, students.username FROM claim " +
                     "JOIN students ON claim.attendance_id = students.id " +
                     "ORDER BY date DESC";
        pstmt = conn.prepareStatement(sql);
        rs = pstmt.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Messages - EduConnect</title>
    <style>
        table {
            width: 950px;
            border-collapse: collapse;
            margin-left: 270px;
        }
        table, th, td {
            border: 1px solid #ccc;
        }
        th, td {
            padding: 12px;
            text-align: left;
        }
        tr:hover {
            background-color: #fbcbc9;
        }
        tr a {
            color: #0093cb;
            text-decoration: none;
            margin-right: 10px;
        }
        tr a:hover {
            background-color: #0eff00;
        }
        .b h1 {
            margin-bottom: 20px;
            margin-left: 300px;
            color: red;
        }
        .delete-button {
            background-color: red;
            border-radius: 10px;
            color: white;
            border: none;
            padding: 8px 16px;
            cursor: pointer;
        }
        .delete-button:hover {
            background-color: darkred;
        }
    </style>
</head>
<body>
    <div class="b">
        <h1>Inbox Messages</h1>
    </div>
    <table>
        <tr>
            <th>Claim ID</th>
            <th>Student ID</th>
            <th>Username</th>
            <th>Message</th>
            <th>Date</th>
            <th>Action</th>
        </tr>

<%
    int counter = 1;
    while (rs.next()) {
%>
        <tr>
            <td><%= counter %></td>
            <td><%= rs.getInt("attendance_id") %></td>
            <td><%= rs.getString("username") %></td>
            <td><%= rs.getString("message") %></td>
            <td><%= rs.getTimestamp("date") %></td>
            <td>
                <form action="deleteMessage.jsp" method="post" style="display:inline;">
                    <input type="hidden" name="claim_id" value="<%= rs.getInt("claim_id") %>" />
                    <button type="submit" class="delete-button" onclick="return confirm('Are you sure you want to delete this message?');">Delete</button>
                    <a href="manageAttendance.jsp">correct....</a>
                </form>
            </td>
        </tr>
<%
        counter++;
    }
%>

    </table>
</body>
</html>

<%
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException e) { e.printStackTrace(); }
        if (pstmt != null) try { pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
        if (conn != null) try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>

<%@ include file="footer.jsp" %>
