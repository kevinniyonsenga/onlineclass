import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/SubmitAttendance")
public class SubmitAttendance extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/school", "root", "");

            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT id FROM students");

            java.sql.Date today = new java.sql.Date(System.currentTimeMillis());

            while (rs.next()) {
                int id = rs.getInt("id");
                String status = request.getParameter("status_" + id);

                if (status != null) {
                    pstmt = conn.prepareStatement("INSERT INTO attendance (id, status, date) VALUES (?, ?, ?)");
                    pstmt.setInt(1, id);
                    pstmt.setString(2, status);
                    pstmt.setDate(3, today);
                    pstmt.executeUpdate();
                }
            }

            response.sendRedirect("attendance.jsp?success=true");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        } finally {
            try { if (pstmt != null) pstmt.close(); if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}
