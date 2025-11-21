<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page session="true" %>
<%@ page import="com.college.model.Admin" %>

<!DOCTYPE html>

<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body {
            font-family: Arial;
            background: #eef2ff;
            margin: 0;
            padding: 30px;
        }
        .box {
            background: white;
            width: 450px;
            margin: auto;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 0 8px rgba(0,0,0,0.2);
            text-align: center;
        }
        .btn {
            display: block;
            padding: 12px;
            margin: 15px auto;
            width: 260px;
            background: #4a76f0;
            color: white;
            font-weight: bold;
            border-radius: 8px;
            text-decoration: none;
        }
        .btn:hover {
            background: #314eaa;
        }
    </style>
</head>
<body>

<%
Admin admin = (Admin) session.getAttribute("admin");
if (admin == null) {
response.sendRedirect("login.jsp");
return;
}
%>

<div class="box">


<h2>Welcome, <%= admin.getName() %> 👋</h2>
<p><b>Email:</b> <%= admin.getEmail() %></p>

<a class="btn" href="../notice/send_notice.jsp">📝 Send Notice</a>
<a class="btn" href="../notice/view_notice.jsp">📋 View Notices</a>
<a class="btn" href="../LogoutServlet">Logout</a>


</div>

</body>
</html>
