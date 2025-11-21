package com.college.servlet;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.college.dao.StudentDAO;
import com.college.model.Student;

@WebServlet("/StudentLoginServlet")
public class StudentLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        StudentDAO dao = new StudentDAO();
        Student student = dao.login(username, password);

        if (student != null) {
            HttpSession session = request.getSession();
            session.setAttribute("student", student);
            // Absolute path using context path
            response.sendRedirect(request.getContextPath() + "/notice/send_notice.jsp");
        } else {
            request.setAttribute("msg", "Invalid username or password");
            // Forward to absolute path
            RequestDispatcher rd = request.getRequestDispatcher("/student/login.jsp");
            rd.forward(request, response);
        }
    }
}


