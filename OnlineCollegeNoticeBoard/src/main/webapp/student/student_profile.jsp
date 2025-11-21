<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
<title>Student Profile</title>
<style>
    body { font-family:Arial; padding:20px; }
    .box{
        width:350px;
        padding:20px;
        border:1px solid #ccc;
        background:#f9f9f9;
    }
</style>
</head>
<body>

<%
    if(session.getAttribute("studentName") == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<h2>Student Profile</h2>

<div class="box">
    <p><b>Name:</b> <%= session.getAttribute("studentName") %></p>
    <p><b>Email:</b> <%= session.getAttribute("studentEmail") %></p>
    <p><b>Course:</b> MCA</p>
</div>

<br><br>
<a href="view_notice.jsp">📢 View Notices</a><br>
<a href="LogoutServlet">🚪 Logout</a>

</body>
</html>
