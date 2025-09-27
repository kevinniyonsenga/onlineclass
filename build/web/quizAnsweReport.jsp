<%@ page import="java.util.*" %>
<jsp:include page="header1.jsp" />

<style>
    .report-container {
        width: 70%;
        margin: 30px auto;
        margin-right: 60px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background-color: white;
    }

    th, td {
        border: 1px solid #ddd;
        padding: 10px;
        text-align: center;
    }

    th {
        background-color: #007bff;
        color: white;
    }
    tr{
        color: graytext;
    }
    tr:nth-child(even) {
        background-color: #f9f9f9;
    }

    .report-container h2 {
        text-align: center;
        margin-bottom: 20px;
    }
</style>

<div class="report-container">
    <h2>Quiz Answer Report</h2>
    <table>
        <thead>
            <tr>
                <th>Quiz ID</th>
                <th>Quiz Title</th>
                <th>Username</th>
                <th>Question Number</th>
                <th>Selected Answer</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<Map<String, Object>> answerData = (List<Map<String, Object>>) request.getAttribute("answerData");

                if (answerData != null && !answerData.isEmpty()) {
                    int displayId = 1; // Sequential quiz ID for display
                    for (Map<String, Object> row : answerData) {
            %>
                <tr>
                    <td><%= displayId++ %></td> <!-- Sequential Quiz ID -->
                    <td><%= row.get("title") %></td>
                    <td><%= row.get("username") %></td>
                    <td><%= row.get("question_number") %></td>
                    <td><%= row.get("selected_answer") %></td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr><td colspan="5">No data available.</td></tr>
            <%
                }
            %>
        </tbody>
    </table>
</div>

<jsp:include page="footer.jsp" />
