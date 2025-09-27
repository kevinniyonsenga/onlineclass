
<%@ page import="example.user" %>
<%@ include file="header1.jsp" %>
<%
    user user = (user) request.getAttribute("user");
%>


<style>
   
    h1{
        margin-left: 110px; 
        margin-top: 30px;
    }

     .form-container {
        background-color: #3399ff;
        padding: 50px 60px;
        border-radius: 12px;
        border: 1px solid #d0e4ff;
        box-shadow: 0 6px 20px rgba(0, 102, 204, 0.15);
        width: 100%;
        max-width: 600px;
        box-sizing: border-box;
        margin-left: 160px;
    }
    .form-container label {
        display: block;
        margin-top: 20px;
        font-weight: bold;
        color: #003366;
        font-size: 15px;
    }

    .form-container input {
        width: 100%;
        padding: 12px;
        margin-top: 8px;
        border: 1px solid #c2d9f5;
        border-radius: 6px;
        background-color: #f9fcff;
        font-size: 15px;
        transition: border-color 0.3s ease;
    }

    .form-container input:focus {
        border-color: #3399ff;
        outline: none;
    }

    .form-container button {
        margin-top: 30px;
        padding: 14px;
        width: 100%;
        background-color: #007bff;
        color: white;
        font-size: 16px;
        font-weight: bold;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    .form-container button:hover {
        background-color: #0056b3;
    }

    a {
        margin-top: 20px;
        display: inline-block;
        text-decoration: none;
        color: #0056b3;
        font-weight: 500;
        font-size: 15px;
    }

    a:hover {
        text-decoration: underline;
    }

    .error {
        color: red;
        font-weight: bold;
        margin-bottom: 15px;
    }
</style>


<center>
  <h1>Student Editing</h1>
  <div class="form-container">
    <form action="user?action=update" method="post">
      <input type="hidden" name="id" value="<%= user.getId() %>">

      <label for="fullname">Full Name:</label>
      <input type="text" id="fullname" name="fullname" value="<%= user.getFullname() %>" required>

      <label for="email">Email:</label>
      <input type="email" id="email" name="email" value="<%= user.getEmail() %>" required>

      <label for="username">Username:</label>
      <input type="text" id="username" name="username" value="<%= user.getUsername() %>" required>

      <label for="regnumber">Registration Number:</label>
      <input type="number" id="regnumber" name="regnumber" value="<%= user.getRegnumber() %>" required>

      <button type="submit">Save</button>
    </form>
  </div>
</center>
<%@ include file="footer.jsp" %>

