<%@ page language="java" %>

<!DOCTYPE html>

<html>
<head>
    <title>Student Login</title>


<style>
    body {
        font-family: Arial, sans-serif;
        background: #eef2f3;
    }

    h2 {
        text-align: center;
        color: #1b3c77;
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
        display: block;
        font-weight: bold;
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

    .btn-box {
        text-align: center;
        margin-top: 12px;
    }

    .btn {
        display: inline-block;
        width: 25%;
        padding: 8px;
        background: #1b3c77;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-weight: bold;
        text-align: center;
        text-decoration: none;
        margin: 5px;
    }

    .btn:hover {
        background: #132a50;
    }

    .error {
        color: red;
        text-align: center;
        margin-top: 12px;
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

<h2>Student Login</h2>

<div class="form-box">


<form action="<%=request.getContextPath()%>/StudentLoginServlet" method="post">

    <label>Username:</label>
    <input type="text" name="username" required>

    <label>Password:</label>
    <input type="password" name="password" required>

    <div class="btn-box">
        <button type="submit" class="btn">Login</button>
        <a href="student_register.jsp" class="btn">Register</a>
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
