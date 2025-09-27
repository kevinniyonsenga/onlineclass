<%@ page import="java.sql.*" %>
<%@ include file="header1.jsp" %>
<head>
    <title>Attendance List</title>
    <style>
        /* General styling */
        .goo h2 {
            text-align: center;
            color: #007bff;
            margin-top: 30px;
        }

        /* Table styling */
        .goo table {
            width: 60%;
            margin: 30px auto;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
        }

        .goo th, td {
            padding: 12px 20px;
            text-align: center;
            border: 1px solid #ddd;
            font-size: 16px;
        }

        .goo th {
            background-color: #007bff;
            color: white;
            border-top-left-radius: 8px;
            border-top-right-radius: 8px;
        }
        
        .goo tr{
            color:#555;
        }
        .goo tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        .goo tr:hover {
            background-color: #e9ecef;
        }

        /* Radio buttons styling */
        .radio-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
        }

        .radio-buttons input[type="radio"] {
            accent-color: #007bff;
            transform: scale(1.3);
            margin-right: 10px;
            transition: transform 0.3s ease;
        }

        .radio-buttons input[type="radio"]:hover {
            transform: scale(1.4);
        }

        .radio-buttons label {
            font-size: 16px;
            font-weight: 600;
            color: #555;
            cursor: pointer;
        }

        /* Button styling */
        .goo button {
            padding: 12px 30px;
            font-size: 18px;
            color: white;
            background-color: #28a745;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.3s ease;
            box-shadow: 0 4px 8px rgba(0, 123, 255, 0.2);
        }

        .goo button:hover {
            background-color: #218838;
            transform: translateY(-2px);
        }

        .goo button:focus {
            outline: none;
        }

        /* Submit button container styling */
        .submit-container {
            text-align: center;
            margin-top: 30px;
        }

        /* Error message */
        .error-message {
            color: red;
            font-size: 18px;
            text-align: center;
        }
    </style>
</head>
<div class="goo">
<h2>Attendance Tracker</h2>

<form action="SubmitAttendance" method="post">
    <table>
        <tr>
            <th>Student ID</th>
            <th>Full Name</th>
            <th>Status</th>
        </tr>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/school", "root", "");
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM students");

                int displayId = 1; // Start sequential numbering for display

                while (rs.next()) {
                    int studentId = rs.getInt("id");
                    String fullname = rs.getString("fullname");
        %>
                <tr>
                    <td><%= displayId++ %></td> <!-- Sequential Student ID -->
                    <td><%= fullname %></td>
                    <td class="radio-buttons">
                        <label>
                            <input type="radio" name="status_<%= studentId %>" value="Present" required> Present
                        </label>
                        <label>
                            <input type="radio" name="status_<%= studentId %>" value="Absent"> Absent
                        </label>
                    </td>
                </tr>
        <%
                }
                conn.close();
            } catch (Exception e) {
                out.println("<tr><td colspan='3' class='error-message'>Error loading students: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>

    <div class="submit-container">
        <button type="submit">Submit Attendance</button>
    </div>
    
</form>
</div>
