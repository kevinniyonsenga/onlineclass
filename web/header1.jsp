
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, classes.DBUtil" %>
<% 
    


String usename = (String) session.getAttribute("usename");
String fullName = "";
String department = ""; 

if (usename != null) {
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    
    try {
        conn = DBUtil.getConnection();
        String sql = "SELECT fullname,department FROM lectures WHERE username = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, usename);
        rs = pstmt.executeQuery();
        
        if (rs.next()) {
            fullName = rs.getString("fullname");
            if (rs.getString("id") != null) {
                department = rs.getString("id");
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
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
    <title>EduConnect - Teacher Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
        }

        .side-menu {
            width: 220px;
            background-color: #2c3e50;
            color: white;
            height: 100vh;
            position: fixed;
            padding-top: 20px;
        }

        .side-menu .logo {
            text-align: center;
            margin-bottom: 30px;
        }

        .side-menu h2 {
            margin: 0;
        }

        .side-menu ul {
            list-style: none;
            padding: 0;
        }

        .side-menu ul li {
            margin: 10px 0;
        }

        .side-menu ul li a {
            color: white;
            text-decoration: none;
            display: block;
            padding: 10px 20px;
        }

        .side-menu ul li a:hover {
            background-color: #34495e;
        }

        .main-content {
            margin-left: 220px;
            padding: 20px;
        }

        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #ecf0f1;
            padding: 15px;
            border-radius: 5px;
        }

        .header-right {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .user-info {
            text-align: right;
        }

        .user-info h4 {
            margin: 0;
        }

        .theme-toggle-btn,
        .logout-btn {
            padding: 8px 12px;
            cursor: pointer;
            border: none;
            border-radius: 4px;
        }

        .theme-toggle-btn {
            background-color: #bdc3c7;
        }

        .logout-btn {
            background-color: #e74c3c;
            color: white;
        }

        .content {
            margin-top: 20px;
        }

        .quick-stats {
            display: flex;
            gap: 20px;
        }

        .stat-card {
            flex: 1;
            color: white;
            padding: 20px;
            border-radius: 5px;
        }

        .stat-card:nth-child(1) {
            background-color: #3498db;
        }

        .stat-card:nth-child(2) {
            background-color: #f39c12;
        }

        .stat-card:nth-child(3) {
            background-color: #9b59b6;
        }

        .post {
            background-color: #f8f9fa;
            padding: 20px;
            margin-top: 30px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }

        .post-date {
            color: #777;
        }

        footer {
            margin-top: 30px;
            text-align: center;
            padding: 10px;
            font-size: 14px;
            color: #555;
        }

        .dark-mode {
            background-color: #1e1e1e;
            color: white;
        }

        .dark-mode .main-content {
            background-color: #1e1e1e;
        }

        .dark-mode .post {
            background-color: #2e2e2e;
            border-color: #444;
        }

        .dark-mode header {
            background-color: #333;
        }

        .dark-mode .theme-toggle-btn {
            background-color: #666;
            color: white;
        }

        .dark-mode .logout-btn {
            background-color: #c0392b;
        }
    </style>
</head>
<body>
    <!-- Side Menu -->
    <div class="side-menu">
        <div class="logo">
            <h2>EduConnect</h2>
            <p>Lecture Portal</p>
        </div>
        <ul>
            <li><a href="teacherdashboard.jsp"><i class="fas fa-home"></i> Dashboard</a></li>
            <li><a href="user?action=list"><i class="fas fa-users"></i> Manage Classes</a></li>
           
            <li><a href="add_quiz.jsp"><i class="fas fa-edit"></i> Create Quizzes</a></li>
            
            <li><a href="QuizAnswerReportServlet"><i class="fas fa-tasks"></i> View Submissions</a></li>
             <li><a href="managequiz.jsp"><i class="fas fa-file-alt"></i> Manage Quizzes</a></li>
            <li><a href="attendance.jsp"><i class="fas fa-clipboard-check"></i> Attendance</a></li>
            <li><a href="statistics.jsp"><i class="fas fa-chart-pie"></i> Reports & Analytics</a></li>
         <li>
    <a href="messages.jsp">
        <i class="fas fa-envelope"></i> Messages 
        <%
            Connection conn2 = null;
            PreparedStatement pstmt2 = null;
            ResultSet rs2 = null;
            try {
                conn2 = DBUtil.getConnection();
                String countSql = "SELECT COUNT(*) FROM claim WHERE checked = 0";
                pstmt2 = conn2.prepareStatement(countSql);
                rs2 = pstmt2.executeQuery();
                if (rs2.next()) {
                    int newMessages = rs2.getInt(1);
                    if (newMessages > 0) {
        %>
                        <span style="background: red; color: white; border-radius: 50%; padding: 4px 8px; font-size: 12px; margin-left: 5px;"><%= newMessages %></span>
        <%
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                if (rs2 != null) try { rs2.close(); } catch (SQLException e) { e.printStackTrace(); }
                if (pstmt2 != null) try { pstmt2.close(); } catch (SQLException e) { e.printStackTrace(); }
                if (conn2 != null) try { conn2.close(); } catch (SQLException e) { e.printStackTrace(); }
            }
        %>
    </a>
</li>

        </ul>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <!-- Header -->
        
        <header>
             <div class="header-left">
                <h1>Admin Dashboard</h1>
            </div>
            <div class="header-right">
               <div class="user-info">
                    <i class="fas fa-chalkboard-teacher" style=";margin-top: 10px; color: gold;"></i>
                     </div>
                    <h2 style="margin-bottom: 20px; color: skyblue;"><%= usename %></h2>
                   
                <button class="theme-toggle-btn" id="themeToggle">
                    <i class="fas fa-moon"></i> Dark Mode
                </button>
                <button class="logout-btn">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </button>
            </div></header>
            
                  <div class="content">
            <!-- Quick Stats -->
           
            </div>
            
            <div class="post">
                <h2>Welcome, <%= usename %></h2>
                <span class="post-date">Lecture Portal</span>
                <hr>
               
            </div>
          
        </div>

        <!-- Footer -->
    
    

 <script>
        // Logout functionality
        document.querySelector('.logout-btn').addEventListener('click', function() {
            if(confirm('Are you sure you want to logout?')) {
                window.location.href = 'logout_1.jsp';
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
