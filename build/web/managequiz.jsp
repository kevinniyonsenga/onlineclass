<%@ page import="java.sql.*" %>
<%@ include file="header1.jsp" %>
<html>
<head>
    <title>Manage Quizzes and Questions</title>
    <style>
        table {
            margin: auto;
            border-collapse: collapse;
            width: 80%;
            background-color: #fff;
            margin-right: 20px;
        }
        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: center;
            color: indianred;
        }
        th {
            background-color: #007bff;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        input[type="text"], input[type="number"] {
            width: 90%;
            padding: 5px;
        }
        .btn {
            padding: 5px 10px;
            border: none;
            color: white;
            cursor: pointer;
            border-radius: 4px;
        }
        .edit-btn {
            background-color: #28a745;
        }
        .delete-btn {
            background-color: #dc3545;
        }
    </style>
</head>
<body>
    <h2 style="text-align: center;">Manage Quizzes</h2>
    <%
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            // Set up connection to the database
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/school", "root", "");

            // Query to retrieve all quizzes
            stmt = conn.prepareStatement("SELECT * FROM quizzes ORDER BY quiz_id");
            rs = stmt.executeQuery();
            int quizSerial = 1;
    %>
    <form action="ManageQuizServlet" method="post">
        <table>
            <tr>
                <th>no</th>
                <th>Quiz ID</th>
                <th>Title</th>
                <th>Description</th>
                <th>Total Marks</th>
                <th>Actions</th>
            </tr>
            <% while (rs.next()) {
                int quizId = rs.getInt("quiz_id");
            %>
            <tr>
                <td><%= quizSerial++ %></td>
                <td><%= quizId %></td>
                <td><input type="text" name="title_<%= quizId %>" value="<%= rs.getString("title") %>" /></td>
                <td><input type="text" name="description_<%= quizId %>" value="<%= rs.getString("description") %>" /></td>
                <td><input type="number" name="marks_<%= quizId %>" value="<%= rs.getInt("total_marks") %>" /></td>
                <td>
                    <button class="btn edit-btn" name="action" value="update_<%= quizId %>">Update</button>
                    <button class="btn delete-btn" name="action" value="delete_<%= quizId %>"
                            onclick="return confirm('Are you sure you want to delete this quiz?')">Delete</button>
                </td>
            </tr>
            <% } %>
        </table>
    </form>

    <h2 style="text-align: center; margin-top: 40px;">Manage Questions</h2>
    <%
        stmt = conn.prepareStatement("SELECT * FROM questions ORDER BY question_id");
        rs = stmt.executeQuery();
        int questionSerial = 1;
    %>
    <form action="ManageQuestionServlet" method="post">
        <table>
            <tr>
                <th>no</th>
                <th>Question ID</th>
                <th>Question Text</th>
                <th>Correct Answer</th>
                <th>Mark</th>
                <th>Actions</th>
            </tr>
            <% while (rs.next()) {
                int questionId = rs.getInt("question_id");
            %>
            <tr>
                <td><%= questionSerial++ %></td>
                <td><%= questionId %></td>
                <td><input type="text" name="text_<%= questionId %>" value="<%= rs.getString("question_text") %>" /></td>
                <td><input type="text" name="answer_<%= questionId %>" value="<%= rs.getString("correct_answer") %>" /></td>
                <td><input type="number" name="mark_<%= questionId %>" value="<%= rs.getInt("mark") %>" /></td>
                <td>
                    <button class="btn edit-btn" name="action" value="update_<%= questionId %>">Update</button>
                    <button class="btn delete-btn" name="action" value="delete_<%= questionId %>"
                            onclick="return confirm('Are you sure you want to delete this question?')">Delete</button>
                </td>
            </tr>
            <% } %>
        </table>
    </form>
    <% 
        } catch (Exception e) {
            out.println("<p style='color:red; text-align:center;'>Error: " + e.getMessage() + "</p>");
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    %>
</body>
</html>
