package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class lecturelogin_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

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

      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("<head>\n");
      out.write("    <title>Login System</title>\n");
      out.write("    <style>\n");
      out.write("        body {\n");
      out.write("            font-family: Arial, sans-serif;\n");
      out.write("            background-color: #f4f4f9;\n");
      out.write("            margin: 0;\n");
      out.write("            padding: 0;\n");
      out.write("            display: flex;\n");
      out.write("            justify-content: center;\n");
      out.write("            align-items: center;\n");
      out.write("            height: 100vh;\n");
      out.write("        }\n");
      out.write("        .login-container {\n");
      out.write("            background: white;\n");
      out.write("            padding: 2rem;\n");
      out.write("            border-radius: 8px;\n");
      out.write("            box-shadow: 0 0 10px rgba(0,0,0,0.1);\n");
      out.write("            width: 320px;\n");
      out.write("        }\n");
      out.write("        h2 {\n");
      out.write("            text-align: center;\n");
      out.write("            color: #333;\n");
      out.write("        }\n");
      out.write("        .form-group {\n");
      out.write("            margin-bottom: 1rem;\n");
      out.write("        }\n");
      out.write("        label {\n");
      out.write("            display: block;\n");
      out.write("            margin-bottom: 0.5rem;\n");
      out.write("            font-weight: bold;\n");
      out.write("        }\n");
      out.write("        input[type=\"text\"],\n");
      out.write("        input[type=\"password\"] {\n");
      out.write("            width: 100%;\n");
      out.write("            padding: 0.5rem;\n");
      out.write("            border: 1px solid #ddd;\n");
      out.write("            border-radius: 4px;\n");
      out.write("            box-sizing: border-box;\n");
      out.write("        }\n");
      out.write("        .btn-login {\n");
      out.write("            width: 100%;\n");
      out.write("            padding: 0.7rem;\n");
      out.write("            background-color: #4CAF50;\n");
      out.write("            color: white;\n");
      out.write("            border: none;\n");
      out.write("            border-radius: 4px;\n");
      out.write("            cursor: pointer;\n");
      out.write("            font-size: 1rem;\n");
      out.write("            margin-bottom: 1rem;\n");
      out.write("        }\n");
      out.write("        .btn-login:hover {\n");
      out.write("            background-color: #45a049;\n");
      out.write("        }\n");
      out.write("        .error-message {\n");
      out.write("            color: red;\n");
      out.write("            text-align: center;\n");
      out.write("            margin-bottom: 1rem;\n");
      out.write("        }\n");
      out.write("        .success-message {\n");
      out.write("            color: #2e7d32;\n");
      out.write("            background-color: #e8f5e9;\n");
      out.write("            text-align: center;\n");
      out.write("            margin-bottom: 1rem;\n");
      out.write("            padding: 10px;\n");
      out.write("            border-radius: 4px;\n");
      out.write("            border: 1px solid #c8e6c9;\n");
      out.write("        }\n");
      out.write("        .login-link {\n");
      out.write("            text-align: center;\n");
      out.write("            margin-top: 1rem;\n");
      out.write("        }\n");
      out.write("        .login-link a {\n");
      out.write("            color: #007bff; /* Blue text color */\n");
      out.write("            text-decoration: none;\n");
      out.write("            border: 2px solid #007bff; /* Blue border */\n");
      out.write("            padding: 5px 10px; /* Add padding around the text */\n");
      out.write("            border-radius: 4px; /* Rounded corners */\n");
      out.write("            font-weight: bold;\n");
      out.write("            transition: background-color 0.3s, border-color 0.3s, color 0.3s; /* Smooth transition */\n");
      out.write("        }\n");
      out.write("        .login-link a:hover {\n");
      out.write("            background-color: #007bff; /* Blue background on hover */\n");
      out.write("            color: white; /* White text on hover */\n");
      out.write("            border-color: #0056b3; /* Darker blue border on hover */\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    <div class=\"login-container\">\n");
      out.write("        <h2>User Login</h2>\n");
      out.write("        \n");
      out.write("        ");
      out.write("\n");
      out.write("        ");
 if (request.getAttribute("successMessage") != null) { 
      out.write("\n");
      out.write("            <div class=\"success-message\">\n");
      out.write("                ");
      out.print( request.getAttribute("successMessage") );
      out.write("\n");
      out.write("            </div>\n");
      out.write("        ");
 } 
      out.write("\n");
      out.write("\n");
      out.write("        ");
      out.write("\n");
      out.write("        ");
 if (errorMessage != null) { 
      out.write("\n");
      out.write("            <div class=\"error-message\">");
      out.print( errorMessage );
      out.write("</div>\n");
      out.write("        ");
 } 
      out.write("\n");
      out.write("        \n");
      out.write("        <form method=\"post\">\n");
      out.write("            <div class=\"form-group\">\n");
      out.write("                <label for=\"usename\">Username:</label>\n");
      out.write("                <input type=\"text\" id=\"usename\" name=\"usename\" required>\n");
      out.write("            </div>\n");
      out.write("            <div class=\"form-group\">\n");
      out.write("                <label for=\"password\">Password:</label>\n");
      out.write("                <input type=\"password\" id=\"password\" name=\"password\" required>\n");
      out.write("            </div>\n");
      out.write("            <button type=\"submit\" class=\"btn-login\">Login as Lecture</button>\n");
      out.write("        </form>\n");
      out.write("        \n");
      out.write("        <div class=\"login-link\">\n");
      out.write("            <a href=\"index.html\">Back Home</a>\n");
      out.write("        </div>\n");
      out.write("    </div>\n");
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
