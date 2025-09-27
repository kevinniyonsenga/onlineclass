<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, classes.DBUtil" %>
<%@ include file="header1.jsp" %>

<%
    Connection conn = null;
    PreparedStatement pstmt = null;

    try {
        // Get claim_id from request
        String claimId = request.getParameter("claim_id");

        if (claimId != null) {
            // Establish the database connection
            conn = DBUtil.getConnection();
            
            // Prepare the SQL DELETE statement
            String deleteSql = "DELETE FROM claim WHERE claim_id = ?";
            pstmt = conn.prepareStatement(deleteSql);
            pstmt.setInt(1, Integer.parseInt(claimId)); // Set the claim_id parameter
            int rowsAffected = pstmt.executeUpdate(); // Execute the delete operation

            // Check if the deletion was successful
            if (rowsAffected > 0) {
                // Redirect to the message list page after successful deletion
                response.sendRedirect("messages.jsp"); // Change this to your message list page
            } else {
                // If deletion failed, display an error message
                out.println("Error: Unable to delete message.");
            }
        } else {
            // If claim_id is not found, show an error
            out.println("Error: No claim ID provided.");
        }
    } catch (Exception e) {
        e.printStackTrace(); // Print error to server logs
        out.println("Error: An error occurred during deletion.");
    } finally {
        // Close the database resources
        if (pstmt != null) try { pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
        if (conn != null) try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
%>

<%@ include file="footer.jsp" %>
