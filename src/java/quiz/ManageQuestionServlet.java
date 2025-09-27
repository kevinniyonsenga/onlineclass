package quiz;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.sql.*;

@WebServlet("/ManageQuestionServlet")
public class ManageQuestionServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action != null) {
            try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/school", "root", "")) {
                if (action.startsWith("update_")) {
                    int questionId = Integer.parseInt(action.split("_")[1]);

                    String questionText = request.getParameter("text_" + questionId);
                    String correctAnswer = request.getParameter("answer_" + questionId);
                    int mark = Integer.parseInt(request.getParameter("mark_" + questionId));

                    String sql = "UPDATE questions SET question_text = ?, correct_answer = ?, mark = ? WHERE question_id = ?";
                    try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                        stmt.setString(1, questionText);
                        stmt.setString(2, correctAnswer);
                        stmt.setInt(3, mark);
                        stmt.setInt(4, questionId);
                        stmt.executeUpdate();
                    }

                } else if (action.startsWith("delete_")) {
                    int questionId = Integer.parseInt(action.split("_")[1]);

                    String sql = "DELETE FROM questions WHERE question_id = ?";
                    try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                        stmt.setInt(1, questionId);
                        stmt.executeUpdate();
                    }
                }
            } catch (SQLException | NumberFormatException e) {
                e.printStackTrace();
            }
        }

        // Redirect to avoid duplicate form submission
        response.sendRedirect("managequiz.jsp");
    }
}
