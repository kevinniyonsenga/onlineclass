
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/SubmitClaim")
public class SubmitClaim extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get the attendance_id and message from the form
        String attendanceIdStr = request.getParameter("attendance_id");
        String message = request.getParameter("message");

        if (attendanceIdStr == null || attendanceIdStr.isEmpty()) {
            response.sendRedirect("viewAttendance.jsp?error=missingId");
            return;
        }

        int attendanceId = 0;
        try {
            attendanceId = Integer.parseInt(attendanceIdStr);
        } catch (NumberFormatException e) {
            response.sendRedirect("viewAttendance.jsp?error=invalidId");
            return;
        }

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/school", "root", "");

            // Insert the claim into the 'claim' table
            ps = conn.prepareStatement("INSERT INTO claim (attendance_id, message) VALUES (?, ?)");
            ps.setInt(1, attendanceId);
            ps.setString(2, message);
            int rowsInserted = ps.executeUpdate();

            if (rowsInserted > 0) {
                System.out.println("Claim successfully inserted into the database.");
            }

            // Redirect to viewattendance.jsp with a success message
            response.sendRedirect("claim.jsp?claimStatus=success");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        } finally {
            try { 
                if (ps != null) ps.close(); 
                if (conn != null) conn.close(); 
            } catch (Exception e) {}
        }
    }
}
