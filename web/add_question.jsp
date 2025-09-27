<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Question</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        form {
            max-width: 600px;
            margin: auto;
            padding: 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }
        input[type="text"], input[type="number"], select {
            width: 100%;
            padding: 8px;
            margin: 10px 0;
            box-sizing: border-box;
        }
        button {
            padding: 10px 15px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-right: 10px;
        }
        button:hover {
            background-color: #45a049;
        }
        .home-button {
            background-color: #008CBA;
        }
        .home-button:hover {
            background-color: #007B9E;
        }
        .login-link {
            text-align: center;
            margin-bottom: 90px;
              margin-left: 460px;
        }
        .login-link a {
            color: #007bff; /* Blue text color */
            text-decoration: none;
            border: 2px solid ; /* Blue border */
            padding: 5px 10px; /* Add padding around the text */
            border-radius: 4px; /* Rounded corners */
            font-weight: bold;
            transition: background-color 0.3s, border-color 0.3s, color 0.3s; /* Smooth transition */
        }
        .login-link a:hover {
            background-color: #007bff; /* Blue background on hover */
            color: white; /* White text on hover */
            border-color: #0056b3; /* Darker blue border on hover */
        }
    </style>
    <script>
        window.onload = function() {
            const urlParams = new URLSearchParams(window.location.search);
            if (urlParams.get("success") === "true") {
                alert("Question was added successfully!");
            }
        }
    </script>
</head>
<body><center>
    <h1>Add Questions to Quiz</h1></center>
    <form action="AddQuestionServlet" method="post">
        <input type="hidden" name="quizId" value="${param.quizId}" />

        <label for="questionNumber">Question Number:</label>
        <input type="number" id="questionNumber" name="questionNumber" min="1" required><br><br>

        <label for="question">Question Text:</label>
        <input type="text" id="question" name="question" required><br><br>

        <label for="optionA">Option A:</label>
        <input type="text" id="optionA" name="optionA" required><br><br>

        <label for="optionB">Option B:</label>
        <input type="text" id="optionB" name="optionB" required><br><br>

        <label for="optionC">Option C:</label>
        <input type="text" id="optionC" name="optionC"><br><br>

        <label for="optionD">Option D:</label>
        <input type="text" id="optionD" name="optionD"><br><br>

        <label for="correctAnswer">Correct Answer (A/B/C/D):</label>
        <input type="text" id="correctAnswer" name="correctAnswer" required pattern="[A-Da-d]"><br><br>

        <label for="marks">Marks:</label>
        <input type="number" id="marks" name="marks" min="1" required><br><br>

        <button type="submit">Add Question</button>
        <div class="login-link">
            <a href="teacherdashboard.jsp">Back Home</a>
        </div>
    </form>
</body>
</html>
