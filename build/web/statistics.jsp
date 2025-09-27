<%@ page import="java.sql.*" %>

<%@ include file="header1.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>Quiz Statistics</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<style>
    .doi{
        width: 800px;
        margin-left: 300px;
    }
    .doi h2{
    margin-left: 300px;
    color: gold;
    }
</style>
<body>
    <div class="doi">
    <h2>Quiz  General Statistics </h2>
    <hr>
    <canvas id="marksChart" width="600" height="400"></canvas>

    <%
        // Database connection
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;
        String titles = "";
        String marks = "";

        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/school", "root", "");
            stmt = conn.createStatement();
            rs = stmt.executeQuery("SELECT title, total_marks FROM ttotalmarks");

            while (rs.next()) {
                titles += "\"" + rs.getString("title") + "\",";
                marks += rs.getInt("total_marks") + ",";
            }

            if (!titles.isEmpty()) {
                titles = titles.substring(0, titles.length() - 1); // remove trailing comma
                marks = marks.substring(0, marks.length() - 1);
            }
        } catch (Exception e) {
            out.println("Database error: " + e.getMessage());
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (stmt != null) stmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    %>

    <script>
        const ctx = document.getElementById('marksChart').getContext('2d');
        const marksChart = new Chart(ctx, {
            type: 'bar',
            data: {
                labels: [<%= titles %>],
                datasets: [{
                    label: 'Total Marks',
                    data: [<%= marks %>],
                    backgroundColor: 'rgba(54, 162, 235, 0.6)',
                    borderColor: 'rgba(54, 162, 235, 1)',
                    borderWidth: 1
                }]
            },
            options: {
                scales: {
                    y: {
                        beginAtZero: true,
                        stepSize: 1
                    }
                }
            }
        });
    </script>
    </div>
</body>
</html>
<%@ include file="footer.jsp" %>

