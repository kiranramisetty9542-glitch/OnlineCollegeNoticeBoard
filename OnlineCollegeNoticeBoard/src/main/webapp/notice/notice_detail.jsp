<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ page language="java" %>
<%@ page import="com.college.dao.NoticeDAO, com.college.model.Notice" %>

<%
int id = Integer.parseInt(request.getParameter("id"));
NoticeDAO dao = new NoticeDAO();
Notice n = dao.getNoticeById(id);
%>

<!DOCTYPE html>

<html>
<head>
    <title>Notice Details</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(120deg, #fff3e0, #e0ffff);
        text-align: center;
        padding: 40px;
    }

    .container {
        width: 70%;
        margin: auto;
        background: #ffffff;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0px 6px 18px rgba(0,0,0,0.15);
        animation: fadeIn 0.8s ease-in-out;
    }

    h2 {
        color: #0d47a1;
        margin-bottom: 20px;
    }

    p {
        color: #333;
        font-size: 18px;
        margin-bottom: 20px;
    }

    small {
        color: #00695c;
        font-size: 15px;
        display: block;
        margin-top: 15px;
    }

    @keyframes fadeIn {
        from { opacity:0; transform: translateY(10px); }
        to   { opacity:1; transform: translateY(0); }
    }

    .back-btn {
        margin-top: 25px;
        display: inline-block;
        text-decoration: none;
        padding: 10px 20px;
        background: #1976d2;
        color: white;
        border-radius: 6px;
        transition: 0.3s;
    }

    .back-btn:hover {
        background: #0a47a1;
    }
</style>

</head>
<body>

<% if (n != null) { %>

<div class="container">
    <h2><%= n.getTitle() %></h2>


<p><%= n.getDescription() %></p>

<small>
    📅 <b>Date:</b> <%= n.getDate() %> <br>
    👤 <b>Posted By:</b> <%= n.getPostedBy() %>
</small>

<a href="view_notice.jsp" class="back-btn">⬅ Back to Notices</a>


</div>

<% } else { %>

<h3 style="color:red;">Notice not found!</h3>
<a href="view_notice.jsp" class="back-btn">Go Back</a>

<% } %>

</body>
</html>
