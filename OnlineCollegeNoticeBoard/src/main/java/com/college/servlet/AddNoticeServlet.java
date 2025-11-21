package com.college.servlet;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

import com.college.dao.NoticeDAO;
import com.college.model.Notice;

@SuppressWarnings("serial")
public class AddNoticeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String date = request.getParameter("date");
        String postedBy = request.getParameter("postedBy");

        Notice notice = new Notice();
        notice.setTitle(title);
        notice.setDescription(description);
        notice.setDate(date);
        notice.setPostedBy(postedBy);

        NoticeDAO dao = new NoticeDAO();

        if (dao.addNotice(notice)) {
            response.sendRedirect("admin/view_notice.jsp");
        } else {
            request.setAttribute("msg", "Failed to add notice");
            RequestDispatcher rd = request.getRequestDispatcher("admin/add_notice.jsp");
            rd.forward(request, response);
        }
    }
}
