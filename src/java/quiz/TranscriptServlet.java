package quiz;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/TranscriptServlet")
public class TranscriptServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get the logged-in user's username from the session
        HttpSession session = request.getSession();
        String loggedInUser = (String) session.getAttribute("username");

        // If no user is logged in, redirect them to the login page
        if (loggedInUser == null) {
            response.sendRedirect("quizzes.jsp");
            return;
        }

        List<Map<String, Object>> dataList = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/school", "root", "");

            // Modify the SQL query to filter by the logged-in user
            String sql = "SELECT s.username, q.title, q.total_marks, " +
                         "SUM(CASE WHEN ua.selected_answer = ques.correct_answer THEN ques.mark ELSE 0 END) AS obtained " +
                         "FROM user_answer ua " +
                         "JOIN students s ON ua.username = s.username " +
                         "JOIN quizzes q ON ua.quiz_id = q.quiz_id " +
                         "JOIN questions ques ON ua.question_id = ques.question_id " +
                         "WHERE ua.username = ? " + // Filter by logged-in user's username
                         "GROUP BY s.username, q.quiz_id";

            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, loggedInUser);  // Set the logged-in user's username to the query
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                String username = rs.getString("username");
                String title = rs.getString("title");
                int total = rs.getInt("total_marks");
                int obtained = rs.getInt("obtained");

                row.put("username", username);
                row.put("title", title);
                row.put("obtained", obtained);
                row.put("total", total);
                row.put("percentage", total > 0 ? (obtained * 100.0 / total) : 0.0);
                dataList.add(row);
            }

            // If no quiz records exist
            if (dataList.isEmpty()) {
                request.setAttribute("message", "No quiz data available.");
            } else {
                request.setAttribute("quizData", dataList);
            }

            // Forward the request to the JSP page
            RequestDispatcher dispatcher = request.getRequestDispatcher("transcript.jsp");
            dispatcher.forward(request, response);

            rs.close();
            stmt.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
