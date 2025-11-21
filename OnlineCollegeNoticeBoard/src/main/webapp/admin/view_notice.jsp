<%@ page language="java" %>
<%@ page import="java.util.*, com.college.model.Notice, com.college.dao.NoticeDAO" %>

<!DOCTYPE html>
<html>
<head>
    <title>All Notices</title>
</head>
<body>

<h2>All Notices</h2>

<%
    NoticeDAO dao = new NoticeDAO();
    List<Notice> list = dao.getAllNotices();
%>

<table border="1" cellpadding="10">
<tr>
    <th>ID</th>
    <th>Title</th>
    <th>Description</th>
    <th>Date</th>
    <th>Posted By</th>
    <th>Action</th>
</tr>

<%
    for (Notice n : list) {
%>
<tr>
    <td><%= n.getId() %></td>
    <td><%= n.getTitle() %></td>
    <td><%= n.getDescription() %></td>
    <td><%= n.getDate() %></td>
    <td><%= n.getPostedBy() %></td>
    <td>
        <a href="../DeleteNoticeServlet?id=<%= n.getId() %>">Delete</a>
    </td>
</tr>
<%
    }
%>

</table>

</body>
</html>
