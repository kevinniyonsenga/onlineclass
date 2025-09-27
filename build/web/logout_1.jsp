<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Logout</title>
    <script>
        // Show logout message and redirect after delay
        setTimeout(function() {
            window.location.href = "lecturelogin.jsp?msg=logout";
        }, 2000); // Redirect after 2 seconds
    </script>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            padding: 50px;
            background-color: #f5f5f5;
        }
        .logout-message {
            background: white;
            padding: 30px;
            border-radius: 5px;
            display: inline-block;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
    <div class="logout-message">
        <h2>You have been successfully logged out</h2>
        <p>Redirecting to login page...</p>
    </div>
    <%
        // Invalidate the session
        session.invalidate();
    %>
</body>
</html>