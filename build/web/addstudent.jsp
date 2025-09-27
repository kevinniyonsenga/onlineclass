<%@ include file="header1.jsp" %>
<style>
   
    .h h1{
        right: 30px; 
        margin-top: 30px;
         margin-left: 120px;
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
        color: white;
        font-weight: 500;
        font-size: 15px;
        border-color: green;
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
    <div class="h">
    <h1>Add New student</h1>
    </div>
    <c:if test="${not empty error}">
        <div class="error">${error}</div>
    </c:if>

    <form action="user?action=add" method="post">
        <div class="form-container">
            <label for="fullname">Full Name:</label>
            <input type="text" id="fullname" name="fullname" required>

            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>

            <label for="username">Username:</label>
            <input type="text" id="username" name="username" required>

            <label for="regnumber">Reg No:</label>
            <input type="number" id="regnumber" name="regnumber" required>

            <button type="submit">Add student</button>
           <a href="user?action=list">Go to student List</a> 
        </div>
    </form>

   
</center>

<%@ include file="footer.jsp" %>
