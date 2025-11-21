<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page language="java" %>

<%@ page import="java.util.*, com.college.dao.NoticeDAO, com.college.model.Notice" %>

<%
String id = request.getParameter("id");
NoticeDAO dao = new NoticeDAO();
Notice notice = dao.getNoticeById(Integer.parseInt(id));
%>

<!DOCTYPE html>
<html>
<head>
    <title>Notice Details</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #e3f2fd;
            padding: 20px;
        }
        .card {
            max-width: 700px;
            margin: auto;
            background: white;
            padding: 25px;
            border-left: 8px solid #2979ff;
            border-radius: 12px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.15);
        }
        h2 { color: #0d47a1; }
        small { color: #00695c; }
        a { text-decoration:none; color:#2979ff }
    </style>
</head>
<body>

<div class="card">
    <h2><%= notice.getTitle() %></h2>
    <p><%= notice.getDescription() %></p>
    <small>
        📅 <b>Date:</b> <%= notice.getDate() %> <br>
        👤 <b>Posted By:</b> <%= notice.getPostedBy() %>
    </small>

    <br><br>
    <a href="noticeBoard.jsp">⬅ Back to Notices</a>
</div>

</body>
</html>
