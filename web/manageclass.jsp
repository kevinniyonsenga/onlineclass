
<%@ page import="models.managestu" %>
<%@ page import="java.util.List" %>


    <!-- Main Content -->
    <div class="main-content">
        <h2>Abajyanama List</h2>

        <table class="table table-bordered table-striped">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                   
                    <th>Name</th>
                    <th>Function</th>
                    <th>Sector</th>
                    <th>Phone</th>
                    <th colspan="2">Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<managestu> list = (List<managestu>) request.getAttribute("abajyanamaList");
                    if (list != null && !list.isEmpty()) {
                        for (managestu a : list) {
                %>
                <tr>
                    <td><%= a.getId() %></td>
                    
                    <td><%= a.getFullname() %></td>
                    <td><%= a.getEmail() %></td>
                    <td><%= a.getUsername() %></td>
                    <td><%= a.getRegnumber() %></td>
                    <td><a href="editabajyanama?id=<%= a.getId() %>" class="btn btn-primary btn-sm">Edit</a></td>
                    <td><a href="deleteabajyanama?id=<%= a.getId() %>" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure?')">Delete</a></td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="8" class="text-center">No data found</td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>

        <a href="addstudent.jsp" class="btn btn-success">Add New</a>
    </div>

