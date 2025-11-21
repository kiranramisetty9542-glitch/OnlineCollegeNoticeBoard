package com.college.servlet;

import com.college.dao.AdminDAO;
import com.college.model.Admin;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.Arrays;
import java.util.List;

@WebServlet("/AdminRegisterServlet")
public class AdminRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Allowed lecturers list
        List<String> allowedLecturers = Arrays.asList(
                "R.Kiran Kumar",
                "DR.K.Venkataramana",
                "S.Munikumar",
                "C.Yamini",
                "M.Naga Sravani"
        );

        String msg = "";
        String forwardPage = "";

        // Check if name is allowed
        if (!allowedLecturers.contains(name)) {
            msg = "Access Denied: Only Lecturers Can Register";
            forwardPage = "admin/admin_register.jsp";
        } else {
            // Create admin object and save
            Admin admin = new Admin(name, email, username, password);
            AdminDAO dao = new AdminDAO();
            boolean result = dao.registerAdmin(admin);

            if (result) {
                msg = "Registered Successfully";
                forwardPage = "admin/login.jsp";
            } else {
                msg = "Failed to Register";
                forwardPage = "admin/admin_register.jsp";
            }
        }

        // Forward with message
        request.setAttribute("msg", msg);
        RequestDispatcher rd = request.getRequestDispatcher(forwardPage);
        rd.forward(request, response);
    }
}
