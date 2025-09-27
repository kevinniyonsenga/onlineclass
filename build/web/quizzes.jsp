<%@ page import="java.sql.*" %>

<%@ include file="header.jsp" %>
<style>
h1 {
    color: blue;
    margin-bottom: 30px;
}

table {
    margin: 0 auto;
    border-collapse: collapse;
    width: 80%;
    background-color: white;
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
}

th, td {
    padding: 15px;
    border: 1px solid #ddd;
    text-align: center;
}

th {
    background-color: #007BFF;
    color: white;
}

tr:nth-child(even),
tr:nth-child(odd){
    background-color: #87CEEB;
}

.take-quiz-btn {
    display: inline-block;
    padding: 10px 20px;
    background-color: #28a745;
    color: white;
    text-decoration: none;
    border-radius: 5px;
    transition: background-color 0.3s ease;
}

.take-quiz-btn:hover {
    background-color: #218838;
}

.no-quizzes, .error-message {
    color: #dc3545;
    font-weight: bold;
    padding: 20px;
}

.try-again {
    margin-top: 20px;
    display: inline-block;
    background-color: #ffc107;
    color: #212529;
    padding: 10px 15px;
    border-radius: 5px;
    text-decoration: none;
}

.try-again:hover {
    background-color: #e0a800;
}
</style>
    
<center>
    <h1>Available Quizzes</h1>
    
    <%
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;
        boolean hasError = false;
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/school?useSSL=false", 
                "root", 
                "");
            stmt = conn.createStatement();
            rs = stmt.executeQuery("SELECT * FROM quizzes");
    %>
    
    <table>
        <tr>
            <th>Quiz ID</th>
            <th>Quiz Name</th>
            <th>Actions</th>
        </tr>
        
        <%
            if (!rs.isBeforeFirst()) {
        %>
                <tr>
                    <td colspan="3" class="no-quizzes">
                        No quizzes available at this time.
                    </td>
                </tr>
        <%
            } else {
                int displayId = 1; // Sequential quiz ID for display

                while (rs.next()) {
        %>
                    <tr>
                        <td><%= displayId++ %></td> <!-- Sequential Quiz ID -->
                        <td><%= rs.getString("title") %></td>
                        <td>
                            <a href="takeQuiz.jsp?quizId=<%= rs.getInt("quiz_id") %>" 
                               class="take-quiz-btn">
                                Take Quiz
                            </a>
                        </td>
                    </tr>
        <%
                }
            }
        } catch (ClassNotFoundException e) {
            hasError = true;
        %>
            <tr>
                <td colspan="3" class="error-message">
                    Error: MySQL driver not found. Please contact administrator.
                </td>
            </tr>
        <%
        } catch (SQLException e) {
            hasError = true;
        %>
            <tr>
                <td colspan="3" class="error-message">
                    Database error: <%= e.getMessage() %>
                </td>
            </tr>
        <%
        } catch (Exception e) {
            hasError = true;
        %>
            <tr>
                <td colspan="3" class="error-message">
                    Unexpected error: <%= e.getMessage() %>
                </td>
            </tr>
        <%
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                // Log closing error if needed
            }
        }
        %>
    </table>
    
    <% if (hasError) { %>
        <div style="text-align: center;">
            <a href="javascript:window.location.reload()" class="try-again">Try Again</a>
        </div>
    <% } %>
</center>
