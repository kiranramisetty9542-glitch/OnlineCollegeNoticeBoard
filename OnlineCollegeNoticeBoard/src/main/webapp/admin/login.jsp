<%@ page language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f6f6f6;
        }

        h2 {
            text-align: center;
            color: blue;
            text-decoration: underline;
            margin-top: 25px;
        }

        .form-box {
            width: 350px;
            background: white;
            padding: 20px;
            margin: 25px auto;
            border: 1px solid #ddd;
            border-radius: 6px;
        }

        label {
            color: black;
            font-weight: bold;
            display: block;
            margin-bottom: 6px;
        }

        input[type=text],
        input[type=password] {
            width: 90%;
            padding: 8px;
            margin-bottom: 12px;
            border: 1px solid #bbb;
            border-radius: 4px;
        }

        .btn-container {
            display: flex;
            justify-content: space-between;
        }

        .btn {
            width: 25%;
            padding: 8px;
            background: #2c3e50;
            color: white;
            border: none;
            border-radius: 4px;
            text-align: center;
            cursor: pointer;
            text-decoration: none;
        }

        .btn:hover {
            background: #1a242f;
        }

        .error {
            color: red;
            text-align: center;
            margin-top: 10px;
        }
        .back-link { 
           display: block; 
          text-align: center; 
          margin-top: 12px; 
          text-decoration: none; 
        
          color: #1b3c77; 
          }
    </style>

</head>
<body>

<h2>Admin Login</h2>

<div class="form-box">

    <form action="../AdminLoginServlet" method="post">

        <label>Username:</label>
        <input type="text" name="username" required>

        <label>Password:</label>
        <input type="password" name="password" required>

        <div class="btn-container">
            <button type="submit" class="btn">Login</button>
            <a href="../admin/admin_register.jsp" class="btn">Register</a>
        </div>
                 <a href="../index.jsp" class="back-link">Back to Home</a>
    </form>

    <%
       String msg = (String) request.getAttribute("msg");
       if (msg != null) {
    %>
       <p class="error"><%=msg%></p>
    <%
       }
    %>

</div>

</body>
</html>

