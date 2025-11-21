package com.college.servlet;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

import com.college.dao.NoticeDAO;
import com.college.model.Notice;

public class UpdateNoticeServlet extends HttpServlet {


protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    int id = Integer.parseInt(request.getParameter("id"));
    String title = request.getParameter("title");
    String description = request.getParameter("description");

    Notice notice = new Notice();
    notice.setId(id);
    notice.setTitle(title);
    notice.setDescription(description);

    NoticeDAO dao = new NoticeDAO();
    dao.updateNotice(notice);

    response.sendRedirect("notice/view_notice.jsp");
}


}
