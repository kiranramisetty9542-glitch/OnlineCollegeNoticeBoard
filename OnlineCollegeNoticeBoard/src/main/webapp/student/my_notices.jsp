<%@ page language="java" %>
<%@ page import="java.util.*, com.college.dao.NoticeDAO, com.college.model.Notice, com.college.model.Student" %>

<%
Student student = (Student) session.getAttribute("student");

if (student == null) {
response.sendRedirect("../student/login.jsp");
return;
}

NoticeDAO dao = new NoticeDAO();
List<Notice> myNotices = dao.getNoticesByUser(student.getName());
%>

<h2>My Posted Notices</h2>

<%
if (myNotices.size() == 0) {
%>

<p>No notices posted yet.</p>

<%
} else {
for (Notice n : myNotices) {
%>

<div style="border:1px solid #ddd;padding:10px;margin:10px;">
    <h3><%= n.getTitle() %></h3>
    <p><%= n.getDescription() %></p>

```
<a href="edit_notice.jsp?id=<%= n.getId() %>">✏ Edit</a> |
<a href="../DeleteNoticeServlet?id=<%= n.getId() %>" onclick="return confirm('Delete this notice?')">🗑 Delete</a>
```

</div>

<%
}
}
%>

