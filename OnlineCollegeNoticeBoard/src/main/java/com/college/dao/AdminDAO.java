package com.college.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import com.college.model.Admin;
import com.college.util.DBConnection;

public class AdminDAO {

    // REGISTER ADMIN
    public boolean registerAdmin(Admin admin) {
        boolean status = false;

        try (Connection con = DBConnection.getConnection()) {

            String sql = "INSERT INTO admin(id, name, email, username, password) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setLong(1, admin.getId());
            ps.setString(2, admin.getName());
            ps.setString(3, admin.getEmail());
            ps.setString(4, admin.getUsername());
            ps.setString(5, admin.getPassword());

            status = ps.executeUpdate() > 0;

            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // LOGIN ADMIN
    public Admin login(String username, String password) {

        Admin admin = null;

        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT * FROM admin WHERE username=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, username);
            ps.setString(2, password);

            var rs = ps.executeQuery();

            if (rs.next()) {
                admin = new Admin();
                admin.setId(rs.getInt("id"));
                admin.setName(rs.getString("name"));
                admin.setEmail(rs.getString("email"));
                admin.setUsername(rs.getString("username"));
                admin.setPassword(rs.getString("password"));
            }

            rs.close();
            ps.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return admin;
    }
}
