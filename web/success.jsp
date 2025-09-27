<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Success</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            text-align: center;
        }
        
        .success-container {
            background-color: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            max-width: 500px;
            width: 90%;
        }
        
        h1 {
            color: #2ecc71;
            margin-bottom: 30px;
        }
        
        .button-container {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-top: 30px;
        }
        
        .button {
            display: inline-block;
            padding: 12px 25px;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        
        .add-another {
            background-color: #3498db;
            color: white;
            border: 2px solid #3498db;
        }
        
        .add-another:hover {
            background-color: #2980b9;
            border-color: #2980b9;
        }
        
        .home-button {
            background-color: white;
            color: #2c3e50;
            border: 2px solid #2c3e50;
        }
        
        .home-button:hover {
            background-color: #2c3e50;
            color: white;
        }
        
        .icon {
            margin-right: 8px;
        }
    </style>
</head>
<body>
    <div class="success-container">
        <h1>✓ Quiz Added Successfully!</h1>
        <p>Your quiz has been successfully saved to the database.</p>
        
        <div class="button-container">
            <a href="addQuiz.jsp" class="button add-another">
                <span class="icon">+</span>Add Another Quiz
            </a>
            <a href="teacherdashboard.jsp" class="button home-button">
                <span class="icon">⌂</span>Return Home
            </a>
        </div>
    </div>
</body>
</html>