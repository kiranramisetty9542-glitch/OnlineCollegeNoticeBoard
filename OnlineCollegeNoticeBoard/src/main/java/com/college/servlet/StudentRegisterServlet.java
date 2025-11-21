package com.college.servlet;

import com.college.dao.StudentDAO;
import com.college.model.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/StudentRegisterServlet")
public class StudentRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String rollnoStr = request.getParameter("rollno");
        String password = request.getParameter("password");

        // Server-side validation for Univ.Regd.No
        int rollno;
        try {
            rollno = Integer.parseInt(rollnoStr);
        } catch (NumberFormatException e) {
            response.sendRedirect("student/student_register.jsp?msg=Invalid Roll Number!");
            return;
        }

        if (rollno <= 2324100 || rollno >= 2324267) {
            response.sendRedirect("student/student_register.jsp?msg=Roll Number must be between 2324101 and 2324266");
            return;
        }

        // Proceed with registration
        Student student = new Student(name, email, rollnoStr, password);
        StudentDAO dao = new StudentDAO();

        boolean result = dao.registerStudent(student);

        if (result) {
            response.sendRedirect("student/student_register.jsp?msg=Registered Successfully");
        } else {
            response.sendRedirect("student/student_register.jsp?msg=Email Already Exists");
        }
    }
}
