<%@ page import="java.sql.*" %>
<%@ include file="header.jsp" %>
    <style>
       
        
        .container {
            
            max-width: 800px;
            margin: 0 auto;
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        
        .di h1 {
            color: #2c3e50;
            text-align: center;
            margin-bottom: 30px;
            border-bottom: 2px solid #3498db;
            padding-bottom: 10px;
        }
        
        .question-container {
            margin-bottom: 25px;
            padding: 20px;
            background-color: #f9f9f9;
            border-radius: 5px;
            border-left: 4px solid #3498db;
        }
        
        .question-text {
            font-weight: bold;
            margin-bottom: 15px;
            font-size: 18px;
            color: #2c3e50;
        }
        
        .option {
            margin: 8px 0;
            padding: 8px;
            background-color: white;
            color: #2c3e50;
            border-radius: 4px;
            transition: background-color 0.2s;
            display: block;
        }
        
        .option:hover {
            background-color: #e8f4fc;
        }
        
        input[type="radio"] {
            margin-right: 10px;
           
        }
        
        button[type="submit"] {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 12px 25px;
            font-size: 16px;
            border-radius: 4px;
            cursor: pointer;
            display: block;
            margin: 30px auto 0;
            transition: background-color 0.3s;
        }
        
        button[type="submit"]:hover {
            background-color: #2980b9;
        }
        
        .error-message {
            color: #e74c3c;
            text-align: center;
            margin: 20px 0;
        }
    </style>

    <div class="container">
        <%
            // Error handling for quizId parameter
            String quizIdParam = request.getParameter("quizId");
            if (quizIdParam == null || quizIdParam.isEmpty()) {
                response.sendRedirect("error_1.jsp?message=Quiz ID is missing");
                return;
            }
            
            int quizId;
            try {
                quizId = Integer.parseInt(quizIdParam);
            } catch (NumberFormatException e) {
                response.sendRedirect("error_1.jsp?message=Invalid Quiz ID");
                return;
            }
        %>
      <div class="di">
        <h1>Quiz Questions</h1>
      </div>
        <form action="QuizSubmitServlet" method="post">
            <input type="hidden" name="quizId" value="<%= quizId %>">
            <%
                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    Connection conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/school", "root", "");
                    PreparedStatement stmt = conn.prepareStatement(
                        "SELECT * FROM questions WHERE quiz_id = ?");
                    stmt.setInt(1, quizId);
                    ResultSet rs = stmt.executeQuery();

                    while (rs.next()) {
            %>
            
            <div class="question-container">
                <div class="question-text">Q<%= rs.getInt("question_number") %>: <%= rs.getString("question_text") %></div>
                <label class="option">
                    <input type="radio" name="q<%= rs.getInt("question_number") %>" value="A" required>
                    <%= rs.getString("option_a") %>
                </label>
                <label class="option">
                    <input type="radio" name="q<%= rs.getInt("question_number") %>" value="B" required>
                    <%= rs.getString("option_b") %>
                </label>
                <label class="option">
                    <input type="radio" name="q<%= rs.getInt("question_number") %>" value="C" required>
                    <%= rs.getString("option_c") %>
                </label>
                <label class="option">
                    <input type="radio" name="q<%= rs.getInt("question_number") %>" value="D" required>
                    <%= rs.getString("option_d") %>
                </label>
            </div>
            <%
                    }
                    conn.close();
                } catch (Exception e) {
                    out.println("<div class='error-message'>Error loading questions: " + e.getMessage() + "</div>");
                    e.printStackTrace();
                }
            %>
            <button type="submit">Submit Quiz</button>
        </form>
    </div>
            <%@ include file="footer.jsp" %>
