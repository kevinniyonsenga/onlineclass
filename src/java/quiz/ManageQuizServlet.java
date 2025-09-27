package quiz;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.sql.*;

@WebServlet("/ManageQuizServlet")
public class ManageQuizServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null || action.trim().isEmpty()) {
            response.sendRedirect("manageQuizzes.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/school", "root", "");

            if (action.startsWith("delete_")) {
                int quizId = Integer.parseInt(action.split("_")[1]);

                // First delete dependent rows to avoid FK constraint errors
                PreparedStatement delUserAnswers = conn.prepareStatement("DELETE FROM user_answer WHERE quiz_id = ?");
                delUserAnswers.setInt(1, quizId);
                delUserAnswers.executeUpdate();
                delUserAnswers.close();

                PreparedStatement delMarks = conn.prepareStatement("DELETE FROM ttotalmarks WHERE quiz_id = ?");
                delMarks.setInt(1, quizId);
                delMarks.executeUpdate();
                delMarks.close();

                // Now delete the quiz
                PreparedStatement delQuiz = conn.prepareStatement("DELETE FROM quizzes WHERE quiz_id = ?");
                delQuiz.setInt(1, quizId);
                delQuiz.executeUpdate();
                delQuiz.close();
            } else if (action.startsWith("update_")) {
                int quizId = Integer.parseInt(action.split("_")[1]);
                String title = request.getParameter("title_" + quizId);
                String description = request.getParameter("description_" + quizId);
                int marks = Integer.parseInt(request.getParameter("marks_" + quizId));

                PreparedStatement stmt = conn.prepareStatement(
                    "UPDATE quizzes SET title=?, description=?, total_marks=? WHERE quiz_id=?");
                stmt.setString(1, title);
                stmt.setString(2, description);
                stmt.setInt(3, marks);
                stmt.setInt(4, quizId);
                stmt.executeUpdate();
                stmt.close();
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace(); // Consider logging this to a file in production
        }

        response.sendRedirect("managequiz.jsp");
    }
}
