<%@ page language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Notice</title>
</head>
<body>

<h2>Add a New Notice</h2>

<form action="../AddNoticeServlet" method="post">
    <label>Title:</label>
    <input type="text" name="title" required><br><br>

    <label>Description:</label>
    <textarea name="description" required></textarea><br><br>

    <label>Date:</label>
    <input type="date" name="date" required><br><br>

    <label>Posted By:</label>
    <input type="text" name="postedBy" required><br><br>

    <button type="submit">Add Notice</button>
</form>

</body>
</html>
