package quiz;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.sql.*;

@WebServlet("/AddQuestionServlet")
public class AddQuestionServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/school";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int quizId = Integer.parseInt(request.getParameter("quizId"));
        int questionNumber = Integer.parseInt(request.getParameter("questionNumber"));
        String questionText = request.getParameter("question");
        String optionA = request.getParameter("optionA");
        String optionB = request.getParameter("optionB");
        String optionC = request.getParameter("optionC");
        String optionD = request.getParameter("optionD");
        String correctAnswer = request.getParameter("correctAnswer");
        int marks = Integer.parseInt(request.getParameter("marks"));

        try {
            // Load database driver
            Class.forName("com.mysql.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            // Insert question into the questions table
            String insertQuestionSQL = "INSERT INTO questions (quiz_id, question_number, question_text, option_a, option_b, option_c, option_d, correct_answer, mark) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(insertQuestionSQL);
            pstmt.setInt(1, quizId);
            pstmt.setInt(2, questionNumber);  // Inserting the question number
            pstmt.setString(3, questionText);
            pstmt.setString(4, optionA);
            pstmt.setString(5, optionB);
            pstmt.setString(6, optionC != null ? optionC : "");
            pstmt.setString(7, optionD != null ? optionD : "");
            pstmt.setString(8, correctAnswer.toUpperCase());
            pstmt.setInt(9, marks);

            pstmt.executeUpdate();

            conn.close();

            // Redirect to success page or back to add questions page
            response.sendRedirect("add_question.jsp?quizId=" + quizId);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
