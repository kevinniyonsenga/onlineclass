
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, classes.DBUtil" %>
<%@ page import="javax.servlet.http.HttpSession" %>


<%
     String usename = (String) session.getAttribute("username");

    if (usename == null) {
        response.sendRedirect("studentlogin.jsp"); // Redirect if not logged in
        return;
    }
// Database operations
String username = (String) session.getAttribute("username");
String fullName = "";
String regnumber = ""; 

if (username != null) {
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    
    try {
        conn = DBUtil.getConnection();
        String sql = "SELECT fullname, regnumber FROM students WHERE username = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, username);
        rs = pstmt.executeQuery();
        
        if (rs.next()) {
            fullName = rs.getString("fullname");
            if (rs.getString("regnumber") != null) {
                regnumber = rs.getString("regnumber");
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        // Close resources
        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
    }
}
%>





<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>EduConnect</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="studentdashboard.css">
    <style>
           
       
         /* Add these styles for dark mode */
        body.dark-mode {
            background-color: #121212;
            color: #ffffff;
        }
        
        .dark-mode .side-menu {
            background-color: #1a1a1a;
            color: #ffffff;
        }
        
        .dark-mode .main-content {
            background-color: #121212;
            color: #ffffff;
        }
        
        .dark-mode header {
            background-color: #1a1a1a;
            color: #ffffff;
        }
        
        .dark-mode .post {
            background-color: #1a1a1a;
            color: #ffffff;
            border-color: #333;
        }
        
        .dark-mode footer {
            background-color: #1a1a1a;
            color: #ffffff;
        }
        
        .theme-toggle-btn {
            background: none;
            border: none;
            color: inherit;
            cursor: pointer;
            font-size: 1rem;
            margin-right: 15px;
            padding: 5px 10px;
            border-radius: 4px;
            transition: all 0.3s ease;
        }
        
        .dark-mode .theme-toggle-btn {
            background-color: #333;
        }
        
        .light-mode .theme-toggle-btn {
            background-color: #f0f0f0;
        }
    
    </style>
</head>
<body>
    <!-- Side Menu -->
    <div class="side-menu">
        <div class="logo">
            <h2>EduConnect</h2>
        </div>
        <ul>
            <li><a href="studentdashboard.jsp"><i class="fas fa-home"></i> Home</a></li>
            <li><a href="correctanswers.jsp"><i class="fas fa-chart-bar"></i> Results</a></li>
        
            <li><a href="quizzes.jsp"><i class="fas fa-file-alt"></i> Take quizzes</a></li>
            <li><a href="viewAttendance.jsp"><i class="fas fa-calendar-check"></i> Attendance List</a></li>
            
            <li><a href="TranscriptServlet"><i class="fas fa-user"></i> Personal Transcript</a></li>
        </ul>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <!-- Header -->
        <header>
            <div class="header-left">
                <h1>Dashboard</h1>
            </div>
            <div class="header-right">
                <div class="user-info">
                    <!--<img src="https://via.placeholder.com/40" alt="User Profile">-->
                    <i class="fas fa-user" style="margin-right: 10px;"></i>
                    <h4><%= fullName %></h4>
                </div>
                <button class="theme-toggle-btn" id="themeToggle">
                    <i class="fas fa-moon"></i> Dark Mode
                </button>
                <button class="logout-btn">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </button>
            </div>
        </header>

        <!-- Content -->
        <div class="content">
            <div class="post">
                <h2>Welcome, <%= username %></h2>
                <span class="post-date">EduConnect</span>
                <hr>
                <p>
                 This portal is your gateway to tracking your academic journey. Here, you can view your attendance records to monitor your class participation, access detailed reports to understand your progress, check your latest results to celebrate your achievements, and take interactive quizzes to test your knowledge. Your Student ID is <%= regnumber %>. Stay engaged, explore your dashboard, and make the most of your learning experience. If you need any assistance, our support team is always ready to help. Wishing you great success in your studies!</p>
            </div>
            
            <div class="post">
                <h3>Watch on YouTube</h3>
                <iframe width="560" height="315" src="https://www.youtube.com/embed/zOjov-2OZ0E?si=J3YVDRvvqXto-kst" frameborder="0" allowfullscreen></iframe>
                <p>Student ID: <%= regnumber %></p>
            </div>
        </div>

        <!-- Footer -->
        <footer>
            <p> EduConnect&copy; 2025. All rights reserved.</p>
        </footer>
    </div>

    <script>
        // Logout functionality
        document.querySelector('.logout-btn').addEventListener('click', function() {
            if(confirm('Are you sure you want to logout?')) {
                window.location.href = 'logout.jsp';
            }
        });
        
        // Dark/Light mode toggle functionality
        const themeToggle = document.getElementById('themeToggle');
        const body = document.body;
        
        // Check for saved user preference, if any
        const currentTheme = localStorage.getItem('theme');
        if (currentTheme) {
            body.classList.add(currentTheme);
            updateButton(currentTheme);
        }
        
        themeToggle.addEventListener('click', () => {
            if (body.classList.contains('dark-mode')) {
                body.classList.remove('dark-mode');
                localStorage.setItem('theme', 'light-mode');
                updateButton('light-mode');
            } else {
                body.classList.add('dark-mode');
                localStorage.setItem('theme', 'dark-mode');
                updateButton('dark-mode');
            }
        });
        
        function updateButton(theme) {
            if (theme === 'dark-mode') {
                themeToggle.innerHTML = '<i class="fas fa-sun"></i> Light Mode';
            } else {
                themeToggle.innerHTML = '<i class="fas fa-moon"></i> Dark Mode';
            }
        }
    </script>
</body>
</html>