<%@ page import="java.sql.*" %>
<%@ include file="header.jsp" %>
<head>
    <title>Submit Claim</title>
    <style>
        /* General styling for the form */
        form {
            text-align: center;
            margin-top: 50px;
        }

        /* Styling for the textarea (message box) */
        textarea {
            width: 300px;
            height: 100px;
            border: 2px solid #ccc;
            border-radius: 8px;
            padding: 10px;
            font-size: 14px;
            font-family: Arial, sans-serif;
            transition: border 0.3s ease;
        }

        textarea:focus {
            border-color: #007bff;
            outline: none;
        }

        /* Button styling */
        button {
            padding: 12px 24px;
            font-size: 16px;
            background-color: #28a745;
            border: none;
            color: white;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        /* Button hover effect */
        button:hover {
            background-color: #218838;
        }

        /* Styling for form input elements (like hidden fields) */
        input[type="hidden"] {
            display: none;
        }

        /* Custom cursor when hovering over the submit button */
        button:hover {
            cursor: pointer;
        }

        /* Custom error or success message */
        .message {
            font-size: 20px;
            color: green;
            text-align: center;
        }
    </style>
    <script type="text/javascript">
        // Function to display popup and redirect after a successful claim
        function showClaimSuccess() {
            alert("Your claim has been successfully submitted!");
            // Redirect to the 'viewattendance.jsp' page after 2 seconds
            setTimeout(function() {
                window.location.href = "viewAttendance.jsp?claim=success";
            }, 2000);
        }
    </script>
</head>

<%
    // Get the attendance_id from the URL parameter
    String attendanceId = request.getParameter("id");
    if (attendanceId == null || attendanceId.isEmpty()) {
        out.println("<h1 class='message'>Please wait a moment...</h1>");
    } else {
%>
    <form action="SubmitClaim" method="post">
        <input type="hidden" name="attendance_id" value="<%= attendanceId %>">
        <textarea name="message" placeholder="Enter your claim message" required></textarea><br><br>
        <button type="submit">Submit Claim</button>
    </form>
<% 
    }
%>

<%-- If the claim has been successfully submitted, call the JS function to show success message --%>
<%
    String claimStatus = request.getParameter("claimStatus");
    if ("success".equals(claimStatus)) {
%>
    <script type="text/javascript">
        // Display the success popup
        showClaimSuccess();
    </script>
<% 
    }
%>

<%@ include file="footer.jsp" %>
