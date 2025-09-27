<%@ page import="java.sql.*" %>
<%@ include file="header1.jsp" %>
<head>
    <title>Manage Attendance</title>
    <style>
        table {
            width: 70%;
            margin: 30px auto;
            border-collapse: collapse;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin-right: 55px;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
            font-family: Arial, sans-serif;
        }

        h2 {
            text-align: center;
            margin-top: 30px;
            font-family: 'Segoe UI', sans-serif;
        }

        .btn {
            padding: 8px 14px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
            font-size: 14px;
        }

        .btn[name="action"][value="update"] {
            background-color: #3498db;
            color: white;
        }

        .btn[name="action"][value="update"]:hover {
            background-color: #2980b9;
        }

        .btn[name="action"][value="delete"] {
            background-color: #e74c3c;
            color: white;
        }

        .btn[name="action"][value="delete"]:hover {
            background-color: #c0392b;
        }

        select[name="status"] {
            padding: 6px 10px;
            border-radius: 4px;
            border: 1px solid #ccc;
            background-color: #f9f9f9;
            font-size: 14px;
            font-family: Arial, sans-serif;
        }

        select[name="status"]:focus {
            border-color: #3498db;
            outline: none;
            box-shadow: 0 0 4px rgba(52, 152, 219, 0.6);
        }
    </style>
</head>

<h2>Manage Attendance Records</h2>

<table>
    <tr>
        <th>#</th>
        <th>Username</th>
        <th>Status</th>
        <th>Date</th>
        <th>Action</th>
    </tr>
<%
    int serial = 1;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/school", "root", "");
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT * FROM attendance ORDER BY date DESC");

        while (rs.next()) {
            int attId = rs.getInt("id");
            String status = rs.getString("status");
            String username = rs.getString("username");
            Date date = rs.getDate("date");
%>
    <tr>
        <form action="UpdateDeleteAttendance" method="post">
            <td><%= serial++ %></td>
            <td><%= username %><input type="hidden" name="username" value="<%= username %>"></td>
            <td>
                <select name="status">
                    <option value="Present" <%= "Present".equals(status) ? "selected" : "" %>>Present</option>
                    <option value="Absent" <%= "Absent".equals(status) ? "selected" : "" %>>Absent</option>
                </select>
            </td>
            <td><%= date %><input type="hidden" name="date" value="<%= date %>"></td>
            <td>
                <input type="hidden" name="id" value="<%= attId %>">
                <button class="btn" name="action" value="update">Update</button>
                <button class="btn" name="action" value="delete">Delete</button>
            </td>
        </form>
    </tr>
<%
        }
        conn.close();
    } catch (Exception e) {
        out.println("<tr><td colspan='5'>Error: " + e.getMessage() + "</td></tr>");
    }
%>
</table>
