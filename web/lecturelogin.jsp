<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String errorMessage = null;

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String usename = request.getParameter("usename");
        String password = request.getParameter("password");

        if ("Lecture".equals(usename) && "admin".equals(password)) {
            session.setAttribute("usename", usename);
            session.setAttribute("role", "lecture");
            response.sendRedirect("teacherdashboard.jsp");
            return;
        } else {
            errorMessage = "Invalid username or password!";
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Login System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .login-container {
            background: white;
            padding: 2rem;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            width: 320px;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        .form-group {
            margin-bottom: 1rem;
        }
        label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: bold;
        }
        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 0.5rem;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .btn-login {
            width: 100%;
            padding: 0.7rem;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 1rem;
            margin-bottom: 1rem;
        }
        .btn-login:hover {
            background-color: #45a049;
        }
        .error-message {
            color: red;
            text-align: center;
            margin-bottom: 1rem;
        }
        .success-message {
            color: #2e7d32;
            background-color: #e8f5e9;
            text-align: center;
            margin-bottom: 1rem;
            padding: 10px;
            border-radius: 4px;
            border: 1px solid #c8e6c9;
        }
        .login-link {
            text-align: center;
            margin-top: 1rem;
        }
        .login-link a {
            color: #007bff; /* Blue text color */
            text-decoration: none;
            border: 2px solid #007bff; /* Blue border */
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
</head>
<body>
    <div class="login-container">
        <h2>Lecture Login</h2>
        
        <%-- Display success message if registration was successful --%>
        <% if (request.getAttribute("successMessage") != null) { %>
            <div class="success-message">
                <%= request.getAttribute("successMessage") %>
            </div>
        <% } %>

        <%-- Display error message if login fails --%>
        <% if (errorMessage != null) { %>
            <div class="error-message"><%= errorMessage %></div>
        <% } %>
        
        <form method="post">
            <div class="form-group">
                <label for="usename">Username:</label>
                <input type="text" id="usename" name="usename" required>
            </div>
            <div class="form-group">
                <label for="password">Password:</label>
                <input type="password" id="password" name="password" required>
            </div>
            <button type="submit" class="btn-login">Login as Lecture</button>
        </form>
        
        <div class="login-link">
            <a href="index.html">Back Home</a>
        </div>
    </div>
</body>
</html>
