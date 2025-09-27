<%@ page import="java.sql.*" %>
<%@ include file="header.jsp" %>
<head>
    <title>View Attendance</title>
    <style>
        table {
            width: 70%;
            margin: auto;
            border-collapse: collapse;
            margin-top: 30px;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: center;
        }
        .kev h2 {
            text-align: center;
            margin-top: 20px;
        }

        /* Style for the Claim link */
        a.claim-link {
            color: #3498db; /* Blue color */
            text-decoration: none;
            font-weight: bold;
            padding: 5px 10px;
            border-radius: 4px;
            background-color: #f0f0f0;
            transition: background-color 0.3s ease, color 0.3s ease;
        }

        /* Hover effect for the Claim link */
        a.claim-link:hover {
            background-color: #3498db;
            color: white;
        }

        /* Active state for the Claim link (when clicked) */
        a.claim-link:active {
            background-color: #2980b9;
        }
    </style>
</head>
<div class="kev">
<h2>Attendance Records</h2>
</div>
<table>
    <tr>
        <th>Student ID</th>
        <th>Full Name</th>
        <th>Status</th>
        <th>Date</th>
        <th>Claim</th>
    </tr>

    <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/school", "root", "");

            String query = "SELECT a.id, s.fullname, a.status, a.date FROM attendance a JOIN students s ON a.id = s.id ORDER BY a.date DESC";
            PreparedStatement stmt = conn.prepareStatement(query);
            ResultSet rs = stmt.executeQuery();

            int displayId = 1; // Start sequential numbering for display

            while (rs.next()) {
    %>
                <tr>
                    <td><%= displayId++ %></td> <!-- Sequential Student ID -->
                    <td><%= rs.getString("fullname") %></td>
                    <td><%= rs.getString("status") %></td>
                    <td><%= rs.getDate("date") %></td>
                    <td><a href="claim.jsp?id=<%= rs.getInt("id") %>" class="claim-link">I Claim</a></td>
                </tr>
    <%
            }

            conn.close();
        } catch (Exception e) {
            out.println("<tr><td colspan='5'>Error loading records: " + e.getMessage() + "</td></tr>");
        }
    %>
</table>
