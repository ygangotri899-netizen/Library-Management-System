package com;
import java.sql.*;

public class DBconnection {
    private static Connection conn;

    public static Connection getConnection() {
        try {
            if (conn == null || conn.isClosed()) {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/library_db", "root", "root");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
    }
}

