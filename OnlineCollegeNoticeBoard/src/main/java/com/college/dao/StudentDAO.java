package com.college.dao;

import com.college.model.Student;
import com.college.util.DBConnection;
import java.sql.*;

public class StudentDAO {

    // Register a new student
    public boolean registerStudent(Student s) {
        try (Connection con = DBConnection.getConnection()) {

            // Check if email already exists
            PreparedStatement ps1 = con.prepareStatement("SELECT * FROM student WHERE email = ?");
            ps1.setString(1, s.getEmail());
            ResultSet rs = ps1.executeQuery();

            if (rs.next()) {
                return false;  // email already exists
            }

            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO student (name, email, rollno, password) VALUES (?, ?, ?, ?)");

            ps.setString(1, s.getName());
            ps.setString(2, s.getEmail());
            ps.setString(3, s.getRollno());
            ps.setString(4, s.getPassword());

            int i = ps.executeUpdate();
            return i > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public Student login(String username, String password) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM student WHERE email = ? AND password = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username); // username = email
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Student s = new Student();
                s.setName(rs.getString("name"));
                s.setEmail(rs.getString("email"));
                s.setRollno(rs.getString("rollno"));
                s.setPassword(rs.getString("password"));
                return s; // login successful
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null; // login failed
    }

}
