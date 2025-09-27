<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<%@page import="classes.DBUtil"%>

<jsp:include page="header.jsp" />

<style>
    .me{
        width: 700px;
        margin-left: 40px;
    }
    .transcript-header {
        background-color: #fff;
        padding: 20px;
        margin-bottom: 20px;
        border-left: 5px solid #007bff;
    }
    .transcript-header h1 {
        margin: 0;
        color: #007bff;
    }
    .transcript-header p {
        margin: 5px 0;
        font-size: 16px;
        color:  springgreen;
    }
    table {
        width: 100%;
        border-collapse: collapse;
        background: white;
    }
    th, td {
        color:  grey;
        border: 1px solid #ccc;
        padding: 12px;
        text-align: center;
    }
    th {
        background-color: #007bff;
        color: white;
    }
    tr:nth-child(even) {
        background-color: #f2f2f2;
    }
    .summary {
        background-color: #fff;
        padding: 20px;
        margin-top: 30px;
        border-left: 5px solid #28a745;
    }
    .summary h2 {
        margin-top: 0;
        color: #28a745;
    }
    .summary p {
        color: grey;
        font-size: 16px;
    }
    .grade {
        font-size: 18px;
        font-weight: bold;
        color: #28a745;
    }
    .grade.fail {
        color: #dc3545;
    }
</style>

<%
    List<Map<String, Object>> quizData = (List<Map<String, Object>>) request.getAttribute("quizData");

    String fullname = "";
    String regnumber = "";

    if (quizData != null && !quizData.isEmpty()) {
        String username = (String) quizData.get(0).get("username");

        try {
            Connection conn = DBUtil.getConnection();
            PreparedStatement stmt = conn.prepareStatement("SELECT fullname, regnumber FROM students WHERE username = ?");
            stmt.setString(1, username);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                fullname = rs.getString("fullname");
                regnumber = rs.getString("regnumber");
            }

            rs.close();
            stmt.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    int totalObtained = 0;
    int totalMarks = 0;

    if (quizData != null && !quizData.isEmpty()) {
        for (Map<String, Object> row : quizData) {
            totalObtained += (int) row.get("obtained");
            totalMarks += (int) row.get("total");
        }
    }

    double overallPercentage = totalMarks > 0 ? (totalObtained * 100.0 / totalMarks) : 0.0;
    String grade = "F";

    if (overallPercentage >= 90) grade = "A+";
    else if (overallPercentage >= 80) grade = "A";
    else if (overallPercentage >= 70) grade = "B";
    else if (overallPercentage >= 60) grade = "C";
    else if (overallPercentage >= 50) grade = "D";
    else grade = "F";
%>
<div class="me">
<div class="transcript-header">
    <h1>Transcript for <%= fullname %></h1>
    <p><strong>Username:</strong> <%= (quizData != null && !quizData.isEmpty()) ? quizData.get(0).get("username") : "N/A" %></p>
    <p><strong>Registration Number:</strong> <%= regnumber %></p>
</div>

<table>
    <thead>
        <tr>
            <th>Quiz Title</th>
            <th>Obtained Marks</th>
            <th>Total Marks</th>
            <th>Percentage</th>
        </tr>
    </thead>
    <tbody>
    <%
        if (quizData != null && !quizData.isEmpty()) {
            for (Map<String, Object> row : quizData) {
    %>
        <tr>
            <td><%= row.get("title") %></td>
            <td><%= row.get("obtained") %></td>
            <td><%= row.get("total") %></td>
            <td><%= String.format("%.2f", row.get("percentage")) %> %</td>
        </tr>
    <%
            }
        } else {
    %>
        <tr><td colspan="4">No quiz data available.</td></tr>
    <%
        }
    %>
    </tbody>
</table>

<div class="summary">
    <h2>Transcript Summary</h2>
    <p><strong>Total Obtained Marks:</strong> <%= totalObtained %></p>
    <p><strong>Total Possible Marks:</strong> <%= totalMarks %></p>
    <p><strong>Overall Percentage:</strong> <%= String.format("%.2f", overallPercentage) %> %</p>
    <p class="grade <%= grade.equals("F") ? "fail" : "" %>"><strong>Grade:</strong> <%= grade %></p>
</div>
</div>
<jsp:include page="footer.jsp" />
