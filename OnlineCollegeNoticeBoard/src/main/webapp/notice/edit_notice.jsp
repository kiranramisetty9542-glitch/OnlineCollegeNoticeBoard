<%@ page import="com.college.dao.NoticeDAO, com.college.model.Notice" %>
<%
int id = Integer.parseInt(request.getParameter("id"));
NoticeDAO dao = new NoticeDAO();
Notice notice = dao.getNoticeById(id);

if(notice == null){


%> <h3 style="color:red;">Notice not found</h3>
<%
return;
}
%>

<!DOCTYPE html>

<html>
<head>
<title>Edit Notice</title>

<style>
    body {
        font-family: Arial;
        background: #f2f2f2;
        padding: 40px;
    }
    .form-box {
        width: 500px;
        background: white;
        padding: 20px;
        border-radius: 10px;
        margin: auto;
        box-shadow: 0px 0px 10px #aaa;
    }
    input, textarea {
        width: 100%;
        padding: 10px;
        margin-bottom: 12px;
        border-radius: 6px;
        border: 1px solid #777;
    }
    button {
        background: #1976d2;
        padding: 12px 18px;
        border: none;
        border-radius: 6px;
        color: white;
        cursor: pointer;
    }
</style>

</head>
<body>

<div class="form-box">
    <h2>Edit Notice</h2>


<form action="../UpdateNoticeServlet" method="post">
    <input type="hidden" name="id" value="<%= notice.getId() %>">

    Title:
    <input type="text" name="title" value="<%= notice.getTitle() %>">

    Description:
    <textarea name="description" rows="6"><%= notice.getDescription() %></textarea>

    <button type="submit">Update Notice</button>
</form>


</div>

</body>
</html>
