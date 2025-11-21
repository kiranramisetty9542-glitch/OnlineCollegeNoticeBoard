<!DOCTYPE html>
<html>
<head>
    <title>Admin Registration</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f6f6f6;
        }

        h2 {
            text-align: center;
            color: red;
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
        input[type=email],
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
    </style>

</head>
<body>

<h2>Admin Registration</h2>

<div class="form-box">

  <% if (request.getAttribute("msg") != null) { %>
    <p style="color: green; text-align: center;"><%= request.getAttribute("msg") %></p>
<% } %>



    <form action="../AdminRegisterServlet" method="post">

    <label>Full Name:</label>
    <input type="text" name="name" required>

    <label>Email:</label>
    <input type="email" name="email" required>
    
    <!-- NEW Username Field -->
    <label>Username:</label>
    <input type="text" name="username" required>

    <label>Password:</label>
    <input type="password" name="password" required>

    <div class="btn-container">
        <input type="submit" class="btn" value="Register">
        <a href="../index.jsp" class="btn">Back</a>
    </div>

</form>

</div>



</body>
</html>

