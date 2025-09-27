<%@ include file="header.jsp" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

    <style>
        /* Styling for the page */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            color: #333;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 80%;
            margin: 0 auto;
            padding: 20px;
        }

       .container h2 {
            text-align: center;
            color: #4CAF50;
        }

        form {
            margin: 20px 0;
            text-align: center;
        }

        input[type="text"] {
            padding: 10px;
            width: 300px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 16px;
        }

        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }

        input[type="submit"]:hover {
            background-color: #45a049;
        }

        .quiz-details {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin-top: 30px;
        }

        .quiz-details h3 {
            color: #4CAF50;
        }

        .quiz-details p {
            font-size: 1.1em;
        }

        .quiz-details hr {
            border: 1px solid #ddd;
        }

        .back-btn {
            display: block;
            text-align: center;
            margin-top: 20px;
        }

        .back-btn a {
            background-color: #007BFF;
            color: white;
            padding: 10px 20px;
            font-size: 18px;
            text-decoration: none;
            border-radius: 4px;
        }

        .back-btn a:hover {
            background-color: #0056b3;
        }
    </style>


    <div class="container">
        <h2>View Correct Answers for a Quiz</h2>
        
        <form action="CorrectAnswersServlet" method="get">
            <label for="quiz_title">Enter Quiz Title:</label>
            <input type="text" name="quiz_title" id="quiz_title" required />
            <br><br>
            <input type="submit" value="View Answers" />
        </form>

        <!-- Display Correct Answers after fetching from servlet -->
      
    </div>


<%@ include file="footer.jsp" %>
