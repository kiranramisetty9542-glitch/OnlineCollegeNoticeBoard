package com.college.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.college.dao.NoticeDAO;
import com.college.model.Admin;
import com.college.model.Student;
import com.college.model.Notice;

@WebServlet("/SendNoticeServlet")
public class SendNoticeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if(session == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String senderName = null;
        String senderType = null;

        if(session.getAttribute("student") != null) {
            Student s = (Student) session.getAttribute("student");
            senderName = s.getName();
            senderType = "student";
        } else if(session.getAttribute("admin") != null) {
            Admin a = (Admin) session.getAttribute("admin");
            senderName = a.getName();
            senderType = "admin";
        } else {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String idStr = request.getParameter("id"); // for edit
        String title = request.getParameter("title");
        String content = request.getParameter("content");

        Notice notice = new Notice();
        notice.setTitle(title);
        notice.setDescription(content);
        notice.setPostedBy(senderName);
        notice.setSenderType(senderType);
        notice.setDate(java.time.LocalDate.now().toString());

        NoticeDAO dao = new NoticeDAO();
        boolean result = false;

        // Check if updating existing notice
        if(idStr != null && !idStr.isEmpty()) {
            notice.setId(Integer.parseInt(idStr));
            result = dao.updateNotice(notice);
        } else {
            result = dao.addNotice(notice);
        }

        if(result) {
            response.sendRedirect(request.getContextPath() + "/notice/send_notice.jsp?msg=success");
        } else {
            response.sendRedirect(request.getContextPath() + "/notice/send_notice.jsp?msg=failed");
        }
    }

    // Optional: Handle GET for editing notices
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String editIdStr = request.getParameter("editId");
        if(editIdStr != null) {
            int editId = Integer.parseInt(editIdStr);
            NoticeDAO dao = new NoticeDAO();
            Notice editNotice = dao.getNoticeById(editId);
            request.setAttribute("editNotice", editNotice);
        }

        request.getRequestDispatcher("/notice/send_notice.jsp").forward(request, response);
    }
}
