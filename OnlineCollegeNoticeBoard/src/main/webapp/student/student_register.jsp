<!DOCTYPE html>
<html>
<head>
    <title>Student Registration</title>
    <!DOCTYPE html>

<html>
<head>
    <title>Student Registration</title>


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
        font-weight: bold;
        color: black;
        display: block;
        margin-bottom: 6px;
    }

    input[type=text],
    input[type=email],
    input[type=password],
    input[type=number] {
        width: 90%;
        padding: 8px;
        margin-bottom: 12px;
        border: 1px solid #bbb;
        border-radius: 4px;
    }

    .btn-box {
        display: flex;
        justify-content: space-between;
    }

    .btn {
        width: 25%;
        padding: 10px;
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

<h2>Student Registration</h2>

<div class="form-box">


<% if (request.getParameter("msg") != null) { %>
    <p style="color:blue; text-align:center;">
        <%= request.getParameter("msg") %>
    </p>
<% } %>

<form action="../StudentRegisterServlet" method="post">

    <label>Name:</label>
    <input type="text" name="name" required>

    <label>Email:</label>
    <input type="email" name="email" required>

    <label>Univ.Regd.No:</label>
    <input type="number" name="rollno" min="2324101" max="2324266" required>

    <label>Password:</label>
    <input type="password" name="password" required>

    <div class="btn-box">
        <input type="submit" class="btn" value="Register">
        <a href="../index.jsp" class="btn">Back Home</a>
    </div>

</form>


</div>

</body>
</html>

</div>

</body>
</html>
