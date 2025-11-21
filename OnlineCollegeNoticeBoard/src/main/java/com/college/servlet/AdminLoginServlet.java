package com.college.servlet;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.college.dao.AdminDAO;
import com.college.model.Admin;

@SuppressWarnings("serial")
@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        AdminDAO dao = new AdminDAO();
        Admin admin = dao.login(username, password);

        if (admin != null) {
            HttpSession session = request.getSession();
            session.setAttribute("admin", admin);           // Store full admin object
            session.setAttribute("role", "admin");          // Role for access control
            session.setAttribute("username", admin.getUsername()); // For audit / owner checks
            response.sendRedirect("admin/admin_dashboard.jsp");
        } else {
            request.setAttribute("msg", "Invalid username or password");
            RequestDispatcher rd = request.getRequestDispatcher("admin/login.jsp");
            rd.forward(request, response);
        }
    }
}
