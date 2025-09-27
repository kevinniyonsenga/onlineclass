package quiz;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/CreateQuizServlet")
public class CreateQuizServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get parameters from the form
        String quizTitle = request.getParameter("quizTitle");
        String quizDescription = request.getParameter("quizDescription");
        int totalMarks = Integer.parseInt(request.getParameter("totalMarks"));

        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            // Load the MySQL JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Establish the connection to the database
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/school", "root", "");

            // SQL query to insert the quiz details into the quizzes table
            String insertQuery = "INSERT INTO quizzes (title, description, total_marks) VALUES (?, ?, ?)";
            stmt = conn.prepareStatement(insertQuery);
            stmt.setString(1, quizTitle);
            stmt.setString(2, quizDescription);
            stmt.setInt(3, totalMarks);

            // Execute the insert query
            int result = stmt.executeUpdate();

            // Check if the quiz was successfully inserted
            if (result > 0) {
                // Redirect to the page where questions can be added for the newly created quiz
                response.sendRedirect("add_question.jsp?quizId=" + getQuizId(conn));
            } else {
                // If insertion fails, send an error message
                request.setAttribute("error", "Failed to create quiz.");
                request.getRequestDispatcher("/add_quiz.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            // Handle any errors
            request.setAttribute("error", "Error: " + e.getMessage());
            request.getRequestDispatcher("/createQuiz.jsp").forward(request, response);
        } finally {
            // Close the resources
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    private int getQuizId(Connection conn) throws SQLException {
        // Method to retrieve the most recently inserted quiz ID
        String query = "SELECT LAST_INSERT_ID()";
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery(query);
        if (rs.next()) {
            return rs.getInt(1);
        }
        return -1; // If no quiz ID found, return -1
    }
}
