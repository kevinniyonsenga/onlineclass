import classes.DBUtil;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/QuizAnswerReportServlet")
public class QuizAnswerReportServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, Object>> answerData = new ArrayList<>();

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT ua.quiz_id, q.title, s.username, ua.selected_answer, que.question_number " +
                         "FROM user_answer ua " +
                         "JOIN quizzes q ON ua.quiz_id = q.quiz_id " +
                         "JOIN students s ON ua.username = s.username " +
                         "JOIN questions que ON ua.question_id = que.question_id";

            PreparedStatement stmt = conn.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("quiz_id", rs.getInt("quiz_id"));
                row.put("title", rs.getString("title"));
                row.put("username", rs.getString("username"));
                row.put("selected_answer", rs.getString("selected_answer"));
                row.put("question_number", rs.getInt("question_number"));
                answerData.add(row);
            }

            rs.close();
            stmt.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("answerData", answerData);
        RequestDispatcher dispatcher = request.getRequestDispatcher("quizAnsweReport.jsp");
        dispatcher.forward(request, response);
    }
}
