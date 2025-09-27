package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;
import java.sql.*;
import classes.DBUtil;

public final class managequiz_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  static {
    _jspx_dependants = new java.util.ArrayList<String>(1);
    _jspx_dependants.add("/header1.jsp");
  }

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html; charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write('\n');
      out.write("\n");
      out.write("\n");
      out.write("\n");
 
    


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

      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <title>EduConnect - Teacher Dashboard</title>\n");
      out.write("    <link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css\">\n");
      out.write("\n");
      out.write("    <style>\n");
      out.write("        body {\n");
      out.write("            margin: 0;\n");
      out.write("            font-family: Arial, sans-serif;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .side-menu {\n");
      out.write("            width: 220px;\n");
      out.write("            background-color: #2c3e50;\n");
      out.write("            color: white;\n");
      out.write("            height: 100vh;\n");
      out.write("            position: fixed;\n");
      out.write("            padding-top: 20px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .side-menu .logo {\n");
      out.write("            text-align: center;\n");
      out.write("            margin-bottom: 30px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .side-menu h2 {\n");
      out.write("            margin: 0;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .side-menu ul {\n");
      out.write("            list-style: none;\n");
      out.write("            padding: 0;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .side-menu ul li {\n");
      out.write("            margin: 10px 0;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .side-menu ul li a {\n");
      out.write("            color: white;\n");
      out.write("            text-decoration: none;\n");
      out.write("            display: block;\n");
      out.write("            padding: 10px 20px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .side-menu ul li a:hover {\n");
      out.write("            background-color: #34495e;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .main-content {\n");
      out.write("            margin-left: 220px;\n");
      out.write("            padding: 20px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        header {\n");
      out.write("            display: flex;\n");
      out.write("            justify-content: space-between;\n");
      out.write("            align-items: center;\n");
      out.write("            background-color: #ecf0f1;\n");
      out.write("            padding: 15px;\n");
      out.write("            border-radius: 5px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .header-right {\n");
      out.write("            display: flex;\n");
      out.write("            align-items: center;\n");
      out.write("            gap: 15px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .user-info {\n");
      out.write("            text-align: right;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .user-info h4 {\n");
      out.write("            margin: 0;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .theme-toggle-btn,\n");
      out.write("        .logout-btn {\n");
      out.write("            padding: 8px 12px;\n");
      out.write("            cursor: pointer;\n");
      out.write("            border: none;\n");
      out.write("            border-radius: 4px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .theme-toggle-btn {\n");
      out.write("            background-color: #bdc3c7;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .logout-btn {\n");
      out.write("            background-color: #e74c3c;\n");
      out.write("            color: white;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .content {\n");
      out.write("            margin-top: 20px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .quick-stats {\n");
      out.write("            display: flex;\n");
      out.write("            gap: 20px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .stat-card {\n");
      out.write("            flex: 1;\n");
      out.write("            color: white;\n");
      out.write("            padding: 20px;\n");
      out.write("            border-radius: 5px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .stat-card:nth-child(1) {\n");
      out.write("            background-color: #3498db;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .stat-card:nth-child(2) {\n");
      out.write("            background-color: #f39c12;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .stat-card:nth-child(3) {\n");
      out.write("            background-color: #9b59b6;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .post {\n");
      out.write("            background-color: #f8f9fa;\n");
      out.write("            padding: 20px;\n");
      out.write("            margin-top: 30px;\n");
      out.write("            border: 1px solid #ddd;\n");
      out.write("            border-radius: 5px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .post-date {\n");
      out.write("            color: #777;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        footer {\n");
      out.write("            margin-top: 30px;\n");
      out.write("            text-align: center;\n");
      out.write("            padding: 10px;\n");
      out.write("            font-size: 14px;\n");
      out.write("            color: #555;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .dark-mode {\n");
      out.write("            background-color: #1e1e1e;\n");
      out.write("            color: white;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .dark-mode .main-content {\n");
      out.write("            background-color: #1e1e1e;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .dark-mode .post {\n");
      out.write("            background-color: #2e2e2e;\n");
      out.write("            border-color: #444;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .dark-mode header {\n");
      out.write("            background-color: #333;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .dark-mode .theme-toggle-btn {\n");
      out.write("            background-color: #666;\n");
      out.write("            color: white;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .dark-mode .logout-btn {\n");
      out.write("            background-color: #c0392b;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    <!-- Side Menu -->\n");
      out.write("    <div class=\"side-menu\">\n");
      out.write("        <div class=\"logo\">\n");
      out.write("            <h2>EduConnect</h2>\n");
      out.write("            <p>Lecture Portal</p>\n");
      out.write("        </div>\n");
      out.write("        <ul>\n");
      out.write("            <li><a href=\"teacherdashboard.jsp\"><i class=\"fas fa-home\"></i> Dashboard</a></li>\n");
      out.write("            <li><a href=\"user?action=list\"><i class=\"fas fa-users\"></i> Manage Classes</a></li>\n");
      out.write("           \n");
      out.write("            <li><a href=\"add_quiz.jsp\"><i class=\"fas fa-edit\"></i> Create Quizzes</a></li>\n");
      out.write("            \n");
      out.write("            <li><a href=\"QuizAnswerReportServlet\"><i class=\"fas fa-tasks\"></i> View Submissions</a></li>\n");
      out.write("             <li><a href=\"managequiz.jsp\"><i class=\"fas fa-file-alt\"></i> Manage Quizzes</a></li>\n");
      out.write("            <li><a href=\"attendance.jsp\"><i class=\"fas fa-clipboard-check\"></i> Attendance</a></li>\n");
      out.write("            <li><a href=\"statistics.jsp\"><i class=\"fas fa-chart-pie\"></i> Reports & Analytics</a></li>\n");
      out.write("         <li>\n");
      out.write("    <a href=\"messages.jsp\">\n");
      out.write("        <i class=\"fas fa-envelope\"></i> Messages \n");
      out.write("        ");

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
        
      out.write("\n");
      out.write("                        <span style=\"background: red; color: white; border-radius: 50%; padding: 4px 8px; font-size: 12px; margin-left: 5px;\">");
      out.print( newMessages );
      out.write("</span>\n");
      out.write("        ");

                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                if (rs2 != null) try { rs2.close(); } catch (SQLException e) { e.printStackTrace(); }
                if (pstmt2 != null) try { pstmt2.close(); } catch (SQLException e) { e.printStackTrace(); }
                if (conn2 != null) try { conn2.close(); } catch (SQLException e) { e.printStackTrace(); }
            }
        
      out.write("\n");
      out.write("    </a>\n");
      out.write("</li>\n");
      out.write("\n");
      out.write("        </ul>\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("    <!-- Main Content -->\n");
      out.write("    <div class=\"main-content\">\n");
      out.write("        <!-- Header -->\n");
      out.write("        \n");
      out.write("        <header>\n");
      out.write("             <div class=\"header-left\">\n");
      out.write("                <h1>Admin Dashboard</h1>\n");
      out.write("            </div>\n");
      out.write("            <div class=\"header-right\">\n");
      out.write("               <div class=\"user-info\">\n");
      out.write("                    <i class=\"fas fa-chalkboard-teacher\" style=\";margin-top: 10px; color: gold;\"></i>\n");
      out.write("                     </div>\n");
      out.write("                    <h2 style=\"margin-bottom: 20px; color: skyblue;\">");
      out.print( usename );
      out.write("</h2>\n");
      out.write("                   \n");
      out.write("                <button class=\"theme-toggle-btn\" id=\"themeToggle\">\n");
      out.write("                    <i class=\"fas fa-moon\"></i> Dark Mode\n");
      out.write("                </button>\n");
      out.write("                <button class=\"logout-btn\">\n");
      out.write("                    <i class=\"fas fa-sign-out-alt\"></i> Logout\n");
      out.write("                </button>\n");
      out.write("            </div></header>\n");
      out.write("            \n");
      out.write("                  <div class=\"content\">\n");
      out.write("            <!-- Quick Stats -->\n");
      out.write("           \n");
      out.write("            </div>\n");
      out.write("            \n");
      out.write("            <div class=\"post\">\n");
      out.write("                <h2>Welcome, ");
      out.print( usename );
      out.write("</h2>\n");
      out.write("                <span class=\"post-date\">Lecture Portal</span>\n");
      out.write("                <hr>\n");
      out.write("               \n");
      out.write("            </div>\n");
      out.write("          \n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        <!-- Footer -->\n");
      out.write("    \n");
      out.write("    \n");
      out.write("\n");
      out.write(" <script>\n");
      out.write("        // Logout functionality\n");
      out.write("        document.querySelector('.logout-btn').addEventListener('click', function() {\n");
      out.write("            if(confirm('Are you sure you want to logout?')) {\n");
      out.write("                window.location.href = 'logout.jsp';\n");
      out.write("            }\n");
      out.write("        });\n");
      out.write("        \n");
      out.write("        // Dark/Light mode toggle functionality\n");
      out.write("        const themeToggle = document.getElementById('themeToggle');\n");
      out.write("        const body = document.body;\n");
      out.write("        \n");
      out.write("        // Check for saved user preference, if any\n");
      out.write("        const currentTheme = localStorage.getItem('theme');\n");
      out.write("        if (currentTheme) {\n");
      out.write("            body.classList.add(currentTheme);\n");
      out.write("            updateButton(currentTheme);\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        themeToggle.addEventListener('click', () => {\n");
      out.write("            if (body.classList.contains('dark-mode')) {\n");
      out.write("                body.classList.remove('dark-mode');\n");
      out.write("                localStorage.setItem('theme', 'light-mode');\n");
      out.write("                updateButton('light-mode');\n");
      out.write("            } else {\n");
      out.write("                body.classList.add('dark-mode');\n");
      out.write("                localStorage.setItem('theme', 'dark-mode');\n");
      out.write("                updateButton('dark-mode');\n");
      out.write("            }\n");
      out.write("        });\n");
      out.write("        \n");
      out.write("        function updateButton(theme) {\n");
      out.write("            if (theme === 'dark-mode') {\n");
      out.write("                themeToggle.innerHTML = '<i class=\"fas fa-sun\"></i> Light Mode';\n");
      out.write("            } else {\n");
      out.write("                themeToggle.innerHTML = '<i class=\"fas fa-moon\"></i> Dark Mode';\n");
      out.write("            }\n");
      out.write("        }\n");
      out.write("    </script>\n");
      out.write("\n");
      out.write("<html>\n");
      out.write("<head>\n");
      out.write("    <title>Manage Quizzes and Questions</title>\n");
      out.write("    <style>\n");
      out.write("        table {\n");
      out.write("            margin: auto;\n");
      out.write("            border-collapse: collapse;\n");
      out.write("            width: 80%;\n");
      out.write("            background-color: #fff;\n");
      out.write("            margin-right: 20px;\n");
      out.write("        }\n");
      out.write("        th, td {\n");
      out.write("            padding: 12px;\n");
      out.write("            border: 1px solid #ccc;\n");
      out.write("            text-align: center;\n");
      out.write("            color: indianred;\n");
      out.write("        }\n");
      out.write("        th {\n");
      out.write("            background-color: #007bff;\n");
      out.write("            color: white;\n");
      out.write("        }\n");
      out.write("        tr:nth-child(even) {\n");
      out.write("            background-color: #f2f2f2;\n");
      out.write("        }\n");
      out.write("        input[type=\"text\"], input[type=\"number\"] {\n");
      out.write("            width: 90%;\n");
      out.write("            padding: 5px;\n");
      out.write("        }\n");
      out.write("        .btn {\n");
      out.write("            padding: 5px 10px;\n");
      out.write("            border: none;\n");
      out.write("            color: white;\n");
      out.write("            cursor: pointer;\n");
      out.write("            border-radius: 4px;\n");
      out.write("        }\n");
      out.write("        .edit-btn {\n");
      out.write("            background-color: #28a745;\n");
      out.write("        }\n");
      out.write("        .delete-btn {\n");
      out.write("            background-color: #dc3545;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    <h2 style=\"text-align: center;\">Manage Quizzes</h2>\n");
      out.write("    ");
 
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/school", "root", "");

            stmt = conn.prepareStatement("SELECT * FROM quizzes ORDER BY quiz_id");
            rs = stmt.executeQuery();
    
      out.write("\n");
      out.write("    <form action=\"ManageQuizServlet\" method=\"post\">\n");
      out.write("        <table>\n");
      out.write("            <tr>\n");
      out.write("                <th>Quiz ID</th>\n");
      out.write("                <th>Title</th>\n");
      out.write("                <th>Description</th>\n");
      out.write("                <th>Total Marks</th>\n");
      out.write("                <th>Actions</th>\n");
      out.write("            </tr>\n");
      out.write("            ");
 while (rs.next()) {
                int quizId = rs.getInt("quiz_id");
            
      out.write("\n");
      out.write("            <tr>\n");
      out.write("                <td>");
      out.print( quizId );
      out.write("</td>\n");
      out.write("                <td><input type=\"text\" name=\"title_");
      out.print( quizId );
      out.write("\" value=\"");
      out.print( rs.getString("title") );
      out.write("\" /></td>\n");
      out.write("                <td><input type=\"text\" name=\"description_");
      out.print( quizId );
      out.write("\" value=\"");
      out.print( rs.getString("description") );
      out.write("\" /></td>\n");
      out.write("                <td><input type=\"number\" name=\"marks_");
      out.print( quizId );
      out.write("\" value=\"");
      out.print( rs.getInt("total_marks") );
      out.write("\" /></td>\n");
      out.write("                <td>\n");
      out.write("                    <button class=\"btn edit-btn\" name=\"action\" value=\"update_");
      out.print( quizId );
      out.write("\">Update</button>\n");
      out.write("                    <button class=\"btn delete-btn\" name=\"action\" value=\"delete_");
      out.print( quizId );
      out.write("\"\n");
      out.write("                            onclick=\"return confirm('Are you sure you want to delete this quiz?')\">Delete</button>\n");
      out.write("                </td>\n");
      out.write("            </tr>\n");
      out.write("            ");
 } 
      out.write("\n");
      out.write("        </table>\n");
      out.write("    </form>\n");
      out.write("\n");
      out.write("    <h2 style=\"text-align: center; margin-top: 40px;\">Manage Questions</h2>\n");
      out.write("    ");

        stmt = conn.prepareStatement("SELECT * FROM questions ORDER BY question_id");
        rs = stmt.executeQuery();
    
      out.write("\n");
      out.write("    <form action=\"ManageQuestionServlet\" method=\"post\">\n");
      out.write("        <table>\n");
      out.write("            <tr>\n");
      out.write("                <th>Question ID</th>\n");
      out.write("                <th>Question Text</th>\n");
      out.write("                <th>Correct Answer</th>\n");
      out.write("                <th>Mark</th>\n");
      out.write("                <th>Actions</th>\n");
      out.write("            </tr>\n");
      out.write("            ");
 while (rs.next()) {
                int questionId = rs.getInt("question_id");
            
      out.write("\n");
      out.write("            <tr>\n");
      out.write("                <td>");
      out.print( questionId );
      out.write("</td>\n");
      out.write("                <td><input type=\"text\" name=\"text_");
      out.print( questionId );
      out.write("\" value=\"");
      out.print( rs.getString("question_text") );
      out.write("\" /></td>\n");
      out.write("                <td><input type=\"text\" name=\"answer_");
      out.print( questionId );
      out.write("\" value=\"");
      out.print( rs.getString("correct_answer") );
      out.write("\" /></td>\n");
      out.write("                <td><input type=\"number\" name=\"mark_");
      out.print( questionId );
      out.write("\" value=\"");
      out.print( rs.getInt("mark") );
      out.write("\" /></td>\n");
      out.write("                <td>\n");
      out.write("                    <button class=\"btn edit-btn\" name=\"action\" value=\"update_");
      out.print( questionId );
      out.write("\">Update</button>\n");
      out.write("                    <button class=\"btn delete-btn\" name=\"action\" value=\"delete_");
      out.print( questionId );
      out.write("\"\n");
      out.write("                            onclick=\"return confirm('Are you sure you want to delete this question?')\">Delete</button>\n");
      out.write("                </td>\n");
      out.write("            </tr>\n");
      out.write("            ");
 } 
      out.write("\n");
      out.write("        </table>\n");
      out.write("    </form>\n");
      out.write("    ");
 
        } catch (Exception e) {
            out.println("<p style='color:red; text-align:center;'>Error: " + e.getMessage() + "</p>");
        } finally {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        }
    
      out.write("\n");
      out.write("</body>\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
