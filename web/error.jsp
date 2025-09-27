<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error Occurred</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            line-height: 1.6;
            margin: 0;
            padding: 20px;
            background-color: #f8f9fa;
        }
        .error-container {
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
            background: #fff;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            border-left: 5px solid #dc3545;
        }
        h1 {
            color: #dc3545;
            margin-top: 0;
        }
        .error-details {
            background: #f8d7da;
            padding: 10px;
            border-radius: 3px;
            margin: 15px 0;
        }
        .home-link {
            display: inline-block;
            margin-top: 20px;
            color: #fff;
            background: #007bff;
            padding: 8px 15px;
            text-decoration: none;
            border-radius: 4px;
        }
        .home-link:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>
    <div class="error-container">
        <h1>Error Occurred</h1>
        
        <%-- Display the error message from parameter --%>
        <%
            String errorMsg = request.getParameter("msg");
            if (errorMsg != null && !errorMsg.isEmpty()) {
        %>
                <div class="error-details">
                    <strong>Message:</strong> <%= errorMsg %>
                </div>
        <%
            }
        %>
        
        <%-- Display exception if available --%>
        <%
            if (exception != null) {
        %>
                <div class="error-details">
                    <strong>Exception:</strong> <%= exception.getMessage() %>
                </div>
        <%
            }
        %>
        
        <p>Please try again or contact support if the problem persists.</p>
        <a href="studentdashboard.jsp" class="home-link">Return to Home</a>
    </div>
</body>
</html>