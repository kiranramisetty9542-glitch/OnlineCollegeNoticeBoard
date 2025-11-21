package com.college.servlet;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.college.dao.NoticeDAO;

@WebServlet("/DeleteNoticeServlet")
public class DeleteNoticeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1️⃣ Get notice ID from request
        String idStr = request.getParameter("id");
        int id = 0;

        try {
            id = Integer.parseInt(idStr);
        } catch (NumberFormatException e) {
            System.out.println("Invalid notice ID: " + idStr);
            response.sendRedirect(request.getContextPath() + "/notice/view_notice.jsp");
            return;
        }

        // 2️⃣ Get session info
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
            return;
        }

        String role = (String) session.getAttribute("role");
        String loggedUser = (String) session.getAttribute("username");

        if (role == null) role = "";
        if (loggedUser == null) loggedUser = "";

        System.out.println("Deleting notice ID: " + id + ", Role: " + role + ", User: " + loggedUser);

        // 3️⃣ Delete notice
        NoticeDAO dao = new NoticeDAO();
        boolean deleted = false;

        if ("admin".equals(role)) {
            deleted = dao.deleteNotice(id);
        } else {
            deleted = dao.deleteNoticeByOwner(id, loggedUser);
        }

        System.out.println("Delete result: " + deleted);

        // 4️⃣ Redirect back to view page
        response.sendRedirect(request.getContextPath() + "/notice/view_notice.jsp");
    }
}
