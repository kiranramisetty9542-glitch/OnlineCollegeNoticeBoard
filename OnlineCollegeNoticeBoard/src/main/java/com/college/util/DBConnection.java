package com.college.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static final String URL = "jdbc:mysql://localhost:3306/college_notice";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "1234"; // <-- change this

    public static Connection getConnection() {
        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(URL, USERNAME, PASSWORD);

        } catch (Exception e) {
            System.out.println("Database Connection Error: " + e);
        }

        return con;
    }
}
