
import example.user;
import example.userDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/user")
public class manageservlet extends HttpServlet {
    private final userDAO userDAO = new userDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            switch (action) {
                case "list":
                    List<user> userList = userDAO.getAllUsers();
                    request.setAttribute("userList", userList);
                    request.getRequestDispatcher("studentlist.jsp").forward(request, response);
                    break;
                case "delete":
                    String idToDeleteParam = request.getParameter("id");
                    if (idToDeleteParam == null || idToDeleteParam.isEmpty()) {
                        response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing ID for deletion.");
                        return;
                    }
                    int idToDelete = Integer.parseInt(idToDeleteParam);
                    userDAO.deleteUser(idToDelete);
                    showAlertAndRedirect(response, "User deleted successfully!", "user?action=list");
                    break;
                case "edit":
                    String idToEditParam = request.getParameter("id");
                    if (idToEditParam == null || idToEditParam.isEmpty()) {
                        response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing ID for edit.");
                        return;
                    }
                    int idToEdit = Integer.parseInt(idToEditParam);
                    user userToEdit = userDAO.getUserById(idToEdit);
                    if (userToEdit == null) {
                        response.sendError(HttpServletResponse.SC_NOT_FOUND, "User not found.");
                        return;
                    }
                    request.setAttribute("user", userToEdit);
                    request.getRequestDispatcher("editstudent.jsp").forward(request, response);
                    break;
                default:
                    response.sendRedirect(request.getContextPath() + "/user?action=list");
                    break;
            }
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid ID format.");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "An unexpected error occurred.");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            switch (action) {
                case "add":
                    handleAddUser(request, response);
                    break;
                case "update":
                    handleUpdateUser(request, response);
                    break;
                default:
                    response.sendRedirect(request.getContextPath() + "/user?action=list");
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "An error occurred while processing the request.");
        }
    }

    private void handleAddUser(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        int regnumber = Integer.parseInt(request.getParameter("regnumber"));

        if (isNullOrEmpty(fullname) || isNullOrEmpty(email) || isNullOrEmpty(username) || regnumber <= 0) {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("managestudent.jsp").forward(request, response);
            return;
        }

        userDAO.addUser(fullname, email, username, regnumber);
        showAlertAndRedirect(response, "User added successfully!", "user?action=list");
    }

    private void handleUpdateUser(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        int regnumber = Integer.parseInt(request.getParameter("regnumber"));

        if (isNullOrEmpty(fullname) || isNullOrEmpty(email) || isNullOrEmpty(username) || regnumber <= 0) {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("editstudent.jsp").forward(request, response);
            return;
        }

        userDAO.updateUser(id, fullname, email, username, regnumber);
        showAlertAndRedirect(response, "User updated successfully!", "user?action=list");
    }

    private boolean isNullOrEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }

    private void showAlertAndRedirect(HttpServletResponse response, String message, String redirectUrl) throws IOException {
        response.setContentType("text/html");
        response.getWriter().println("<html><head><title>Alert</title></head><body>");
        response.getWriter().println("<script type='text/javascript'>");
        response.getWriter().println("alert('" + message + "');");
        response.getWriter().println("window.location.href='" + redirectUrl + "';");
        response.getWriter().println("</script>");
        response.getWriter().println("</body></html>");
    }
}
