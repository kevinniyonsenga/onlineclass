
<%@ page import="java.util.List" %>
<%@ page import="example.user" %>
<%@ include file="header1.jsp" %>
  
    <style>
 

        .navbar {
            background-color:  #3399ff;
            padding: 15px 25px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            margin-left: 210px;
        }

        .navbar h1 {
            color: white;
            font-size: 22px;
            margin: 0;
        }

        .add-user-btn {
            background-color: #ffffff;
            color: #0a75ad;
            border: none;
            padding: 10px 18px;
            font-weight: 600;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
            transition: background-color 0.3s, color 0.3s;
        }

        .add-user-btn:hover {
            background-color: #e1f5fe;
            color: #064d72;
        }

        .table-container {
            max-width: 1000px;
            margin: 40px auto;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            overflow-x: auto;
            margin-right: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #e0e0e0;
            color:#2c3e50;
        }

        th {
            background-color: #0a75ad;
            color: white;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        tr:hover {
            background-color: #e3f2fd;
        }

        .action-btn {
            padding: 8px 12px;
            border: none;
            border-radius: 5px;
            font-size: 14px;
            text-decoration: none;
            font-weight: bold;
            color: white;
            transition: background-color 0.3s ease;
        }

        .action-btn.edit {
            background-color: #1e88e5;
        }

        .action-btn.edit:hover {
            background-color: #42a5f5;
        }

        .action-btn.delete {
            background-color: #e53935;
        }

        .action-btn.delete:hover {
            background-color: #ef5350;
        }

        @media (max-width: 600px) {
            .navbar {
                flex-direction: column;
                align-items: flex-start;
            }
            .add-user-btn {
                margin-top: 10px;
                width: 100%;
            }
        }
    </style>

<div class="navbar">
    <h1>Student Management App</h1>
    <a href="addstudent.jsp" class="add-user-btn">Add New Student</a>
</div>

<div class="table-container">
    <table>
        <tr>
            <th>No</th>
            <th>Full Name</th>
            <th>Email</th>
            <th>Username</th>
            <th>Registration Number</th>
            <th>Actions</th>
        </tr>
        <%
            List<user> userList = (List<user>) request.getAttribute("userList");
            int count = 1;
            if (userList != null && !userList.isEmpty()) {
                for (user u : userList) {
        %>
        <tr>
            <td><%= count++ %></td>
            <td><%= u.getFullname() %></td>
            <td><%= u.getEmail() %></td>
            <td><%= u.getUsername() %></td>
            <td><%= u.getRegnumber() %></td>
            <td>
                <a href="user?action=edit&id=<%= u.getId() %>" class="action-btn edit">Edit</a>
                <a href="user?action=delete&id=<%= u.getId() %>" class="action-btn delete" onclick="return confirm('Are you sure you want to delete this user?');">Delete</a>
            </td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="6" style="text-align: center; padding: 20px; color: #666;">No users found.</td>
        </tr>
        <% } %>
    </table>
</div>

<%@ include file="footer.jsp" %>