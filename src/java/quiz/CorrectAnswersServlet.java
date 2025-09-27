package quiz;

import java.io.IOException;
import java.io.PrintWriter;
import static java.lang.ProcessBuilder.Redirect.to;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import static jdk.nashorn.internal.objects.NativeJava.to;

@WebServlet("/CorrectAnswersServlet")
public class CorrectAnswersServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        String quizTitleParam = request.getParameter("quiz_title");
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        if (quizTitleParam == null || quizTitleParam.isEmpty() || username == null) {
            response.sendRedirect("studentlogin.jsp");  // Or show an error
            return;
        }

        String dbUrl = "jdbc:mysql://localhost:3306/school";
        String dbUser = "root";
        String dbPassword = "";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(dbUrl, dbUser, dbPassword);

            // Step 1: Get quiz_id
            String quizIdQuery = "SELECT quiz_id FROM quizzes WHERE title = ?";
            PreparedStatement quizIdStmt = conn.prepareStatement(quizIdQuery);
            quizIdStmt.setString(1, quizTitleParam);
            ResultSet quizIdResult = quizIdStmt.executeQuery();

            if (!quizIdResult.next()) {
                out.println("<script>alert('No quiz found with the provided title.'); window.location='correctanswers.jsp';</script>");
                return;
            }

            int quizId = quizIdResult.getInt("quiz_id");

            // Step 2: Check if user has attempted the quiz
            String checkAttemptQuery = "SELECT * FROM user_answer WHERE username = ? AND quiz_id = ? AND checked = TRUE LIMIT 1";
            PreparedStatement checkStmt = conn.prepareStatement(checkAttemptQuery);
            checkStmt.setString(1, username);
            checkStmt.setInt(2, quizId);
            ResultSet checkResult = checkStmt.executeQuery();

            if (!checkResult.next()) {
                // Not attempted
                out.println("<script>alert('You have not taken this quiz yet.'); window.location='correctanswers.jsp';</script>");
                return;
            }

            // Step 3: Fetch and display correct answers
            String query = "SELECT q.question_number, q.question_text, q.correct_answer, z.title " +
                           "FROM questions q JOIN quizzes z ON q.quiz_id = z.quiz_id " +
                           "WHERE q.quiz_id = ?";
            PreparedStatement pstmt = conn.prepareStatement(query);
            pstmt.setInt(1, quizId);
            ResultSet rs = pstmt.executeQuery();

            out.println("<html><head>");
            out.println("<link rel='stylesheet' type='text/css' href='correct.css'>");
            out.println("</head><body>");

            out.println("<div class='container'>");
            out.println("<h2>Correct Answers for Quiz: " + quizTitleParam + "</h2>");
            out.println("<table class='answers-table'>");

            out.println("<tr><th>Question Number</th><th>Question</th><th>Correct Answer</th></tr>");

            while (rs.next()) {
                out.println("<tr>");
                out.println("<td>Q" + rs.getInt("question_number") + "</td>");
                out.println("<td>" + rs.getString("question_text") + "</td>");
                out.println("<td>" + rs.getString("correct_answer") + "</td>");
                out.println("</tr>");
            }

            out.println("</table>");
            out.println("<a href='correctanswers.jsp' class='back-button'>Back</a>");
            out.println("</div>");
            

            out.println("</body></html>");

            rs.close();
            pstmt.close();
            checkStmt.close();
            quizIdStmt.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace(out);
        }
    }
}
