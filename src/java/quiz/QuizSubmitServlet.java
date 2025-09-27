package quiz;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.*;
import java.sql.*;

@WebServlet("/QuizSubmitServlet")
public class QuizSubmitServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int quizId = Integer.parseInt(request.getParameter("quizId"));
        int totalMarks = 0;
        int obtainedMarks = 0;

        String username = (String) request.getSession().getAttribute("username");
        if (username == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/school", "root", "");

            // Fetch all questions for this quiz
            PreparedStatement qstmt = conn.prepareStatement("SELECT * FROM questions WHERE quiz_id = ?");
            qstmt.setInt(1, quizId);
            ResultSet rs = qstmt.executeQuery();

            while (rs.next()) {
                int questionId = rs.getInt("question_id");
                int questionNumber = rs.getInt("question_number");
                String correctAnswer = rs.getString("correct_answer");
                int mark = rs.getInt("mark");

                String userAnswer = request.getParameter("q" + questionNumber);
                int stdmarks = (userAnswer != null && userAnswer.equalsIgnoreCase(correctAnswer)) ? mark : 0;

                // Save user's answer
                PreparedStatement insertStmt = conn.prepareStatement(
                    "INSERT INTO user_answer (quiz_id, username, question_id, selected_answer, stdmarks, checked) VALUES (?, ?, ?, ?, ?, ?)");
                insertStmt.setInt(1, quizId);
                insertStmt.setString(2, username);
                insertStmt.setInt(3, questionId);
                insertStmt.setString(4, userAnswer);
                insertStmt.setInt(5, stdmarks);
                insertStmt.setBoolean(6, true);
                insertStmt.executeUpdate();

                totalMarks += mark;
                obtainedMarks += stdmarks;
            }

            // ✅ Fetch quiz title from quizzes table
            String quizTitle = null;
            PreparedStatement titleStmt = conn.prepareStatement("SELECT title FROM quizzes WHERE quiz_id = ?");
            titleStmt.setInt(1, quizId);
            ResultSet titleRs = titleStmt.executeQuery();
            if (titleRs.next()) {
                quizTitle = titleRs.getString("title");
            }

            // ✅ Insert or update total marks + title into ttotalmarks
            PreparedStatement checkTotalStmt = conn.prepareStatement("SELECT * FROM ttotalmarks WHERE quiz_id = ?");
            checkTotalStmt.setInt(1, quizId);
            ResultSet totalRs = checkTotalStmt.executeQuery();

            if (totalRs.next()) {
                PreparedStatement updateStmt = conn.prepareStatement(
                    "UPDATE ttotalmarks SET total_marks = ?, title = ? WHERE quiz_id = ?");
                updateStmt.setInt(1, obtainedMarks);
                updateStmt.setString(2, quizTitle);
                updateStmt.setInt(3, quizId);
                updateStmt.executeUpdate();
            } else {
                PreparedStatement insertTotalStmt = conn.prepareStatement(
                    "INSERT INTO ttotalmarks (quiz_id, total_marks, title) VALUES (?, ?, ?)");
                insertTotalStmt.setInt(1, quizId);
                insertTotalStmt.setInt(2, obtainedMarks);
                insertTotalStmt.setString(3, quizTitle);
                insertTotalStmt.executeUpdate();
            }

            // Show result to user
            request.setAttribute("score", obtainedMarks);
            request.setAttribute("total", totalMarks);
            RequestDispatcher dispatcher = request.getRequestDispatcher("quizResult.jsp");
            dispatcher.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
