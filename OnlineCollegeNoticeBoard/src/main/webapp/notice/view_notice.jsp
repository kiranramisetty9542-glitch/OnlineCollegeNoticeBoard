<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, com.college.dao.NoticeDAO, com.college.model.Notice, com.college.model.Admin" %>

<!DOCTYPE html>

<html>
<head>
    <title>College Notices</title>
    <style>
        body {
            font-family: Arial;
            background: #eef2ff;
            margin: 0;
            padding: 20px;
        }


    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #2c3e50;
    }

    .notice-box {
        width: 80%;
        margin: 15px auto;
        background: white;
        padding: 15px;
        border-left: 8px solid #4a76f0;
        border-radius: 8px;
        box-shadow: 0 0 8px rgba(0,0,0,0.1);
    }

    .notice-box h3 {
        margin: 0 0 5px 0;
        color: #003366;
    }

    .actions a {
        margin-right: 15px;
        text-decoration: none;
        font-weight: bold;
    }

    .edit-btn {
        color: green;
    }

    .delete-btn {
        color: red;
    }

    .back-btn {
        display: block;
        width: 200px;
        margin: 25px auto;
        text-align: center;
        padding: 12px;
        background: #4a76f0;
        color: white;
        text-decoration: none;
        border-radius: 8px;
    }
</style>


</head>
<body>

<h2>📢 Latest Notices</h2>

<%
NoticeDAO dao = new NoticeDAO();
List<Notice> list = dao.getAllNotices();


// Check if admin is logged in
Admin admin = (Admin) session.getAttribute("admin");
boolean isAdmin = (admin != null);



%>

<%
if(list == null || list.size() == 0){
%>

<p style="text-align:center; color:red;">No notices available.</p>
<%
} else {
    for(Notice n : list){
%>

<div class="notice-box">
    <h3><%= n.getTitle() %></h3>
    <p><%= n.getDescription() %></p>
    <small>📅 <b>Date:</b> <%= n.getDate() %></small>
    <a href="notice_detail.jsp?id=<%= n.getId() %>">📄 View Details</a>
    


<% if(isAdmin){ %>
<div class="actions">
    <a class="edit-btn" href="edit_notice.jsp?id=<%= n.getId() %>">✏ Edit</a>
   <a class="delete-btn" 
   href="<%=request.getContextPath()%>/DeleteNoticeServlet?id=<%= n.getId() %>" 
   onclick="return confirm('Delete this notice?');">
   🗑 Delete
</a>

</div>
<% } %>


</div>

<%
}
}
%>

<a class="back-btn" href="../index.jsp">⬅ Back to Home</a>

</body>
</html>
