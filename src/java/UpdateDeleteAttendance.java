import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.sql.*;

@WebServlet("/UpdateDeleteAttendance")
public class UpdateDeleteAttendance extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String action = request.getParameter("action");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/school", "root", "");

            if ("update".equals(action)) {
                String newStatus = request.getParameter("status");
                PreparedStatement ps = conn.prepareStatement("UPDATE attendance SET status = ? WHERE id = ?");
                ps.setString(1, newStatus);
                ps.setInt(2, id);
                ps.executeUpdate();
            } else if ("delete".equals(action)) {
                PreparedStatement ps = conn.prepareStatement("DELETE FROM attendance WHERE id = ?");
                ps.setInt(1, id);
                ps.executeUpdate();
            }

            conn.close();
            response.sendRedirect("manageAttendance.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
