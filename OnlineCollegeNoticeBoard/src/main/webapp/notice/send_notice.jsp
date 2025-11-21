<%@ page language="java" session="true" %>
<%@ page import="com.college.model.Student, com.college.model.Admin, com.college.model.Notice, java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>Send/Edit Notice</title>
    <style>
        body { font-family:"Segoe UI", Arial; background:#f1f5ff; margin:0; padding:0; }
        .header { background:linear-gradient(to right,#003cff,#0099ff); color:white; padding:15px 30px; font-size:24px; font-weight:bold; }
        .container { max-width:900px; margin:25px auto; background:white; border-radius:10px; padding:25px; box-shadow:0 0 15px rgba(0,0,0,0.15); }
        .sub { font-size:18px; margin-bottom:15px; }
        form label { font-weight:bold; }
        input[type="text"], textarea { width:96%; padding:10px; margin-top:5px; border:2px solid #d2d6ff; border-radius:6px; outline:none; font-size:14px; }
        input[type="text"]:focus, textarea:focus { border-color:#0051ff; }
        textarea { resize:vertical; }
        input[type="submit"] { padding:10px 20px; background:#0051ff; color:white; font-size:16px; border:none; margin-top:10px; border-radius:6px; cursor:pointer; transition:0.3s; }
        input[type="submit"]:hover { background:#002db3; }
        .notice { background:#f8f9ff; border-left:5px solid #0051ff; margin:15px 0; padding:12px 15px; border-radius:5px; }
        .notice-title { font-size:18px; color:#002db3; margin-bottom:3px; }
        .notice-sender { font-size:14px; color:#444; margin-bottom:8px; }
        .edit-btn { text-decoration:none; display:inline-block; margin-top:5px; background:#ff7b00; color:white; padding:4px 10px; border-radius:4px; transition:0.3s; }
        .edit-btn:hover { background:#b15800; }
        .logout { display:inline-block; margin-top:15px; background:#b20000; color:white; padding:6px 12px; border-radius:6px; text-decoration:none; transition:0.3s; }
        .logout:hover { background:darkred; }
    </style>
</head>
<body>

<div class="header">Online College Notice Board</div>

<%
    Student student = (Student) session.getAttribute("student");
    Admin admin = (Admin) session.getAttribute("admin");

    if(student == null && admin == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String senderName = (student != null) ? student.getName() : admin.getName();
    String senderType = (student != null) ? "student" : "admin";
    String senderEmail = (student != null) ? student.getEmail() : admin.getEmail();

    Notice editNotice = (Notice) request.getAttribute("editNotice");
%>

<div class="container">

    <p class="sub">
        Welcome, <b><%= senderName %></b> ( <%= senderType %> ) <br>
        Email: <b><%= senderEmail %></b>
    </p>

    <form action="<%=request.getContextPath()%>/SendNoticeServlet" method="post">
        <input type="hidden" name="id" value="<%= (editNotice != null) ? editNotice.getId() : "" %>">

        <label>Notice Title:</label><br>
        <input type="text" name="title" required value="<%= (editNotice != null) ? editNotice.getTitle() : "" %>"><br><br>

        <label>Notice Content:</label><br>
        <textarea name="content" rows="5" required><%= (editNotice != null) ? editNotice.getDescription() : "" %></textarea><br><br>

        <input type="submit" value="<%= (editNotice != null) ? "Update Notice" : "Send Notice" %>">
    </form>

    <hr><h3>All Notices</h3>

    <%
        List<Notice> notices = (List<Notice>) request.getAttribute("notices");
        if(notices != null && !notices.isEmpty()) {
            for(Notice n : notices) {
    %>
        <div class="notice">
            <div class="notice-title"><%= n.getTitle() %></div>
            <div class="notice-sender">
                <b>By:</b> <%= n.getPostedBy() %> ( <%= n.getSenderType() %> )
            </div>
            <div><%= n.getDescription() %></div>
            <a class="edit-btn" href="<%=request.getContextPath()%>/SendNoticeServlet?editId=<%= n.getId() %>">Edit</a>
        </div>
    <%
            }
        } else {
    %>
        <p>No notices yet.</p>
    <%
        }
    %>

    <a href="<%=request.getContextPath()%>/LogoutServlet" class="logout">Logout</a>

</div>

<%
String msg = request.getParameter("msg");
if("success".equals(msg)) {
%>
<div style="padding:10px; background:#d7ffd7; color:#006600; font-weight:bold;">Notice posted successfully!</div>
<%
} else if("failed".equals(msg)) {
%>
<div style="padding:10px; background:#ffd7d7; color:#660000; font-weight:bold;">Failed to post notice!</div>
<%
}
%>

</body>
</html>


